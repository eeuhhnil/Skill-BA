param(
    [Parameter(Mandatory = $true)]
    [string]$Url,

    [Parameter(Mandatory = $true)]
    [string]$DescriptionFile
)

$ErrorActionPreference = "Stop"

if (-not (Test-Path $DescriptionFile)) {
    Write-Error "Khong tim thay file: $DescriptionFile"
    exit 1
}

$token = [System.Environment]::GetEnvironmentVariable('JIRA_PAT', 'User')
if ([string]::IsNullOrWhiteSpace($token)) {
    $token = [System.Environment]::GetEnvironmentVariable('JIRA_PAT', 'Process')
}
if ([string]::IsNullOrWhiteSpace($token)) {
    Write-Error "JIRA_PAT chua duoc set. Tao Personal Access Token trong Jira (Avatar > Profile > Personal Access Tokens) roi chay: setx JIRA_PAT <token>"
    exit 1
}

if ($Url -notmatch '^(?<base>https?://[^/]+)') {
    Write-Error "URL khong hop le: $Url"
    exit 1
}
$base = $Matches['base']

if ($Url -notmatch '(?<key>[A-Z][A-Z0-9]+-\d+)') {
    Write-Error "Khong tim thay issue key trong URL. Hay dung link dang .../browse/{PROJECT}-{NNN}"
    exit 1
}
$issueKey = $Matches['key']

$description = [System.IO.File]::ReadAllText($DescriptionFile, [System.Text.Encoding]::UTF8)

[Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
[Net.ServicePointManager]::ServerCertificateValidationCallback = { $true }

$body = [PSCustomObject]@{
    fields = [PSCustomObject]@{
        description = $description
    }
} | ConvertTo-Json -Depth 5

$bytes = [System.Text.Encoding]::UTF8.GetBytes($body)

try {
    $wc = New-Object System.Net.WebClient
    $wc.Headers.Add("Authorization", "Bearer $token")
    $wc.Headers.Add("Content-Type", "application/json; charset=utf-8")
    $wc.Encoding = [System.Text.Encoding]::UTF8
    $wc.UploadData("$base/rest/api/2/issue/$issueKey", "PUT", $bytes) | Out-Null
}
catch {
    Write-Error "Cap nhat that bai: $base/rest/api/2/issue/$issueKey`n$($_.Exception.Message)"
    exit 1
}

[PSCustomObject]@{
    key     = $issueKey
    status  = "updated"
    url     = $Url
} | ConvertTo-Json
