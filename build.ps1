# Packages every skill under skills/ into dist/<name>.skill
# A .skill file is a zip whose root is a single <name>/ directory.
$ErrorActionPreference = "Stop"

Set-Location $PSScriptRoot
if (Test-Path dist) { Remove-Item dist -Recurse -Force }
New-Item -ItemType Directory dist | Out-Null

Get-ChildItem skills -Directory | ForEach-Object {
    $out = Join-Path $PWD "dist\$($_.Name).skill"
    Compress-Archive -Path $_.FullName -DestinationPath $out
    Write-Host "built dist/$($_.Name).skill"
}
