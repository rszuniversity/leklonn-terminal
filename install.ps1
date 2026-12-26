# LEKLONN Terminal Template Installer
$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$stamp = Get-Date -Format "yyyyMMdd_HHmmss"

Write-Host "Memasang template LEKLONN Terminal..." -ForegroundColor Cyan

# 1. Oh My Posh Theme
$ompDir = "$HOME\oh-my-posh-themes"
New-Item -ItemType Directory -Path $ompDir -Force | Out-Null
Copy-Item "$root\oh-my-posh\leklonn.omp.json" "$ompDir\leklonn.omp.json" -Force

# 2. PowerShell 7 Profile & Banner
$ps7Dir = "$HOME\Documents\PowerShell"
New-Item -ItemType Directory -Path $ps7Dir -Force | Out-Null
Copy-Item "$root\powershell\leklonn_banner.ps1" "$ps7Dir\leklonn_banner.ps1" -Force
if (Test-Path "$ps7Dir\Microsoft.PowerShell_profile.ps1") {
    Copy-Item "$ps7Dir\Microsoft.PowerShell_profile.ps1" "$ps7Dir\Microsoft.PowerShell_profile.ps1.bak_$stamp"
}
Copy-Item "$root\powershell\PowerShell7_profile.ps1" "$ps7Dir\Microsoft.PowerShell_profile.ps1" -Force

# 3. Windows PowerShell 5.1 Profile
$ps5Dir = "$HOME\Documents\WindowsPowerShell"
New-Item -ItemType Directory -Path $ps5Dir -Force | Out-Null
if (Test-Path "$ps5Dir\Microsoft.PowerShell_profile.ps1") {
    Copy-Item "$ps5Dir\Microsoft.PowerShell_profile.ps1" "$ps5Dir\Microsoft.PowerShell_profile.ps1.bak_$stamp"
}
Copy-Item "$root\powershell\WindowsPowerShell_profile.ps1" "$ps5Dir\Microsoft.PowerShell_profile.ps1" -Force

# 4. Windows Terminal settings.json
$wtDir = "$env:LOCALAPPDATA\Packages\Microsoft.WindowsTerminal_8wekyb3d8bbwe\LocalState"
if (Test-Path $wtDir) {
    if (Test-Path "$wtDir\settings.json") {
        Copy-Item "$wtDir\settings.json" "$wtDir\settings.json.bak_$stamp"
    }
    Copy-Item "$root\windows-terminal\settings.json" "$wtDir\settings.json" -Force
} else {
    Write-Warning "Folder Windows Terminal tidak ditemukan di $wtDir. Salin windows-terminal\settings.json secara manual."
}

Write-Host "Selesai! Buka ulang Windows Terminal atau jalankan 'reload'." -ForegroundColor Green
