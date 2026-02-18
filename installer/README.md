# Fedora Installer Scripts

ชุดสคริปต์ติดตั้งสำหรับ Fedora Linux

## 🚀 ใช้งานง่ายด้วย install_all.sh

```bash
cd installer
./install_all.sh
```

เลือกติดตั้งแบบ:
- **ติดตั้งรายตัว** - เลือกหมายเลข 1-16
- **ติดตั้งทั้งหมด (A)** - ติดตั้งทุกโปรแกรมในครั้งเดียว
- **ออก (Q)** - ยกเลิก

## โปรแกรมที่มี

| โปรแกรม | คำสั่งติดตั้ง | รายละเอียด |
|---------|-------------|-----------|
| **Master Installer** | `./install_all.sh` | เลือกติดตั้งทั้งหมดหรือรายตัว |
|---------|-------------|-----------|
| Ollama | `./install_ollama.sh` | AI model runner (curl) |
| Bruno | `./install_bruno.sh` | API Client (flatpak) |
| Antigravity | `./install_antigravity.sh` | IDE from Google (dnf) |
| Bitwarden | `./install_bitwarden.sh` | Password manager (flatpak) |
| DBeaver | `./install_dbeaver.sh` | Database tool (flatpak) |
| Thunderbird | `./install_thunderbird.sh` | Email client (flatpak) |
| NVIDIA Container Toolkit | `./install_nvidia_container_toolkit.sh` | GPU support for containers (dnf) |
| VS Code | `./install_vscode.sh` | Code editor (dnf) |
| Podman Desktop | `./install_podman_desktop.sh` | Container management (flatpak) |
| Bun | `./install_bun.sh` | JavaScript runtime (curl) |
| OBS Studio | `./install_obs_studio.sh` | Streaming/recording (flatpak) |
| uv | `./install_uv.sh` | Python package manager (curl) |
| NVM + Node.js | `./install_nvm_nodejs.sh` | Node.js version manager (curl) |
| Kdenlive | `./install_kdenlive.sh` | Video editor (flatpak) |
| Discord | `./install_discord.sh` | Chat app (flatpak) |
| Miniconda | `./install_miniconda.sh` | Python distribution (wget) |

## วิธีใช้งาน

```bash
cd installer

# ติดตั้ง Ollama
./install_ollama.sh

# ติดตั้ง Bruno
./install_bruno.sh

# ติดตั้ง Antigravity
./install_antigravity.sh

# ติดตั้ง Bitwarden
./install_bitwarden.sh

# ติดตั้ง DBeaver Community
./install_dbeaver.sh

# ติดตั้ง Thunderbird
./install_thunderbird.sh

# ติดตั้ง NVIDIA Container Toolkit
./install_nvidia_container_toolkit.sh

# ติดตั้ง Visual Studio Code
./install_vscode.sh

# ติดตั้ง Podman Desktop
./install_podman_desktop.sh

# ติดตั้ง Bun
./install_bun.sh

# ติดตั้ง OBS Studio
./install_obs_studio.sh

# ติดตั้ง uv
./install_uv.sh

# ติดตั้ง NVM + Node.js
./install_nvm_nodejs.sh

# ติดตั้ง Kdenlive
./install_kdenlive.sh

# ติดตั้ง Discord
./install_discord.sh

# ติดตั้ง Miniconda
./install_miniconda.sh
```

## ข้อกำหนด

- Fedora Linux (มี `dnf`)
- สิทธิ์ sudo
- การเชื่อมต่ออินเทอร์เน็ต
