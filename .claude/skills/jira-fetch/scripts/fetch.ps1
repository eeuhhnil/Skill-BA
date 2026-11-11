param(
    [Parameter(Mandatory = $true)]
    [string]$Url,

    [string]$OutDir = "$env:TEMP\claude-jira"
)

$ErrorActionPreference = "Stop"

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
    Write-Error "Khong tim thay issue key trong URL. Hay gui link dang .../browse/{PROJECT}-{NNN}"
    exit 1
}
$issueKey = $Matches['key']

[Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
[Net.ServicePointManager]::ServerCertificateValidationCallback = { $true }

New-Item -ItemType Directory -Force -Path $OutDir | Out-Null

function Invoke-JiraApi($uri) {
    try {
        $wc = New-Object System.Net.WebClient
        $wc.Headers.Add("Authorization", "Bearer $token")
        $wc.Encoding = [System.Text.Encoding]::UTF8
        $json = $wc.DownloadString($uri)
        return $json | ConvertFrom-Json
    }
    catch {
        Write-Error "Goi API that bai: $uri`n$($_.Exception.Message)"
        exit 1
    }
}

$issue = Invoke-JiraApi "$base/rest/api/2/issue/$issueKey`?expand=renderedFields,changelog"

$outFile = Join-Path $OutDir "$issueKey.json"
[System.IO.File]::WriteAllText($outFile, ($issue | ConvertTo-Json -Depth 20), [System.Text.Encoding]::UTF8)

$meta = [PSCustomObject]@{
    key       = $issue.key
    summary   = $issue.fields.summary
    status    = $issue.fields.status.name
    issuetype = $issue.fields.issuetype.name
    project   = $issue.fields.project.key
    file      = $outFile
}
$meta | ConvertTo-Json
