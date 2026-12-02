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

$token = [System.Environment]::GetEnvironmentVariable('JIRA_PAT', 'User')
if ([string]::IsNullOrWhiteSpace($token)) {
    $token = [System.Environment]::GetEnvironmentVariable('JIRA_PAT', 'Process')
}
if ([string]::IsNullOrWhiteSpace($token)) {
    Write-Error "JIRA_PAT chua duoc set."
    exit 1
}

if ($Url -notmatch '^(?<base>https?://[^/]+)') {
    Write-Error "URL khong hop le: $Url"
    exit 1
}
$base = $Matches['base']

if ($Url -notmatch '(?<key>[A-Z][A-Z0-9]+-\d+)') {
    Write-Error "Khong tim thay issue key trong URL. Hay gui link dang .../browse/{PROJECT}-{NNN}"
    exit 1
}
$issueKey = $Matches['key']

[Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
[Net.ServicePointManager]::ServerCertificateValidationCallback = { $true }

$bodyJson = Get-Content -Raw -Encoding UTF8 $BodyFile
$bytes = [System.Text.Encoding]::UTF8.GetBytes($bodyJson)

$req = [System.Net.HttpWebRequest]::Create("$base/rest/api/2/issue/$issueKey")
$req.Method = "PUT"
$req.ContentType = "application/json; charset=utf-8"
$req.Headers.Add("Authorization", "Bearer $token")
$req.ContentLength = $bytes.Length

try {
    $stream = $req.GetRequestStream()
    $stream.Write($bytes, 0, $bytes.Length)
    $stream.Close()
    $resp = $req.GetResponse()
    $statusCode = [int]$resp.StatusCode
    $resp.Close()
    [PSCustomObject]@{
        key    = $issueKey
        status = $statusCode
        url    = "$base/browse/$issueKey"
    } | ConvertTo-Json
}
catch [System.Net.WebException] {
    $errResp = $_.Exception.Response
    if ($errResp) {
        $reader = New-Object System.IO.StreamReader($errResp.GetResponseStream(), [System.Text.Encoding]::UTF8)
        $errBody = $reader.ReadToEnd()
        Write-Error "Jira tra loi (HTTP $([int]$errResp.StatusCode)): $errBody"
    } else {
        Write-Error $_.Exception.Message
    }
    exit 1
}
