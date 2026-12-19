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
  <a href="#screenshots">Screenshots</a> &bull;
  <a href="#what-works">What Works</a> &bull;
  <a href="#how-it-boots">How It Boots</a> &bull;
  <a href="#folder-guide">Folder Guide</a> &bull;
  <a href="#quick-start">Quick Start</a> &bull;
  <a href="#security-and-privacy">Security</a> &bull;
  <a href="#license">License</a>
</p>

<p align="center">
  <img src="assets/macos/macos-desktop.jpg" width="880" alt="macOS Ventura 13.7.8 Desktop on HP Pavilion x360 14-dh1xxx" />
</p>

## Overview

This repository provides a complete, ready-to-use **OpenCore** setup for running **macOS Ventura (13.7.8)** alongside **Ubuntu** on the **HP Pavilion x360 Convertible 14-dh1xxx**.

If you are new to Hackintosh, you do not need to build drivers or write hardware patches from scratch. Everything required for daily use — including **Wi-Fi, Bluetooth audio, speakers, trackpad gestures, screen brightness keys, battery percentage, and the built-in webcam** — is already configured and tested. When you turn on the laptop, a graphical boot menu lets you pick between Ubuntu and macOS in seconds.

All deep technical details (ACPI patches, driver versions, and troubleshooting notes) are kept in the [docs](docs/) folder so beginners can follow along without getting lost in jargon.

## Screenshots

<details open>
<summary><strong>macOS Ventura 13.7.8 — System &amp; Activity Monitor</strong> (click to toggle)</summary>
<br />

<table>
  <tr>
    <td align="center" width="50%">
      <strong>System Settings &mdash; About</strong><br />
      <img src="assets/macos/macos-about.png" alt="macOS About" />
    </td>
    <td align="center" width="50%">
      <strong>Activity Monitor &mdash; CPU</strong><br />
      <img src="assets/macos/macos-activity-cpu.png" alt="macOS Activity Monitor CPU" />
    </td>
  </tr>
  <tr>
    <td align="center" width="50%">
      <strong>Activity Monitor &mdash; Memory</strong><br />
      <img src="assets/macos/macos-activity-memory.png" alt="macOS Activity Monitor Memory" />
    </td>
    <td align="center" width="50%">
      <strong>Activity Monitor &mdash; Network</strong><br />
      <img src="assets/macos/macos-activity-network.png" alt="macOS Activity Monitor Network" />
    </td>
  </tr>
</table>

</details>

<details>
<summary><strong>Ubuntu 26.04.1 LTS vs. macOS Ventura 13.7.8 — Side-by-Side Comparison</strong> (click to expand)</summary>
<br />

<table>
  <tr>
    <th width="50%">macOS Ventura 13.7.8</th>
    <th width="50%">Ubuntu 26.04.1 LTS</th>
  </tr>
  <tr>
    <td align="center"><img src="assets/macos/macos-about.png" alt="macOS About" /></td>
    <td align="center"><img src="assets/ubuntu/ubuntu-about.png" alt="Ubuntu About" /></td>
  </tr>
  <tr>
    <td align="center"><img src="assets/macos/macos-activity-cpu.png" alt="macOS CPU" /></td>
    <td align="center"><img src="assets/ubuntu/ubuntu-cpu-usage.png" alt="Ubuntu CPU" /></td>
  </tr>
  <tr>
    <td align="center"><img src="assets/macos/macos-activity-memory.png" alt="macOS Memory" /></td>
    <td align="center"><img src="assets/ubuntu/ubuntu-memory.png" alt="Ubuntu Memory" /></td>
  </tr>
</table>

See [docs/UI_COMPARISON.md](docs/UI_COMPARISON.md) for the side-by-side UI comparison and [docs/COMPARISON.md](docs/COMPARISON.md) for full hardware benchmarks.

</details>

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

<details>
<summary><strong>Browse Repository Tree</strong> (click to expand)</summary>

```text
.
├── EFI/                    # Ready-to-use OpenCore bootloader, drivers, and kexts
├── acpi-source/            # Readable source files for the custom laptop hardware fixes
├── docs/
│   ├── INSTALLATION.md             # BIOS settings, creating the installer, and disk setup
│   ├── DUAL_BOOT_OPENCANOPY.md     # Setting up the graphical Ubuntu + macOS switcher
│   ├── ACPI_AND_KEXTS.md           # Full breakdown of every driver and upstream credit
│   ├── POST_INSTALL.md             # Final sleep tweaks and terminal verification checks
│   ├── COMPARISON.md               # Ubuntu vs. macOS hardware and benchmark comparison
│   └── UI_COMPARISON.md            # Side-by-side macOS vs. Ubuntu UI comparison
├── assets/                 # Logos and redacted comparison screenshots
├── CODE_OF_CONDUCT.md
├── CONTRIBUTING.md
├── LICENSE
└── SECURITY.md
```

</details>

## Quick Start

1. Clone this repository:
   ```bash
   git clone https://github.com/dulithdivisekara/hp-pavilion-x360-14-dh1xxx-opencore-efi.git
   cd hp-pavilion-x360-14-dh1xxx-opencore-efi
   ```
2. Generate your own unique Mac serial numbers for `MacBookPro16,3` using [GenSMBIOS](https://github.com/corpnewt/GenSMBIOS) and add them under `PlatformInfo -> Generic` in `EFI/OC/config.plist`.
3. Follow the guides in order:
   - [docs/INSTALLATION.md](docs/INSTALLATION.md) — BIOS settings, recovery download, and disk setup
   - [docs/DUAL_BOOT_OPENCANOPY.md](docs/DUAL_BOOT_OPENCANOPY.md) — Graphical dual-boot menu and automatic boot setup
   - [docs/POST_INSTALL.md](docs/POST_INSTALL.md) — Sleep fixes and terminal verification checks

<details>
<summary><strong>Pre-Boot Checklist</strong> (click to verify before booting)</summary>

- [ ] Secure Boot disabled in HP BIOS
- [ ] `PlatformInfo -> Generic` populated with unique `GenSMBIOS` values (`MacBookPro16,3`)
- [ ] Target macOS partition formatted as APFS on NVMe (or external USB enclosure)
- [ ] `EFI/OC/config.plist` validated with `ocvalidate`

</details>

## Security and Privacy

- All personal serial numbers, disk IDs, and debug logs are excluded or redacted from this repository and its screenshots.
- Report any security or privacy concerns to `contact@dulith.me` (see [SECURITY.md](SECURITY.md)).

## License

This project is licensed under the [MIT License](LICENSE). All third-party drivers and OpenCore components remain under their respective open-source licenses and are credited in [docs/ACPI_AND_KEXTS.md](docs/ACPI_AND_KEXTS.md).
