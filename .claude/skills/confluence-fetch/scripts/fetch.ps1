param(
    [Parameter(Mandatory = $true)]
    [string]$Url,

    [string]$OutDir = "$env:TEMP\claude-confluence"
)

$ErrorActionPreference = "Stop"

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

[Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
[Net.ServicePointManager]::ServerCertificateValidationCallback = { $true }

$pageId = $null
if ($Url -match '/pages/(\d+)') {
    $pageId = $Matches[1]
}
elseif ($Url -match '[?&]pageId=(\d+)') {
    $pageId = $Matches[1]
}

New-Item -ItemType Directory -Force -Path $OutDir | Out-Null
$headers = @{ Authorization = "Bearer $token" }

function Invoke-ConfluenceApi($uri) {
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

if (-not $pageId) {
    if ($Url -match '/spaces/([^/]+)/?$') {
        $spaceKey = $Matches[1]
        $space = Invoke-ConfluenceApi "$base/rest/api/space/$spaceKey`?expand=homepage"
        if (-not $space.homepage.id) {
            Write-Error "Space '$spaceKey' khong co homepage. Hay gui link toi 1 trang cu the (co /pages/{id}/)."
            exit 1
        }
        $pageId = $space.homepage.id
    }
    else {
        Write-Error "Khong tim thay page id trong URL. Hay gui link dang .../pages/{id}/{title}"
        exit 1
    }
}

$content = Invoke-ConfluenceApi "$base/rest/api/content/$pageId`?expand=body.storage,version,space,ancestors"

$safeTitle = ($content.title -replace '[^a-zA-Z0-9\-]', '-') -replace '-+', '-'
$outFile = Join-Path $OutDir "$pageId-$safeTitle.html"
[System.IO.File]::WriteAllText($outFile, $content.body.storage.value, [System.Text.Encoding]::UTF8)

$meta = [PSCustomObject]@{
    id      = $content.id
    title   = $content.title
    space   = $content.space.key
    version = $content.version.number
    file    = $outFile
}
$meta | ConvertTo-Json
