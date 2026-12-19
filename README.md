<p align="center">
  <img src="assets/hp-logo.png" width="90" alt="HP Logo" />
  &nbsp;&nbsp;&nbsp;&nbsp;
  <img src="assets/opencore-logo.png" width="90" alt="OpenCore Logo" />
  &nbsp;&nbsp;&nbsp;&nbsp;
  <img src="assets/macos-ventura-logo.png" width="90" alt="macOS Ventura Logo" />
</p>

<h1 align="center">HP Pavilion x360 14-dh1xxx OpenCore EFI</h1>

<p align="center">
  Turn your HP Pavilion x360 (10th Gen Intel) into a smooth macOS Ventura and Ubuntu dual-boot laptop with working Wi-Fi, Bluetooth, audio, trackpad, and a clean graphical boot menu.
</p>

<p align="center">
  <a href="https://github.com/acidanthera/OpenCorePkg"><img src="https://img.shields.io/badge/OpenCore-1.0.8-blue?style=flat-square" alt="OpenCore"></a>
  <a href="https://www.apple.com/macos/"><img src="https://img.shields.io/badge/macOS-Ventura%2013.7.8-black?style=flat-square" alt="macOS Ventura"></a>
  <a href="https://dortania.github.io/OpenCore-Install-Guide/"><img src="https://img.shields.io/badge/CPU-Intel%20i5--10210U-orange?style=flat-square" alt="Intel Comet Lake"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-MIT-green?style=flat-square" alt="License"></a>
</p>

<p align="center">
  <a href="#overview">Overview</a> &bull;
  <a href="#what-works">What Works</a> &bull;
  <a href="#how-it-boots">How It Boots</a> &bull;
  <a href="#folder-guide">Folder Guide</a> &bull;
  <a href="#quick-start">Quick Start</a> &bull;
  <a href="#security-and-privacy">Security</a> &bull;
  <a href="#license">License</a>
</p>

<p align="center">
  <img src="assets/macos/macos-desktop.jpg" width="840" alt="macOS Ventura 13.7.8 Desktop on HP Pavilion x360 14-dh1xxx" />
</p>

## Overview

This repository provides a complete, ready-to-use **OpenCore** setup for running **macOS Ventura (13.7.8)** alongside **Ubuntu** on the **HP Pavilion x360 Convertible 14-dh1xxx**.

If you are new to Hackintosh, you do not need to build drivers or write hardware patches from scratch. Everything required for daily use — including **Wi-Fi, Bluetooth audio, speakers, trackpad gestures, screen brightness keys, battery percentage, and the built-in webcam** — is already configured and tested. When you turn on the laptop, a graphical boot menu lets you pick between Ubuntu and macOS in seconds.

All screenshots, side-by-side OS comparisons, and technical details live in the [docs](docs/) folder so this page stays clean and easy to follow.

## What Works

| Feature | Status | Details |
| :--- | :--- | :--- |
| **Display & Graphics** | Supported | Full 1080p Intel UHD acceleration (`1536 MB`) and HDMI output |
| **Wi-Fi** | Supported | Built-in Realtek RTL8821CE wireless networking works natively |
| **Bluetooth** | Supported | Pairs with wireless headphones and shows battery percentage |
| **Audio & Mic** | Supported | Built-in speakers and microphone work out of the box |
| **Trackpad & Touchscreen** | Supported | Multi-touch gestures stay responsive after sleep and wake |
| **Keyboard & Brightness** | Supported | Typing, volume keys, and screen brightness keys all work |
| **Battery & Sleep** | Supported | Accurate battery percentage and stable lid sleep/wake |
| **USB Ports & Webcam** | Supported | All USB-A / USB-C ports and the HP HD webcam are mapped |
| **NVIDIA MX130 GPU** | Disabled | Turned off to save battery and prevent heat (unsupported in macOS) |
| **Internal SATA Bay** | Unsupported | HP BIOS locks SATA to RAID; install macOS on NVMe or USB |
| **SD Reader & Tablet Sensors** | Unsupported | No macOS driver exists for the card reader or auto-rotate |

## How It Boots

```mermaid
graph TD
    A[Power On Laptop] --> B[Graphical Boot Menu]
    B -->|Default| C[Ubuntu Linux]
    B -->|Selected| D[macOS Ventura 13.7.8]
```

## Folder Guide

```text
.
├── EFI/            # Ready-to-use OpenCore bootloader, drivers, and kexts
├── acpi-source/    # Source files for custom laptop hardware patches
├── docs/           # Installation, dual-boot, kext credits, and OS comparison guides
└── assets/         # Logos and redacted Ubuntu / macOS comparison screenshots
```

## Quick Start

1. Clone this repository:
   ```bash
   git clone https://github.com/dulithdivisekara/hp-pavilion-x360-14-dh1xxx-opencore-efi.git
   cd hp-pavilion-x360-14-dh1xxx-opencore-efi
   ```
2. Generate your own unique Mac serial numbers for `MacBookPro16,3` using [GenSMBIOS](https://github.com/corpnewt/GenSMBIOS) and add them under `PlatformInfo -> Generic` in `EFI/OC/config.plist`.
3. Follow the guides in [docs](docs/):
   - [Installation Guide](docs/INSTALLATION.md) — BIOS settings, recovery download, and disk setup
   - [Dual-Boot Switcher](docs/DUAL_BOOT_OPENCANOPY.md) — Graphical boot menu and automatic startup
   - [Post-Install Guide](docs/POST_INSTALL.md) — Sleep fixes and verification checks
   - [OS Comparison](docs/UI_COMPARISON.md) — Side-by-side macOS vs. Ubuntu screenshots and metrics

## Security and Privacy

- All personal serial numbers, disk IDs, and debug logs are excluded or redacted from this repository and its screenshots.
- Always generate your own SMBIOS serials before signing into Apple services.
- Report any security or privacy concerns to `contact@dulith.me` (see [SECURITY.md](SECURITY.md)).

## License

This project is licensed under the [MIT License](LICENSE). All third-party drivers and OpenCore components remain under their respective open-source licenses and are credited in [docs/ACPI_AND_KEXTS.md](docs/ACPI_AND_KEXTS.md).
