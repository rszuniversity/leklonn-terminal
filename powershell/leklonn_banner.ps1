function Show-LeklonnBanner {
    if ([Console]::IsOutputRedirected) { return }

    $esc = [char]27
    $rst = "$esc[0m"
    $blk = [string][char]0x2580
    $dim = "$esc[38;2;122;158;174m"
    $sub = "$esc[38;2;140;174;188m"

    $lines = @(
        @{ Color = "$esc[38;2;182;230;242m"; Text = "      ###        #########  ###    ###  ###          #######    ####    ###  ####    ###" }
        @{ Color = "$esc[38;2;155;211;226m"; Text = "     ###        ###        ###  ###    ###        ###     ###  ######  ###  ######  ### " }
        @{ Color = "$esc[38;2;124;193;209m"; Text = "    ###        ########   #######     ###        ###     ###  ### ### ###  ### ### ###  " }
        @{ Color = "$esc[38;2;104;172;192m"; Text = "   ###        ###        ###  ###    ###        ###     ###  ###  ######  ###  ######   " }
        @{ Color = "$esc[38;2;85;147;168m";  Text = "  #########  #########  ###    ###  #########    #######    ###    ####  ###    ####    " }
        @{ Color = "$esc[38;2;71;125;145m";  Text = "                                 ###                                                    " }
    )

    Clear-Host
    Write-Host ""
    Write-Host ""
    Write-Host ""
    foreach ($line in $lines) {
        Write-Host ("  " + $line.Color + ($line.Text -replace '#', $blk) + $rst)
    }
    Write-Host ("  " + $dim + "                                                 S                Y                S" + $rst)
    Write-Host ""
    Write-Host -NoNewline ("  " + $sub + "            C H A R G E M E N T   D U   T E R M I N A L")
    Start-Sleep -Milliseconds 250
    for ($i = 0; $i -lt 4; $i++) {
        Start-Sleep -Milliseconds 320
        Write-Host -NoNewline " ."
    }
    Start-Sleep -Milliseconds 150
    Write-Host $rst
    Write-Host ""
    Write-Host ""
}
