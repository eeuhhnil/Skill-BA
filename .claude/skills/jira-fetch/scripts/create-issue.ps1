param(
    [Parameter(Mandatory = $true)]
    [string]$BodyFile
)

$ErrorActionPreference = "Stop"

$token = [System.Environment]::GetEnvironmentVariable('JIRA_PAT', 'User')
if ([string]::IsNullOrWhiteSpace($token)) {
    $token = [System.Environment]::GetEnvironmentVariable('JIRA_PAT', 'Process')
}
if ([string]::IsNullOrWhiteSpace($token)) {
    Write-Error "JIRA_PAT chua duoc set."
    exit 1
}

[Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
[Net.ServicePointManager]::ServerCertificateValidationCallback = { $true }

$bodyJson = Get-Content -Raw -Encoding UTF8 $BodyFile
$bytes = [System.Text.Encoding]::UTF8.GetBytes($bodyJson)

$req = [System.Net.HttpWebRequest]::Create("https://jira-sds.softdreams.vn:8080/rest/api/2/issue")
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
    Write-Output $result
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
