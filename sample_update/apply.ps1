# ==============================================================================
# Sample Mustafa Edition OTA Update Payload (apply.ps1)
# Put any files (wallpapers, icons, scripts, reg tweaks) in this folder,
# edit this script, then run Create-UpdatePackage.ps1!
# ==============================================================================
$ErrorActionPreference = "SilentlyContinue"
$PkgDir = Split-Path -Parent $MyInvocation.MyCommand.Path

# Example 1: Apply a registry tweak
# Set-ItemProperty -Path "HKLM:\SYSTEM\CurrentControlSet\Control\PriorityControl" -Name "Win32PrioritySeparation" -Value 0x26 -Type DWord

# Example 2: Update a wallpaper or Developer.html safely
# if (Test-Path (Join-Path $PkgDir "Developer.html")) {
#     takeown /F "C:\Windows\MustafaOS\Developer.html" /A | Out-Null
#     icacls "C:\Windows\MustafaOS\Developer.html" /grant "*S-1-5-32-544:F" | Out-Null
#     Copy-Item (Join-Path $PkgDir "Developer.html") "C:\Windows\MustafaOS\Developer.html" -Force
# }

Write-Host "Mustafa Edition OTA update applied cleanly!"
exit 0
