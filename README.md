<div align="center">

# LEKLONN Terminal

**A *dark cyber blue* terminal theme for Windows and Ubuntu**

![Fan project, unofficial](https://img.shields.io/badge/Fan_project-unofficial-E28590?style=for-the-badge&labelColor=0B1318)
![Windows: PowerShell 7 and 5.1](https://img.shields.io/badge/Windows-PowerShell-5C99AD?style=for-the-badge&labelColor=0B1318)
![Ubuntu: Bash and Ptyxis](https://img.shields.io/badge/Ubuntu-Bash_%2B_Ptyxis-7CC1D1?style=for-the-badge&labelColor=0B1318)
[![License: MIT](https://img.shields.io/badge/License-MIT-8AD6CE?style=for-the-badge&labelColor=0B1318)](LICENSE)

<img src="assets/screenshot.png" alt="Windows Terminal showing the LEKLONN SYS startup banner and the LEKLONN prompt" width="860">

[Prologue](#prologue) · [Features](#features) · [Windows](#install-on-windows) · [Ubuntu](#install-on-ubuntu) · [Commands](#extra-commands) · [Palette](#palette) · [Structure](#structure) · [License](#license-and-credits)

</div>

> [!IMPORTANT]
> **This is a fan project, not an official one.** This repo is not made, endorsed, or approved by My Chemical Romance, their management, their label, or their concert promoters. The official site is [leklonn.com](https://www.leklonn.com).

## Prologue

> *« Un nouveau système d'exploitation pour l'apprentissage et la réflexion. »*
>
> A new operating system for learning and thinking.
> <br><sub>From the LEKLONN SYS flyer</sub>

Lyon, France. Twin brothers Nicolas and Noé Cerceau found Leklonn Systems. They promise an operating system for every home, every school, and every laboratory in the world.

The company never existed. Leklonn is a fictional company from **PHANTOM: TERMINAL**, the Asian chapter of **My Chemical Romance**'s *Long Live The Black Parade* tour, which came through Southeast Asia, including Kuala Lumpur and Jakarta, in November 2026. On the stage screens, its system collapsed. On [leklonn.com](https://www.leklonn.com), one line is still loading:

```text
CHARGEMENT DU TERMINAL . . . .
```

This project imagines that the terminal finally finished loading, on your computer.

<sub>Read the story (in Indonesian): <a href="https://rri.co.id/bandung/hiburan/2928938/phantom-terminalbabak-akhir-konser-my-chemical-romance-di-jakarta">RRI Bandung</a> · <a href="https://rri.co.id/hiburan/2917828/ada-cerita-tersembunyi-di-konser-mcr-jakarta-inilah-petunjuknya">RRI Jakarta</a></sub>

## Features

<img src="assets/prompt.svg" alt="Illustration of the LEKLONN prompt: path, git status, error code, Python version, command duration, and clock" width="100%">

<sub>Illustration of the prompt inside a git repository. The real one also uses Nerd Font icons.</sub>

- **Informative prompt**: path, git branch and status, error code, Python/Node/Go version, command duration (above 500 ms), and a clock.
- **Startup banner**: a gradient logo with a `CHARGEMENT DU TERMINAL . . . .` animation. Type `banner` to show it again.
- **One palette everywhere**: the terminal colors, tabs, and prompt all share the same palette.

| | Windows | Ubuntu |
| --- | --- | --- |
| Terminal | Windows Terminal | Ptyxis (default on Ubuntu 26.04) |
| Shell | PowerShell 7 and 5.1 | Bash |
| Prompt and banner | Yes | Yes |
| History suggestions | Automatic, accept with `→` | Type a prefix, then press `↑` |
| Syntax colors while typing | Yes | No |
| CRT scanline effect | Yes, `Alt+Shift+R` | No |

## Install on Windows

**1. Install the prerequisites**

Get Windows Terminal from the Microsoft Store. Install the rest from PowerShell:

```powershell
winget install Microsoft.PowerShell
winget install JanDeDobbeleer.OhMyPosh
winget install ajeetdsouza.zoxide
```

Open a new terminal with **PowerShell 7**, then run:

```powershell
Install-Module Terminal-Icons -Scope CurrentUser
oh-my-posh font install CascadiaCode
```

**2. Install LEKLONN**

> [!WARNING]
> The installer **replaces** your PowerShell profiles and Windows Terminal `settings.json` entirely. It does not merge them. The old files are backed up in the same folder with a `.bak_<date>` suffix.

```powershell
git clone https://github.com/rszuniversity/leklonn-terminal.git
cd leklonn-terminal
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

**3. Restart Windows Terminal**

<details>
<summary><b>Restoring your old settings</b></summary>
<br>

Delete the installed files, then rename the `.bak_<date>` files back to their original names.

</details>

<details>
<summary><b>Troubleshooting</b></summary>
<br>

| Symptom | Fix |
| --- | --- |
| Icons show up as boxes | Install the CaskaydiaCove NF font, then restart the terminal |
| `zoxide` or `Terminal-Icons` errors at startup | Install both. The PowerShell 7 profile loads them |
| The theme doesn't show up and your Documents folder is in OneDrive | Copy the profile files manually to the path shown by `$PROFILE`, because the installer uses `$HOME\Documents` |

</details>

## Install on Ubuntu

Built for Ubuntu 26.04 with Bash and Ptyxis.

**1. Install the prerequisites**

```bash
sudo apt install git curl unzip fontconfig zoxide
curl -s https://ohmyposh.dev/install.sh | bash -s
export PATH="$HOME/.local/bin:$HOME/bin:$PATH"
oh-my-posh font install CascadiaCode
```

**2. Install LEKLONN**

```bash
git clone https://github.com/rszuniversity/leklonn-terminal.git
cd leklonn-terminal
./ubuntu/install.sh
```

**3. Open a new terminal window**

> [!NOTE]
> The installer only **appends one block** to the end of `~/.bashrc` (the old file is backed up as `.bashrc.bak_<date>`). In Ptyxis, it changes the palette and opacity of your default profile, plus the font and default window width.

<details>
<summary><b>Uninstalling LEKLONN</b></summary>
<br>

```bash
./ubuntu/install.sh --uninstall
```

This removes the block from `~/.bashrc` and restores your previous Ptyxis settings.

</details>

<details>
<summary><b>Troubleshooting</b></summary>
<br>

| Symptom | Fix |
| --- | --- |
| The small version of the logo appears | Widen the window to at least 91 columns, then type `banner` |
| Icons show up as boxes | Install the font (step 1), run the installer again, then open a new window |
| The installer says `Profil Ptyxis belum ada` (no Ptyxis profile yet) | Open Ptyxis once, then run the installer again |
| You don't want the banner every time a terminal opens | Add `export LEKLONN_NO_BANNER=1` to `~/.bashrc`, before the `leklonn` block |

</details>

## Extra commands

| Command | What it does | Windows | Ubuntu |
| --- | --- | :---: | :---: |
| `banner` | Show the LEKLONN banner | ✓ | ✓ |
| `mkcd <dir>` | Create a folder and enter it | ✓ | ✓ |
| `..` / `...` | Go up one / two folders | ✓ | ✓ |
| `ports` | List listening TCP ports | ✓ | ✓ |
| `myip` | Public IP address (via api.ipify.org) | ✓ | ✓ |
| `reload` | Reload the profile | ✓ | ✓ |
| `ll` | List files, including hidden ones | ✓ | built in |
| `which <cmd>` | Locate a command | ✓ | built in |
| `grep <pattern>` | Filter text from the pipeline | ✓ | built in |
| `touch <file>` | Create an empty file. On Windows, it **overwrites** an existing file | ✓ | built in |

<sub>On Windows, these commands are available in PowerShell 7. PowerShell 5.1 only has `banner`.</sub>

## Palette

<img src="assets/palette.svg" alt="LEKLONN palette: 0B1318, 3D606E, 5C99AD, 7CC1D1, C0E0F0, D8EEF3, 8AD6CE, E28590" width="100%">

## Structure

```text
leklonn-terminal
├── install.ps1                          Windows installer
├── oh-my-posh
│   └── leklonn.omp.json                 Prompt theme (Windows and Ubuntu)
├── powershell
│   ├── leklonn_banner.ps1               Startup banner
│   ├── PowerShell7_profile.ps1          PowerShell 7 profile
│   └── WindowsPowerShell_profile.ps1    Windows PowerShell 5.1 profile
├── windows-terminal
│   └── settings.json                    Color scheme, theme, and shortcuts
├── ubuntu
│   ├── install.sh                       Ubuntu installer and uninstaller
│   ├── leklonn.sh                       Bash settings
│   ├── leklonn_banner.sh                Startup banner
│   └── leklonn.palette                  Ptyxis color palette
├── assets                               Images for this README
└── LICENSE                              MIT license for the code
```

## License and credits

The code in this repo is released under the [MIT License](LICENSE).

The license does not cover the LEKLONN SYS name and logo, PHANTOM: TERMINAL, or My Chemical Romance, which belong to their respective owners. The logo in the banner is a fan-made text rendition. This repo does not include any official image or audio files.
