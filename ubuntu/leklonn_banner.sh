# Banner startup LEKLONN SYS untuk Bash. Dimuat oleh leklonn.sh.

leklonn_banner() {
    [ -t 1 ] || return 0

    local rst=$'\e[0m' dim=$'\e[38;2;122;158;174m' sub=$'\e[38;2;140;174;188m'
    local cols i
    cols=$(stty size 2>/dev/null | cut -d' ' -f2)
    [ "${cols:-0}" -gt 0 ] || cols=${COLUMNS:-80}

    local colors=(
        '182;230;242' '155;211;226' '124;193;209' '104;172;192' '85;147;168' '71;125;145'
    )
    local lines=(
        '      ###        #########  ###    ###  ###          #######    ####    ###  ####    ###'
        '     ###        ###        ###  ###    ###        ###     ###  ######  ###  ######  ###'
        '    ###        ########   #######     ###        ###     ###  ### ### ###  ### ### ###'
        '   ###        ###        ###  ###    ###        ###     ###  ###  ######  ###  ######'
        '  #########  #########  ###    ###  #########    #######    ###    ####  ###    ####'
        '                                 ###'
    )

    clear
    if [ "$cols" -ge 91 ]; then
        printf '\n\n\n'
        for i in "${!lines[@]}"; do
            printf '  \e[38;2;%sm%s%s\n' "${colors[i]}" "${lines[i]//'#'/▀}" "$rst"
        done
        printf '  %s%49sS%16sY%16sS%s\n\n' "$dim" '' '' '' "$rst"
        printf '  %s            C H A R G E M E N T   D U   T E R M I N A L' "$sub"
    else
        # Terminal sempit: logo penuh butuh 91 kolom.
        printf '\n  \e[1;38;2;%smL E K L O N N%s  %sS Y S%s\n\n' "${colors[2]}" "$rst" "$dim" "$rst"
        printf '  %sCHARGEMENT DU TERMINAL' "$sub"
    fi

    sleep 0.25
    for i in 1 2 3 4; do
        sleep 0.32
        printf ' .'
    done
    sleep 0.15
    printf '%s\n\n\n' "$rst"
}
