oh-my-posh init pwsh --config "$HOME\oh-my-posh-themes\leklonn.omp.json" | Invoke-Expression
if ($PSVersionTable.PSVersion.Major -ge 7) {
    Import-Module -Name Terminal-Icons -ErrorAction SilentlyContinue
}

# Autocomplete riwayat perintah (tekan panah kanan untuk melengkapi)
if (-not [Console]::IsOutputRedirected) {
    Set-PSReadLineOption -PredictionSource History -ErrorAction SilentlyContinue
    Set-PSReadLineOption -PredictionViewStyle InlineView -ErrorAction SilentlyContinue
    Set-PSReadLineKeyHandler -Key Tab -Function MenuComplete -ErrorAction SilentlyContinue
}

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
} -ErrorAction SilentlyContinue

# --- Startup Logo (LEKLONN SYS) ---
if (Test-Path "$HOME\Documents\PowerShell\leklonn_banner.ps1") {
    . "$HOME\Documents\PowerShell\leklonn_banner.ps1"
    Set-Alias -Name banner -Value Show-LeklonnBanner
    Show-LeklonnBanner
}
