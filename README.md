<div align="center">

# LEKLONN Terminal

**Tema terminal *dark cyber blue* untuk Windows dan Ubuntu**

![Proyek penggemar, tidak resmi](https://img.shields.io/badge/Proyek_penggemar-tidak_resmi-E28590?style=for-the-badge&labelColor=0B1318)
![Windows: PowerShell 7 dan 5.1](https://img.shields.io/badge/Windows-PowerShell-5C99AD?style=for-the-badge&labelColor=0B1318)
![Ubuntu: Bash dan Ptyxis](https://img.shields.io/badge/Ubuntu-Bash_%2B_Ptyxis-7CC1D1?style=for-the-badge&labelColor=0B1318)

<img src="assets/screenshot.png" alt="Windows Terminal dengan banner startup LEKLONN SYS dan prompt LEKLONN" width="860">

[Prolog](#prolog) · [Fitur](#fitur) · [Windows](#pemasangan-di-windows) · [Ubuntu](#pemasangan-di-ubuntu) · [Perintah](#perintah-tambahan) · [Palet](#palet) · [Struktur](#struktur) · [Kredit](#kredit)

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

Proyek ini membayangkan terminal itu akhirnya selesai dimuat, di komputer Anda.

<sub>Baca ceritanya: <a href="https://rri.co.id/bandung/hiburan/2928938/phantom-terminalbabak-akhir-konser-my-chemical-romance-di-jakarta">RRI Bandung</a> · <a href="https://rri.co.id/hiburan/2917828/ada-cerita-tersembunyi-di-konser-mcr-jakarta-inilah-petunjuknya">RRI Jakarta</a></sub>

## Fitur

<img src="assets/prompt.svg" alt="Ilustrasi prompt LEKLONN: path, status git, kode error, versi Python, durasi perintah, dan jam" width="100%">

<sub>Ilustrasi prompt di dalam repo git. Tampilan aslinya juga memakai ikon Nerd Font.</sub>

- **Prompt informatif**: path, branch dan status git, kode error, versi Python/Node/Go, durasi perintah (di atas 500 ms), dan jam.
- **Banner startup**: logo bergradasi dengan animasi `CHARGEMENT DU TERMINAL . . . .`. Ketik `banner` untuk menampilkannya lagi.
- **Palet seragam**: warna terminal, tab, dan prompt memakai palet yang sama.

| | Windows | Ubuntu |
| --- | --- | --- |
| Terminal | Windows Terminal | Ptyxis (bawaan Ubuntu 26.04) |
| Shell | PowerShell 7 dan 5.1 | Bash |
| Prompt dan banner | Ya | Ya |
| Saran dari riwayat | Otomatis, terima dengan `→` | Ketik awalan, lalu tekan `↑` |
| Warna sintaks saat mengetik | Ya | Tidak |
| Efek CRT scanline | Ya, `Alt+Shift+R` | Tidak |

## Pemasangan di Windows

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

## Pemasangan di Ubuntu

Dibuat untuk Ubuntu 26.04 dengan Bash dan Ptyxis.

**1. Pasang prasyarat**

```bash
sudo apt install git curl unzip fontconfig zoxide
curl -s https://ohmyposh.dev/install.sh | bash -s
export PATH="$HOME/.local/bin:$HOME/bin:$PATH"
oh-my-posh font install CascadiaCode
```

**2. Pasang LEKLONN**

```bash
git clone https://github.com/rszuniversity/leklonn-terminal.git
cd leklonn-terminal
./ubuntu/install.sh
```

**3. Buka jendela terminal baru**

> [!NOTE]
> Installer hanya **menambahkan satu blok** di akhir `~/.bashrc` (file lama dicadangkan sebagai `.bashrc.bak_<tanggal>`). Di profil bawaan Ptyxis, yang diubah adalah palet, transparansi, font, dan lebar jendela.

<details>
<summary><b>Menghapus LEKLONN</b></summary>
<br>

```bash
./ubuntu/install.sh --uninstall
```

Perintah ini menghapus blok di `~/.bashrc` dan mengembalikan setelan Ptyxis sebelumnya.

</details>

<details>
<summary><b>Kendala umum</b></summary>
<br>

| Gejala | Solusi |
| --- | --- |
| Logo tampil versi kecil | Lebarkan jendela sampai minimal 91 kolom, lalu ketik `banner` |
| Ikon tampil sebagai kotak | Pasang fontnya (langkah 1), jalankan installer lagi, lalu buka jendela baru |
| Muncul "Profil Ptyxis belum ada" | Buka Ptyxis sekali, lalu jalankan installer lagi |
| Tidak ingin banner setiap kali membuka terminal | Tambahkan `export LEKLONN_NO_BANNER=1` di `~/.bashrc`, sebelum blok `leklonn` |

</details>

## Perintah tambahan

| Perintah | Fungsi | Windows | Ubuntu |
| --- | --- | :---: | :---: |
| `banner` | Menampilkan banner LEKLONN | ✓ | ✓ |
| `mkcd <dir>` | Membuat folder lalu masuk ke dalamnya | ✓ | ✓ |
| `..` / `...` | Naik satu / dua folder | ✓ | ✓ |
| `ports` | Port TCP yang sedang listen | ✓ | ✓ |
| `myip` | IP publik (lewat api.ipify.org) | ✓ | ✓ |
| `reload` | Memuat ulang profil | ✓ | ✓ |
| `ll` | Daftar file, termasuk yang tersembunyi | ✓ | bawaan |
| `which <cmd>` | Lokasi sebuah perintah | ✓ | bawaan |
| `grep <pola>` | Menyaring teks dari pipeline | ✓ | bawaan |
| `touch <file>` | Membuat file kosong. Di Windows, **menimpa** file yang sudah ada | ✓ | bawaan |

<sub>Di Windows, perintah ini tersedia di PowerShell 7. PowerShell 5.1 hanya memiliki `banner`.</sub>

## Palet

<img src="assets/palette.svg" alt="Palet LEKLONN: 0B1318, 3D606E, 5C99AD, 7CC1D1, C0E0F0, D8EEF3, 8AD6CE, E28590" width="100%">

## Struktur

```text
leklonn-terminal
├── install.ps1                          Installer Windows
├── oh-my-posh
│   └── leklonn.omp.json                 Tema prompt (Windows dan Ubuntu)
├── powershell
│   ├── leklonn_banner.ps1               Banner startup
│   ├── PowerShell7_profile.ps1          Profil PowerShell 7
│   └── WindowsPowerShell_profile.ps1    Profil Windows PowerShell 5.1
├── windows-terminal
│   └── settings.json                    Color scheme, tema, dan shortcut
├── ubuntu
│   ├── install.sh                       Installer dan uninstaller Ubuntu
│   ├── leklonn.sh                       Setelan Bash
│   ├── leklonn_banner.sh                Banner startup
│   └── leklonn.palette                  Palet warna Ptyxis
└── assets                               Gambar untuk README
```

## Kredit

Nama dan logo LEKLONN SYS, PHANTOM: TERMINAL, serta My Chemical Romance adalah milik pemegang haknya masing-masing. Logo di banner adalah versi teks buatan penggemar. Repo ini tidak menyertakan file gambar atau audio resmi.
