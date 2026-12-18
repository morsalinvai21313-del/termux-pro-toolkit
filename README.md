<div align="center">

# ⚡ Termux Pro Toolkit

### The all-in-one professional toolkit for your terminal

![Platform](https://img.shields.io/badge/platform-Android%20%7C%20Windows%20%7C%20Linux-blue?style=for-the-badge)
![Shell](https://img.shields.io/badge/shell-Bash-4EAA25?style=for-the-badge&logo=gnubash&logoColor=white)
![License](https://img.shields.io/badge/license-MIT-green?style=for-the-badge)
![Root](https://img.shields.io/badge/root-not%20required-orange?style=for-the-badge)

**🌐 Network Scanner · 🔐 Password Lab · 📶 Wi-Fi Analyzer · 📁 File Manager · 🔳 QR · 💾 Backup · 📊 Monitor**

📢 **Telegram Channel:** [anonymous_modder_king](https://t.me/anonymous_modder_king)
👥 **Telegram Group:** [Join the group](https://t.me/+XFqcVyz9T78yYjg1)

</div>

---

## 📸 Screenshots

### Main Menu — animated gradient design
![Menu](screenshots/menu.svg)

### Network Scanner — who is on my Wi-Fi
![Network Scanner](screenshots/network-scanner.svg)

### Password Lab — strength test in seconds
![Password Lab](screenshots/password-lab.svg)

## ✨ Features

| # | Tool | What it does |
|---|---|---|
| 1 | 🌐 **Network Scanner** | See everyone on your Wi-Fi — device name, IP address and open ports, fast parallel scan |
| 2 | 🔐 **Password Lab** | Test your own password strength in seconds: score %, entropy, GPU crack-time estimate, weak-pattern detection (admin123, qwerty, dates…) + strong password generator |
| 3 | 📶 **Wi-Fi Analyzer** | Connection info, gateway, DNS and internet speed test |
| 4 | 📁 **File Manager** | Browse folders in a colorful terminal UI |
| 5 | 🔳 **QR Generator** | Turn any text/link into a QR code (terminal + PNG) |
| 6 | 💾 **Backup Tool** | One-click backup of your Termux configs |
| 7 | 📊 **System Monitor** | CPU cores, RAM, storage, battery, uptime, load |
| 8 | 📢 **Telegram** | Channel & group links |

Every option opens with a **loading animation**, gradient colors and a professional menu. Pure Bash, works offline, **no root needed**.

> ⚠️ Use only on your own devices/networks or with permission. The Password Lab tests the strength of passwords you type — it does not attack other people's accounts or Wi-Fi.

---

## 🚀 One-Click Install

### 📱 Android (Termux)

```bash
pkg update && pkg install git nmap termux-api -y && git clone https://github.com/morsalinvai21313-del/termux-pro-toolkit.git && cd termux-pro-toolkit && bash install.sh
```

Then just type:

```bash
toolkit
```

> Use the **F-Droid** version of Termux. Install the **Termux:API** app for Wi-Fi/battery info.

### 🪟 Windows

**WSL (recommended)** or **Git Bash** — open the terminal and run:

```bash
git clone https://github.com/morsalinvai21313-del/termux-pro-toolkit.git && cd termux-pro-toolkit && bash install.sh
```

### 🐧 Linux

```bash
git clone https://github.com/morsalinvai21313-del/termux-pro-toolkit.git && cd termux-pro-toolkit && bash install.sh
```

---

## 🎛️ Usage

```bash
toolkit              # animated menu
toolkit scan         # network scanner directly
toolkit password     # password strength lab
toolkit wifi         # Wi-Fi analyzer + speed test
toolkit files        # file manager
toolkit qr           # QR generator
toolkit backup       # backup configs
toolkit monitor      # system monitor
bash uninstall.sh    # remove completely
```

## 📁 Project Structure

```text
termux-pro-toolkit/
├── toolkit.sh        # All-in-one toolkit (menu + 8 tools)
├── install.sh        # One-click installer + 'toolkit' alias
├── uninstall.sh      # Clean removal
├── screenshots/      # Preview images
├── LICENSE           # MIT
└── README.md
```

## ❓ FAQ

**Device names show "unknown-device"?**
Phones often hide their names. IPs and open ports still show; the router (`.1`) and your own phone are labeled.

**Battery/Wi-Fi info missing?**
Install the Termux:API app (F-Droid) + `pkg install termux-api`.

**Does it need root?**
No. Works on any unrooted phone.

## 📢 Community

- Telegram Channel: https://t.me/anonymous_modder_king
- Telegram Group: https://t.me/+XFqcVyz9T78yYjg1

## 📄 License

MIT © [morsalinvai21313-del](https://github.com/morsalinvai21313-del) — free for everyone.

<div align="center">

**⭐ Star this repo if you like it!**

</div>
