# 🛠️ Kalider's Dotfiles

Kumpulan konfigurasi sistem (*dotfiles*), editor Neovim, terminal multiplexer Tmux, shell (Zsh & Fish), serta skrip otomasi harian untuk lingkungan pengembangan berbasis Linux.

Repositori ini dikelola menggunakan **[GNU Stow](https://www.gnu.org/software/stow/)** untuk manajemen *symlink* yang bersih, modular, dan terisolasi per aplikasi.

---

## 📑 Daftar Isi

- [Prasyarat Sistem](#-prasyarat-sistem)
- [Instalasi Cepat](#-instalasi-cepat)
  - [1. Kloning Repositori](#1-kloning-repositori)
  - [2. Menerapkan Konfigurasi dengan GNU Stow](#2-menerapkan-konfigurasi-dengan-gnu-stow)
- [Modul & Konfigurasi](#-modul--konfigurasi)
  - [Neovim (`nvim`)](#neovim-nvim)
  - [Tmux (`tmux`)](#tmux-tmux)
  - [Shells (`zsh` & `fish`)](#shells-zsh--fish)
  - [Git & Terminal UI (`lazygit` & `herdr`)](#git--terminal-ui-lazygit--herdr)
  - [PHP Tooling (`phpactor`)](#php-tooling-phpactor)
  - [Antigravity AI (`antigravity`)](#antigravity-ai-antigravity)
- [Helper Scripts (`scripts/`)](#-helper-scripts-scripts)
  - [`php-manager.sh`](#php-managersh)
  - [`tmux-new`](#tmux-new)
  - [`tmux-ide` & `tmux-ide2`](#tmux-ide--tmux-ide2)
- [Pemeliharaan (*Maintenance*)](#-pemeliharaan-maintenance)

---

## 📋 Prasyarat Sistem

Pastikan aplikasi pendukung berikut telah terpasang pada sistem sebelum menerapkan konfigurasi:

```bash
# Contoh instalasi paket umum di Ubuntu / Debian
sudo apt update
sudo apt install -y git stow tmux zsh fish curl ripgrep fd-find
```

- **GNU Stow**: Wajib untuk symlink package modular.
- **Git**: Untuk manajemen repositori.
- **Neovim** (>= 0.9.0): Direkomendasikan versi terbaru untuk dukungan LazyVim optimal.
- **Zsh & Oh My Zsh** (opsional tapi direkomendasikan jika menggunakan Zsh).
- **Fish Shell** (opsional jika menggunakan Fish).

---

## 🚀 Instalasi Cepat

### 1. Kloning Repositori

Kloning repositori ini tepat ke direktori `~/.dotfiles`:

```bash
git clone https://github.com/<username>/.dotfiles.git ~/.dotfiles
cd ~/.dotfiles
```

### 2. Menerapkan Konfigurasi dengan GNU Stow

GNU Stow akan membuat *symlink* dari modul-modul di dalam `~/.dotfiles` ke direktori `$HOME` (`~/`) Anda.

#### Menerapkan Semua Modul Sekaligus:
```bash
cd ~/.dotfiles
stow nvim tmux zsh fish lazygit herdr phpactor
```

#### Menerapkan Per Modul (Spesifik):
```bash
cd ~/.dotfiles

# Pasang konfigurasi Neovim saja
stow nvim

# Pasang konfigurasi Tmux saja
stow tmux

# Pasang konfigurasi shell
stow zsh
stow fish
```

> [!NOTE]
> Jika terdapat konflik berkas konfigurasi lama (misal sudah ada `~/.zshrc` atau `~/.config/nvim` bawaan), cadangkan atau hapus terlebih dahulu berkas tersebut sebelum menjalankan perintah `stow`.

---

## 📦 Modul & Konfigurasi

### Neovim (`nvim`)
- **Framework**: Berbasis [LazyVim](https://www.lazyvim.org/).
- **Lokasi Target**: `~/.config/nvim/`
- **Kustomisasi**:
  - `lua/plugins/lint.lua`: Konfigurasi linter per filetype.
  - `lua/plugins/none-ls.lua`: Integrasi `none-ls.nvim` dengan penyesuaian filter diagnostic PHP/PHPStan.
  - Kustomisasi keymap dan formatting otomatis.

### Tmux (`tmux`)
- **Lokasi Target**: `~/.config/tmux/`
- **Fitur**:
  - Dukungan tema Solarized / Dark modern (`theme.conf` & `statusline.conf`).
  - Dilengkapi dengan **TPM (Tmux Plugin Manager)** di `plugins/tpm` untuk manajemen plugin yang mudah.
  - Untuk memuat plugin pertama kali di Tmux, tekan `Prefix + I` (kapital I).

### Shells (`zsh` & `fish`)
- **Zsh (`zsh`)**:
  - **Lokasi Target**: `~/.zshrc`
  - Tema: `oxide` (Oh My Zsh).
  - Plugin: `git`, `zsh-nvm`, `z`.
  - Dilengkapi alias praktis: `ll`, `gs`, `gp`, `vim -> nvim`, serta alias untuk helper scripts.
- **Fish (`fish`)**:
  - **Lokasi Target**: `~/.config/fish/`
  - Konfigurasi prompt modern (Tide prompt), aliases umum, serta pemuatan modular `config-local.fish`.

### Git & Terminal UI (`lazygit` & `herdr`)
- **Lazygit**: Konfigurasi TUI Git di `~/.config/lazygit/config.yml`.
- **Herdr**: Terminal tab & workspace manager di `~/.config/herdr/config.toml` dengan tema Solarized dan tata letak minimalis tanpa batas luar.

### PHP Tooling (`phpactor`)
- **Lokasi Target**: `~/.config/phpactor/phpactor.json`
- Menangani pengaturan LSP dan integrasi toolchain PHP internal.

### Antigravity AI (`antigravity`)
- Berisi plugin dan skill kustom untuk Antigravity CLI / agent tools:
  - `kalider:git-commit`: Skill analisis otomatis perubahan kode, memecah komit atomik (Atomic Commits), dan eksekusi pesan sesuai standar **Conventional Commits 1.0.0**.

---

## 🛠️ Helper Scripts (`scripts/`)

Repositori ini menyertakan skrip utilitas harian di direktori `scripts/`. Skrip ini dapat dijalankan langsung atau melalui alias Zsh yang sudah tersedia di `~/.zshrc`.

### `php-manager.sh`
Skrip utilitas interaktif untuk instalasi cepat dan pergantian versi aktif PHP CLI:
- **Lokasi**: `~/.dotfiles/scripts/php-manager.sh`
- **Cara Menjalankan**:
  ```bash
  sudo ~/.dotfiles/scripts/php-manager.sh
  ```
- **Fitur**:
  1. Instalasi versi PHP (mendukung PHP 8.2, 8.3, 8.4, hingga 8.5) beserta ekstensi umum (curl, mbstring, xml, zip, mysql, intl, dll).
  2. Beralih versi default PHP aktif (`update-alternatives`).
  3. Menampilkan status versi PHP yang sedang aktif saat ini.

### `tmux-new`
Membuat sesi Tmux baru atau otomatis menempel (*attach*) ke sesi yang sudah ada dengan nama sesi sesuai folder direktori aktif saat ini:
- **Alias Zsh**: `tmux-new`
- **Cara Menjalankan**:
  ```bash
  tmux-new
  ```

### `tmux-ide` & `tmux-ide2`
Membagi pane Tmux secara otomatis menjadi tata letak IDE:
- **`tmux-ide`**:
  - Split horizontal 30% di sisi kanan (terminal samping).
  - Split vertikal 30% di sisi kiri bawah, lalu split horizontal 50% di bawah.
  - Mengembalikan fokus ke pane editor utama.
  - **Alias Zsh**: `tmux-ide`
- **`tmux-ide2`**:
  - Variasi tata letak split pane alternatif sesuai kebutuhan alur kerja.
  - **Alias Zsh**: `tmux-ide2`

---

## 💡 Pemeliharaan (*Maintenance*)

### Melepas Symlink Modul (*Unstow*)
Jika ingin menonaktifkan atau melepas konfigurasi suatu modul:
```bash
cd ~/.dotfiles
stow -D nvim     # Menghapus symlink konfigurasi nvim
stow -D tmux     # Menghapus symlink konfigurasi tmux
```

### Memperbarui / Restow Symlink
Jika menambahkan file baru ke dalam modul:
```bash
cd ~/.dotfiles
stow -R nvim     # Melakukan re-stow untuk memperbarui link
```
