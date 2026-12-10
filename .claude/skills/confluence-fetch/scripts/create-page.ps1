param(
    [Parameter(Mandatory = $true)]
    [string]$Space,

    [Parameter(Mandatory = $true)]
    [string]$Title,

    [Parameter(Mandatory = $true)]
    [string]$ParentId,

    [Parameter(Mandatory = $true)]
    [string]$BodyFile
)

$ErrorActionPreference = "Stop"

if (-not (Test-Path $BodyFile)) {
    Write-Error "Khong tim thay file: $BodyFile"
    exit 1
}

$token = [System.Environment]::GetEnvironmentVariable('CONFLUENCE_PAT', 'User')
if ([string]::IsNullOrWhiteSpace($token)) {
    $token = [System.Environment]::GetEnvironmentVariable('CONFLUENCE_PAT', 'Process')
}
if ([string]::IsNullOrWhiteSpace($token)) {
    Write-Error "CONFLUENCE_PAT chua duoc set. Tao Personal Access Token trong Confluence (Avatar > Settings > Personal Access Tokens) roi chay: setx CONFLUENCE_PAT <token>"
    exit 1
}

$base = "https://confluence-sds.softdreams.vn:8090"

[Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
[Net.ServicePointManager]::ServerCertificateValidationCallback = { $true }

$bodyHtml = [System.IO.File]::ReadAllText($BodyFile, [System.Text.Encoding]::UTF8)

$payload = [PSCustomObject]@{
    type      = "page"
    title     = $Title
    space     = @{ key = $Space }
    ancestors = @(@{ id = $ParentId })
    body      = @{
        storage = @{
            value          = $bodyHtml
            representation = "storage"
        }
    }
} | ConvertTo-Json -Depth 10

$bytes = [System.Text.Encoding]::UTF8.GetBytes($payload)

$req = [System.Net.HttpWebRequest]::Create("$base/rest/api/content")
$req.Method = "POST"
$req.ContentType = "application/json; charset=utf-8"
$req.Headers.Add("Authorization", "Bearer $token")
$req.ContentLength = $bytes.Length

try {
    $stream = $req.GetRequestStream()
    $stream.Write($bytes, 0, $bytes.Length)
    $stream.Close()
    $resp = $req.GetResponse()
    $reader = New-Object System.IO.StreamReader($resp.GetResponseStream(), [System.Text.Encoding]::UTF8)
    $result = $reader.ReadToEnd()
    $reader.Close()
    $r = $result | ConvertFrom-Json
    [PSCustomObject]@{
        id      = $r.id
        title   = $r.title
        version = $r.version.number
        url     = "$base/pages/viewpage.action?pageId=$($r.id)"
    } | ConvertTo-Json
}
catch [System.Net.WebException] {
    $errResp = $_.Exception.Response
    if ($errResp) {
        $reader = New-Object System.IO.StreamReader($errResp.GetResponseStream(), [System.Text.Encoding]::UTF8)
        $errBody = $reader.ReadToEnd()
        Write-Error "Confluence tra loi (HTTP $([int]$errResp.StatusCode)): $errBody"
    } else {
        Write-Error $_.Exception.Message
    }
    exit 1
}
