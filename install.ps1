# Downloads Deskdot, puts it in your own Programs folder and opens it. It needs no administrator rights.
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
[Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
$folder = Join-Path $env:LOCALAPPDATA 'Programs\Deskdot'
$zip = Join-Path $env:TEMP 'Deskdot.zip'
$sum = '15e6b23ea52c144fd67bcce7b484c4569dc1f9fddf172717f9acc33fad5291a0'

Write-Host 'Downloading Deskdot...'
Invoke-WebRequest 'https://github.com/akuraiz2/deskdot/raw/main/Deskdot.zip' -OutFile $zip -UseBasicParsing
if ((Get-FileHash $zip -Algorithm SHA256).Hash -ne $sum) { Remove-Item $zip; throw 'The download is damaged. Nothing was installed. Please try again.' }

Get-Process Deskdot -ErrorAction SilentlyContinue | Stop-Process -Force
Start-Sleep 1
New-Item $folder -ItemType Directory -Force | Out-Null
Expand-Archive $zip $folder -Force
Remove-Item $zip
Start-Process (Join-Path $folder 'Deskdot.exe')
Write-Host 'Done. Deskdot is open.'
