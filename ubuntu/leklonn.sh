# LEKLONN Terminal untuk Bash. Dimuat dari ~/.bashrc.

# Hanya untuk shell interaktif.
case $- in
    *i*) ;;
    *) return 0 ;;
esac

LEKLONN_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/leklonn"

# Lokasi pemasangan bawaan Oh My Posh.
for _leklonn_bin in "$HOME/.local/bin" "$HOME/bin"; do
    case ":$PATH:" in
        *":$_leklonn_bin:"*) ;;
        *) [ -d "$_leklonn_bin" ] && PATH="$_leklonn_bin:$PATH" ;;
    esac
done
unset _leklonn_bin

# Tab memilih pelengkapan bergantian. Panah atas/bawah mencari riwayat
# berdasarkan teks yang sudah diketik.
if [ -t 0 ]; then
    bind 'set show-all-if-ambiguous on'
    bind 'set menu-complete-display-prefix on'
    bind 'set colored-stats on'
    bind 'set colored-completion-prefix on'
    bind 'TAB:menu-complete'
    bind '"\e[Z": menu-complete-backward'
    bind '"\e[A": history-search-backward'
    bind '"\e[B": history-search-forward'
    bind '"\eOA": history-search-backward'
    bind '"\eOB": history-search-forward'
fi

# Perintah tambahan
alias ..='cd ..'
alias ...='cd ../..'
alias reload='source ~/.bashrc'
alias banner='leklonn_banner'
mkcd() { mkdir -p -- "$1" && cd -- "$1" || return; }
ports() { ss -tlnp; }
myip() { curl -fsS https://api.ipify.org && echo; }

# Prompt
if command -v oh-my-posh >/dev/null 2>&1; then
    eval "$(oh-my-posh init bash --config "$LEKLONN_DIR/leklonn.omp.json")"
else
    echo 'LEKLONN: oh-my-posh belum terpasang, prompt memakai bawaan Ubuntu.' >&2
fi

if command -v zoxide >/dev/null 2>&1; then
    eval "$(zoxide init bash)"
fi

# Banner. Matikan dengan: export LEKLONN_NO_BANNER=1 (sebelum blok leklonn di ~/.bashrc)
if [ -f "$LEKLONN_DIR/leklonn_banner.sh" ]; then
    . "$LEKLONN_DIR/leklonn_banner.sh"
    if [ -z "${LEKLONN_NO_BANNER:-}" ] && [ "${TERM:-}" != linux ]; then
        leklonn_banner
    fi
fi
