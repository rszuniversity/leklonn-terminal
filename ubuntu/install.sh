#!/usr/bin/env bash
# Installer LEKLONN Terminal untuk Ubuntu (Bash + Ptyxis).
#   ./install.sh              memasang
#   ./install.sh --uninstall  menghapus dan mengembalikan setelan Ptyxis
set -euo pipefail

root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
conf="${XDG_CONFIG_HOME:-$HOME/.config}/leklonn"
palette_dir="${XDG_DATA_HOME:-$HOME/.local/share}/org.gnome.Ptyxis/palettes"
backup="$conf/ptyxis-backup"
bashrc="$HOME/.bashrc"
begin='# >>> leklonn >>>'
end='# <<< leklonn <<<'
app=org.gnome.Ptyxis

info() { printf '\e[36m%s\e[0m\n' "$*"; }
warn() { printf '\e[33mPerhatian: %s\e[0m\n' "$*" >&2; }

if [ "$(id -u)" -eq 0 ]; then
    echo 'Jalankan tanpa sudo. LEKLONN dipasang untuk pengguna yang sedang login.' >&2
    exit 1
fi

has_ptyxis() {
    command -v gsettings >/dev/null 2>&1 &&
        gsettings list-schemas 2>/dev/null | grep -x "$app" >/dev/null
}

# Simpan nilai lama sekali saja, lalu pasang nilai baru.
set_key() { # schema key nilai
    if ! grep -qsF "$1 $2 " "$backup"; then
        printf '%s %s %s\n' "$1" "$2" "$(gsettings get "$1" "$2")" >> "$backup"
    fi
    gsettings set "$1" "$2" "$3"
}

has_block() {
    [ -f "$bashrc" ] && grep -qxF "$begin" "$bashrc" && grep -qxF "$end" "$bashrc"
}

backup_bashrc() {
    [ -f "$bashrc" ] || return 0
    cp -- "$bashrc" "$bashrc.bak_$(date +%Y%m%d_%H%M%S)"
}

uninstall() {
    if has_block; then
        backup_bashrc
        local tmp
        tmp=$(mktemp)
        awk -v b="$begin" -v e="$end" '$0==b{skip=1} !skip{print} $0==e{skip=0}' "$bashrc" > "$tmp"
        cat -- "$tmp" > "$bashrc"
        rm -f -- "$tmp"
    fi
    if [ -f "$backup" ] && has_ptyxis; then
        local schema key value
        while read -r schema key value; do
            gsettings set "$schema" "$key" "$value" || warn "gagal mengembalikan $key"
        done < "$backup"
    fi
    rm -f -- "$palette_dir/leklonn.palette" "$backup" \
        "$conf/leklonn.sh" "$conf/leklonn_banner.sh" "$conf/leklonn.omp.json"
    rmdir -- "$conf" 2>/dev/null || true
    info 'LEKLONN sudah dihapus. Buka terminal baru.'
}

setup_ptyxis() {
    if ! has_ptyxis; then
        warn 'Ptyxis tidak ditemukan. Prompt dan banner tetap terpasang, tetapi warna terminal perlu diatur manual.'
        return 0
    fi

    mkdir -p -- "$palette_dir"
    cp -- "$root/leklonn.palette" "$palette_dir/leklonn.palette"

    local uuid profile cols
    uuid=$(gsettings get "$app" default-profile-uuid | tr -d "'")
    if [ -z "$uuid" ]; then
        warn 'Profil Ptyxis belum ada. Buka Ptyxis sekali, lalu jalankan installer ini lagi.'
        return 0
    fi

    profile="$app.Profile:/org/gnome/Ptyxis/Profiles/$uuid/"
    set_key "$profile" palette "'leklonn'"
    set_key "$profile" opacity 0.92

    # Logo penuh butuh 91 kolom, sedangkan jendela bawaan Ptyxis 80 kolom.
    cols=$(gsettings get "$app" default-columns | awk '{print $NF}')
    if [ "$cols" -lt 110 ]; then
        set_key "$app" default-columns 110
    fi

    if command -v fc-list >/dev/null 2>&1 && fc-list : family | grep -F 'CaskaydiaCove NF' >/dev/null; then
        set_key "$app" font-name "'CaskaydiaCove NF 11'"
        set_key "$app" use-system-font false
    else
        warn 'Font CaskaydiaCove NF belum terpasang. Jalankan: oh-my-posh font install CascadiaCode, lalu ulangi installer ini.'
    fi
}

install_all() {
    info 'Memasang LEKLONN Terminal...'
    mkdir -p -- "$conf"
    cp -- "$root/leklonn.sh" "$root/leklonn_banner.sh" "$conf/"
    cp -- "$root/../oh-my-posh/leklonn.omp.json" "$conf/leklonn.omp.json"

    if ! has_block; then
        backup_bashrc
        # shellcheck disable=SC2016
        printf '\n%s\n%s\n%s\n' "$begin" \
            'if [ -f "${XDG_CONFIG_HOME:-$HOME/.config}/leklonn/leklonn.sh" ]; then . "${XDG_CONFIG_HOME:-$HOME/.config}/leklonn/leklonn.sh"; fi' \
            "$end" >> "$bashrc"
    fi

    setup_ptyxis

    PATH="$HOME/.local/bin:$HOME/bin:$PATH"
    command -v oh-my-posh >/dev/null 2>&1 || warn 'oh-my-posh belum terpasang. Lihat bagian Ubuntu di README.'
    command -v zoxide >/dev/null 2>&1 || warn 'zoxide belum terpasang (opsional): sudo apt install zoxide'
    info 'Selesai! Buka jendela terminal baru.'
}

case "${1:-}" in
    '') install_all ;;
    --uninstall) uninstall ;;
    *) echo "Pemakaian: $0 [--uninstall]" >&2; exit 2 ;;
esac
