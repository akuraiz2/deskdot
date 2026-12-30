# Downloads Deskdot, puts it in your own Programs folder and opens it. It needs no administrator rights.
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
[Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
$folder = Join-Path $env:LOCALAPPDATA 'Programs\Deskdot'
$zip = Join-Path $env:TEMP 'Deskdot.zip'
$from = 'https://github.com/akuraiz2/deskdot/raw/main/'

Write-Host 'Downloading Deskdot...'
$version, $sum, $null = (Invoke-RestMethod ($from + 'version.txt') -UseBasicParsing).Trim() -split '\s+'
Invoke-WebRequest ($from + 'Deskdot.zip') -OutFile $zip -UseBasicParsing
if ((Get-FileHash $zip -Algorithm SHA256).Hash -ne $sum) { Remove-Item $zip; throw 'The download is damaged. Nothing was installed. Please try again.' }

Get-Process Deskdot -ErrorAction SilentlyContinue | Stop-Process -Force
Start-Sleep 1
New-Item $folder -ItemType Directory -Force | Out-Null
Expand-Archive $zip $folder -Force
Remove-Item $zip
try { Start-Process (Join-Path $folder 'Deskdot.exe') }
catch {
    Write-Host 'Windows did not let Deskdot open:' $_.Exception.Message
    Write-Host 'This is usually Smart App Control, which blocks new apps that are not signed. Read more: https://github.com/akuraiz2/deskdot#windows-blocked-it'
    return
}
Write-Host "Done. Deskdot $version is open."
