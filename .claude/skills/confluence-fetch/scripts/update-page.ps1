param(
    [Parameter(Mandatory = $true)]
    [string]$Url,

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

if ($Url -notmatch '^(?<base>https?://[^/]+)') {
    Write-Error "URL khong hop le: $Url"
    exit 1
}
$base = $Matches['base']

$pageId = $null
if ($Url -match '/pages/(\d+)') {
    $pageId = $Matches[1]
}
elseif ($Url -match '[?&]pageId=(\d+)') {
    $pageId = $Matches[1]
}
if (-not $pageId) {
    Write-Error "Khong tim thay page id trong URL. Hay dung link dang .../pages/{id}/{title}"
    exit 1
}

[Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
[Net.ServicePointManager]::ServerCertificateValidationCallback = { $true }

function Invoke-ConfluenceApi($uri) {
    $wc = New-Object System.Net.WebClient
    $wc.Headers.Add("Authorization", "Bearer $token")
    $wc.Encoding = [System.Text.Encoding]::UTF8
    $json = $wc.DownloadString($uri)
    return $json | ConvertFrom-Json
}

$current = Invoke-ConfluenceApi "$base/rest/api/content/$pageId`?expand=version,space"
$newVersion = [int]$current.version.number + 1

$newBodyHtml = [System.IO.File]::ReadAllText($BodyFile, [System.Text.Encoding]::UTF8)

$payload = [PSCustomObject]@{
    id      = $pageId
    type    = "page"
    title   = $current.title
    space   = @{ key = $current.space.key }
    version = @{ number = $newVersion }
    body    = @{
        storage = @{
            value          = $newBodyHtml
            representation = "storage"
        }
    }
} | ConvertTo-Json -Depth 10

$bytes = [System.Text.Encoding]::UTF8.GetBytes($payload)

$req = [System.Net.HttpWebRequest]::Create("$base/rest/api/content/$pageId")
$req.Method = "PUT"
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
        url     = "$base/pages/viewpage.action?pageId=$pageId"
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
