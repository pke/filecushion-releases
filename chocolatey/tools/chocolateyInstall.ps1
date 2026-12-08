$ErrorActionPreference = 'Stop'
$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition

# The native ARM64 build on Windows on ARM. Chocolatey may itself run as an emulated x64 process
# there (PROCESSOR_ARCHITECTURE then says AMD64), so the processor is asked too (12: ARM64).
$arm64 = $env:PROCESSOR_ARCHITECTURE -eq 'ARM64' -or $env:PROCESSOR_ARCHITEW6432 -eq 'ARM64' -or
         (@(Get-CimInstance Win32_Processor -ErrorAction SilentlyContinue)[0].Architecture -eq 12)

$packageArgs = @{
    packageName    = $env:ChocolateyPackageName
    unzipLocation  = $toolsDir
    url64bit       = if ($arm64) { 'https://filecushion.app/update/filecushion-1.7.0-windows-arm64.zip' } else { 'https://filecushion.app/update/filecushion-1.7.0-windows-x64.zip' }
    checksum64     = if ($arm64) { '887eb49b6e624f5f4a750825be8aae841658fe03453c52bd0fb8c70f487521a9' } else { '3a7bb239d9c67610f71cb5776e2e2ca58d73dba88f34c5188e613bc6ba94a6ca' }
    checksumType64 = 'sha256'
}
Install-ChocolateyZipPackage @packageArgs

# A window app: its shim starts it without waiting for it to close
New-Item (Join-Path $toolsDir 'filecushion.exe.gui') -ItemType File -Force | Out-Null

# Chocolatey updates this install, not the app itself: the zip's filecushion-package.txt turns the
# self-update off; this line is the command the app's update notice names
[IO.File]::WriteAllText((Join-Path $toolsDir 'filecushion-package.txt'), "choco upgrade filecushion`r`n")

Install-ChocolateyShortcut -ShortcutFilePath (Join-Path ([Environment]::GetFolderPath('CommonPrograms')) 'FileCushion.lnk') `
    -TargetPath (Join-Path $toolsDir 'filecushion.exe') -Description 'FileCushion'
