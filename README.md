# LEKLONN Terminal

Template tampilan **Windows Terminal**, **Oh My Posh**, dan **PowerShell** bertema *dark cyber blue*: prompt dua baris, banner startup `LEKLONN SYS`, dan palet warna biru es yang seragam.

```text
┌─[ ◈ LEKLONN ]─[  ~\project ]─[ main ● ]                    [ 15:04 ]
└─
```

*(Ilustrasi. Tampilan asli memakai ikon Nerd Font dan warna.)*

## Fitur

- **Prompt**: path, branch dan status git, kode error, versi Python/Node/Go, durasi perintah (di atas 500 ms), dan jam.
- **Banner startup**: logo bergradasi dengan animasi `CHARGEMENT DU TERMINAL . . . .`. Ketik `banner` untuk menampilkannya lagi.
- **Color scheme `LEKLONN`** untuk Windows Terminal, lengkap dengan tema tab dan jendela gelap.
- **Efek CRT scanline**, dinyalakan atau dimatikan dengan `Alt+Shift+R`.
- **Warna sintaks PSReadLine** yang senada, plus saran perintah dari riwayat.

## Prasyarat

| Kebutuhan | Cara pasang |
| --- | --- |
| Windows Terminal | Microsoft Store |
| PowerShell 7 | `winget install Microsoft.PowerShell` |
| Oh My Posh | `winget install JanDeDobbeleer.OhMyPosh` |
| zoxide | `winget install ajeetdsouza.zoxide` |
| Terminal-Icons | `Install-Module Terminal-Icons -Scope CurrentUser` |
| Font CaskaydiaCove NF | `oh-my-posh font install CascadiaCode` |

zoxide dan Terminal-Icons dipanggil oleh profil PowerShell 7. Tanpa keduanya, muncul pesan error saat terminal dibuka.

## Pemasangan

> [!WARNING]
> Installer **mengganti seluruh** profil PowerShell dan `settings.json` Windows Terminal, bukan menggabungkannya. Kedua profil PowerShell dan `settings.json` yang lama dicadangkan di folder yang sama dengan akhiran `.bak_<tanggal>`.

1. Unduh atau clone repo ini, lalu buka PowerShell di foldernya.
2. Jalankan:

   ```powershell
   powershell -ExecutionPolicy Bypass -File .\install.ps1
   ```

3. Buka ulang Windows Terminal.

Kalau folder Documents Anda dialihkan ke OneDrive, salin file profil secara manual ke lokasi yang ditunjukkan `$PROFILE`, karena installer memakai `$HOME\Documents`.

### Mengembalikan setelan lama

Hapus file yang terpasang, lalu ganti nama file `.bak_<tanggal>` ke nama aslinya.

## Struktur

| File | Dipasang ke |
| --- | --- |
| `oh-my-posh/leklonn.omp.json` | `~\oh-my-posh-themes\` |
| `powershell/leklonn_banner.ps1` | `~\Documents\PowerShell\` |
| `powershell/PowerShell7_profile.ps1` | `~\Documents\PowerShell\Microsoft.PowerShell_profile.ps1` |
| `powershell/WindowsPowerShell_profile.ps1` | `~\Documents\WindowsPowerShell\Microsoft.PowerShell_profile.ps1` |
| `windows-terminal/settings.json` | `LocalState` milik Windows Terminal |
| `install.ps1` | Menyalin semua file di atas |

## Perintah tambahan (PowerShell 7)

| Perintah | Fungsi |
| --- | --- |
| `ll` | Daftar file, termasuk yang tersembunyi |
| `touch <file>` | Membuat file kosong (**menimpa** file yang sudah ada) |
| `mkcd <dir>` | Membuat folder lalu masuk ke dalamnya |
| `..` / `...` | Naik satu / dua folder |
| `which <cmd>` | Lokasi sebuah perintah |
| `grep <pola>` | Menyaring teks dari pipeline |
| `ports` | Port TCP yang sedang listen |
| `myip` | IP publik (lewat api.ipify.org) |
| `reload` | Memuat ulang profil |

## Palet utama

| Warna | Hex |
| --- | --- |
| Latar | `#0B1318` |
| Teks | `#D8EEF3` |
| Cyan | `#7CC1D1` |
| Biru baja | `#5C99AD` |
| Biru es | `#C0E0F0` |
| Teal | `#8AD6CE` |
| Merah | `#E28590` |
