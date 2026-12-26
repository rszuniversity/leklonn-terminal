oh-my-posh init pwsh --config "$HOME\oh-my-posh-themes\leklonn.omp.json" | Invoke-Expression
Import-Module -Name Terminal-Icons

# Autocomplete riwayat perintah (tekan panah kanan untuk melengkapi)
Set-PSReadLineOption -PredictionSource History
Set-PSReadLineOption -PredictionViewStyle InlineView
Set-PSReadLineKeyHandler -Key Tab -Function MenuComplete

# Warna syntax command line senada dengan LEKLONN
Set-PSReadLineOption -Colors @{
    Command          = '#7CC1D1'
    Parameter        = '#A0C0D0'
    String           = '#C0E0F0'
    Operator         = '#5C99AD'
    Variable         = '#E3F8FB'
    Number           = '#B6E6F2'
    Member           = '#90B0C0'
    Type             = '#8AD6CE'
    Comment          = '#4E7382'
    Keyword          = '#7CC1D1'
    InlinePrediction = '#3D606E'
}

if ((Get-Location).Path -eq 'C:\Windows\System32') { Set-Location ~ }

Invoke-Expression (& { (zoxide init powershell | Out-String) })

# --- Custom Aliases & Functions ---
function ll { Get-ChildItem -Force @args }
function touch ($file) { New-Item -ItemType File -Name $file -Force | Out-Null }
function which ($cmd) { (Get-Command $cmd -ErrorAction SilentlyContinue).Source }
function grep ($pattern) { $input | Select-String -Pattern $pattern }
function reload { . $PROFILE }
function .. { Set-Location .. }
function ... { Set-Location ..\.. }
function mkcd ($dir) { New-Item -ItemType Directory -Path $dir -Force | Out-Null; Set-Location $dir }
function myip { (Invoke-RestMethod -Uri "https://api.ipify.org?format=json").ip }
function ports { Get-NetTCPConnection -State Listen | Select-Object LocalAddress, LocalPort, OwningProcess | Sort-Object LocalPort }

# --- Startup Logo (LEKLONN SYS) ---
. "$HOME\Documents\PowerShell\leklonn_banner.ps1"
Set-Alias -Name banner -Value Show-LeklonnBanner
Show-LeklonnBanner
