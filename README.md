<div align="center">

# LEKLONN Terminal

**Tema *dark cyber blue* untuk Windows Terminal, Oh My Posh, dan PowerShell**

![Proyek penggemar, tidak resmi](https://img.shields.io/badge/Proyek_penggemar-tidak_resmi-E28590?style=for-the-badge&labelColor=0B1318)
![Windows Terminal](https://img.shields.io/badge/Windows_Terminal-0B1318?style=for-the-badge)
![PowerShell 7 dan 5.1](https://img.shields.io/badge/PowerShell-7_%7C_5.1-5C99AD?style=for-the-badge&labelColor=0B1318)
![Oh My Posh](https://img.shields.io/badge/Oh_My_Posh-tema-7CC1D1?style=for-the-badge&labelColor=0B1318)

<img src="assets/screenshot.png" alt="Windows Terminal dengan banner startup LEKLONN SYS dan prompt LEKLONN" width="860">

[Prolog](#prolog) · [Fitur](#fitur) · [Pemasangan](#pemasangan) · [Perintah](#perintah-tambahan) · [Palet](#palet) · [Struktur](#struktur) · [Kredit](#kredit)

</div>

> [!IMPORTANT]
> **Ini proyek penggemar, bukan proyek resmi.** Repo ini tidak dibuat, didukung, atau disetujui oleh My Chemical Romance, manajemen, label, maupun promotor konsernya. Situs resminya ada di [leklonn.com](https://www.leklonn.com).

## Prolog

> *« Un nouveau système d'exploitation pour l'apprentissage et la réflexion. »*
>
> Sebuah sistem operasi baru untuk belajar dan berpikir.
> <br><sub>Dari selebaran LEKLONN SYS</sub>

Lyon, Prancis. Dua saudara kembar, Nicolas dan Noé Cerceau, mendirikan Leklonn Systems. Mereka menjanjikan sistem operasi untuk setiap rumah, sekolah, dan laboratorium di dunia.

Perusahaan itu tidak pernah ada. Leklonn adalah perusahaan fiktif dalam **PHANTOM: TERMINAL**, babak Asia dari tur *Long Live The Black Parade* milik **My Chemical Romance**, yang singgah di Asia Tenggara, termasuk Kuala Lumpur dan Jakarta, pada November 2026. Di layar panggung, sistemnya runtuh. Di [leklonn.com](https://www.leklonn.com), satu baris masih terus memuat:

```text
CHARGEMENT DU TERMINAL . . . .
```

Proyek ini membayangkan terminal itu akhirnya selesai dimuat, di Windows Anda.

<sub>Baca ceritanya: <a href="https://rri.co.id/bandung/hiburan/2928938/phantom-terminalbabak-akhir-konser-my-chemical-romance-di-jakarta">RRI Bandung</a> · <a href="https://rri.co.id/hiburan/2917828/ada-cerita-tersembunyi-di-konser-mcr-jakarta-inilah-petunjuknya">RRI Jakarta</a></sub>

## Fitur

<img src="assets/prompt.svg" alt="Ilustrasi prompt LEKLONN: path, status git, kode error, versi Python, durasi perintah, dan jam" width="100%">

<sub>Ilustrasi prompt di dalam repo git. Tampilan aslinya juga memakai ikon Nerd Font.</sub>

- **Prompt informatif**: path, branch dan status git, kode error, versi Python/Node/Go, durasi perintah (di atas 500 ms), dan jam.
- **Banner startup**: logo bergradasi dengan animasi `CHARGEMENT DU TERMINAL . . . .`. Ketik `banner` untuk menampilkannya lagi.
- **Tema menyeluruh**: color scheme, tab, dan jendela Windows Terminal memakai palet yang sama.
- **Efek CRT scanline**: nyalakan atau matikan dengan `Alt+Shift+R`.
- **Command line berwarna**: warna sintaks PSReadLine yang senada, plus saran perintah dari riwayat.

## Pemasangan

**1. Pasang prasyarat**

Windows Terminal tersedia di Microsoft Store. Sisanya lewat PowerShell:

```powershell
winget install Microsoft.PowerShell
winget install JanDeDobbeleer.OhMyPosh
winget install ajeetdsouza.zoxide
```

Buka terminal baru dengan **PowerShell 7**, lalu:

```powershell
Install-Module Terminal-Icons -Scope CurrentUser
oh-my-posh font install CascadiaCode
```

**2. Pasang LEKLONN**

> [!WARNING]
> Installer **mengganti seluruh** profil PowerShell dan `settings.json` Windows Terminal, bukan menggabungkannya. File lama dicadangkan di folder yang sama dengan akhiran `.bak_<tanggal>`.

```powershell
git clone https://github.com/rszuniversity/leklonn-terminal.git
cd leklonn-terminal
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

**3. Buka ulang Windows Terminal**

<details>
<summary><b>Mengembalikan setelan lama</b></summary>
<br>

Hapus file yang terpasang, lalu ganti nama file `.bak_<tanggal>` ke nama aslinya.

</details>

<details>
<summary><b>Kendala umum</b></summary>
<br>

| Gejala | Solusi |
| --- | --- |
| Ikon tampil sebagai kotak | Pasang font CaskaydiaCove NF, lalu buka ulang terminal |
| Error `zoxide` atau `Terminal-Icons` saat terminal dibuka | Pasang keduanya. Profil PowerShell 7 memanggilnya |
| Tema tidak muncul dan folder Documents ada di OneDrive | Salin file profil secara manual ke lokasi yang ditunjukkan `$PROFILE`, karena installer memakai `$HOME\Documents` |

</details>

## Perintah tambahan

Tersedia di PowerShell 7, kecuali `banner` yang juga ada di Windows PowerShell 5.1.

| Perintah | Fungsi |
| --- | --- |
| `banner` | Menampilkan banner LEKLONN |
| `ll` | Daftar file, termasuk yang tersembunyi |
| `mkcd <dir>` | Membuat folder lalu masuk ke dalamnya |
| `..` / `...` | Naik satu / dua folder |
| `touch <file>` | Membuat file kosong (**menimpa** file yang sudah ada) |
| `which <cmd>` | Lokasi sebuah perintah |
| `grep <pola>` | Menyaring teks dari pipeline |
| `ports` | Port TCP yang sedang listen |
| `myip` | IP publik (lewat api.ipify.org) |
| `reload` | Memuat ulang profil |

## Palet

<img src="assets/palette.svg" alt="Palet LEKLONN: 0B1318, 3D606E, 5C99AD, 7CC1D1, C0E0F0, D8EEF3, 8AD6CE, E28590" width="100%">

## Struktur

```text
leklonn-terminal
├── install.ps1                          Installer dan backup otomatis
├── oh-my-posh
│   └── leklonn.omp.json                 Tema prompt
├── powershell
│   ├── leklonn_banner.ps1               Banner startup
│   ├── PowerShell7_profile.ps1          Profil PowerShell 7
│   └── WindowsPowerShell_profile.ps1    Profil Windows PowerShell 5.1
├── windows-terminal
│   └── settings.json                    Color scheme, tema, dan shortcut
└── assets                               Gambar untuk README
```

## Kredit

Nama dan logo LEKLONN SYS, PHANTOM: TERMINAL, serta My Chemical Romance adalah milik pemegang haknya masing-masing. Logo di banner adalah versi teks buatan penggemar. Repo ini tidak menyertakan file gambar atau audio resmi.
