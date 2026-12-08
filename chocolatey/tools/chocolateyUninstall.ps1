# The Start menu shortcut chocolateyInstall.ps1 made (Chocolatey removes the package folder itself;
# the settings in %APPDATA%\FileCushion stay, as with every uninstall)
$ErrorActionPreference = 'Stop'
$shortcut = Join-Path ([Environment]::GetFolderPath('CommonPrograms')) 'FileCushion.lnk'
if (Test-Path $shortcut) { Remove-Item $shortcut -Force }
