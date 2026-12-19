<p align="center">
  <img src="assets/hp-logo.png" width="90" alt="HP Logo" />
  &nbsp;&nbsp;&nbsp;&nbsp;
  <img src="assets/opencore-logo.png" width="90" alt="OpenCore Logo" />
  &nbsp;&nbsp;&nbsp;&nbsp;
  <img src="assets/macos-ventura-logo.png" width="90" alt="macOS Ventura Logo" />
</p>

<h1 align="center">HP Pavilion x360 14-dh1xxx OpenCore EFI</h1>

<p align="center">
  OpenCore 1.0.8 EFI, custom ACPI SSDTs, USB map, and dual-boot guide for HP Pavilion x360 14-dh1xxx (Comet Lake i5-10210U) running macOS Ventura 13.7.8 and Ubuntu.
</p>

<p align="center">
  <a href="https://github.com/acidanthera/OpenCorePkg"><img src="https://img.shields.io/badge/OpenCore-1.0.8-blue?style=flat-square" alt="OpenCore"></a>
  <a href="https://www.apple.com/macos/"><img src="https://img.shields.io/badge/macOS-Ventura%2013.7.8-black?style=flat-square" alt="macOS Ventura"></a>
  <a href="https://dortania.github.io/OpenCore-Install-Guide/"><img src="https://img.shields.io/badge/Platform-Comet%20Lake-orange?style=flat-square" alt="Comet Lake"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-MIT-green?style=flat-square" alt="License"></a>
</p>

<p align="center">
  <a href="#overview">Overview</a> &bull;
  <a href="#hardware-compatibility">Hardware</a> &bull;
  <a href="#architecture">Architecture</a> &bull;
  <a href="#project-structure">Structure</a> &bull;
  <a href="#installation">Installation</a> &bull;
  <a href="#security-and-privacy">Security</a> &bull;
  <a href="#license">License</a>
</p>

## Overview

This repository archives a complete, tested OpenCore `1.0.8` EFI configuration for the **HP Pavilion x360 Convertible 14-dh1xxx** (`i5-10210U`) dual-booting **macOS Ventura 13.7.8 (`22H730`)** and **Ubuntu** via **OpenCanopy** and **OpenLinuxBoot**.

It includes custom-compiled ACPI patches (`SSDT-EC`, `SSDT-USBX`, `SSDT-BKeyQ1CQ1D`, `SSDT-dGPU-Off`), a custom 9-port `USBMap.kext` enabling the internal webcam and Bluetooth, Realtek RTL8821CE Wi-Fi (`AirportRTW.kext`) and Bluetooth (`RealtekBluetoothFirmware.kext`), and step-by-step documentation.

## Hardware Compatibility

| Subsystem | Hardware | Status | Solution |
| :--- | :--- | :--- | :--- |
| **CPU** | Intel Core i5-10210U (Comet Lake-U) | Supported | `MacBookPro16,3` + `SSDT-PLUG.aml` |
| **iGPU** | Intel UHD Graphics (`8086:9b41`) | Supported | `WhateverGreen.kext` + `00009B3E` + HDMI patches |
| **dGPU** | NVIDIA GeForce MX130 (`10de:174d`) | Disabled | `SSDT-dGPU-Off.aml` + `-wegnoegpu` |
| **Wi-Fi** | Realtek RTL8821CE (`10ec:c821`) | Supported | `AirportRTW.kext` (`2.3.3`) + `AMFIPass.kext` |
| **Bluetooth** | Realtek Bluetooth 4.2 (`0bda:b00a`) | Supported | `RealtekBluetoothFirmware.kext` + `BlueToolFixup.kext` |
| **Audio** | Realtek ALC295 (`0x10ec0295`) | Supported | `AppleALC.kext` (`alcid=24`) |
| **Trackpad / Touch** | Synaptics `SYNA328B` / Elan `ELAN2514` | Supported | `VoodooI2C` + `VoodooI2CHID` (`-vi2c-force-polling`) |
| **Keyboard / Brightness** | PS/2 (`HPQ8001`) + EC `_Q1C`/`_Q1D` | Supported | `VoodooPS2Controller` + `BrightnessKeys` + `SSDT-BKeyQ1CQ1D` |
| **USB & Webcam** | Intel xHCI (`8086:02ed`) + HP HD Camera | Supported | Custom 9-port `USBMap.kext` (`HS04` webcam, `HS10` BT) |
| **SATA Controller** | Intel RAID Mode (`8086:282a`) | Unsupported | Locked by HP BIOS; use NVMe or external USB enclosure |
| **SD Reader / ISH Sensors** | Intel `8086:02f5` / `8086:02fc` | Unsupported | No macOS driver |

## Architecture

```mermaid
graph TD
    A[HP UEFI Firmware] --> B[GRUB Chainload]
    B --> C[OpenCore 1.0.8 OpenCanopy]
    C -->|Default| D[Ubuntu via OpenLinuxBoot]
    C -->|Selected| E[macOS Ventura 13.7.8 APFS]
```

## Project Structure

```text
.
├── EFI/
│   ├── BOOT/BOOTx64.efi
│   └── OC/
│       ├── ACPI/                   # 9 compiled SSDT tables
│       ├── Drivers/                # OpenCanopy, OpenLinuxBoot, ext4_x64, HfsPlus, OpenRuntime
│       ├── Kexts/                  # All kexts including USBMap, AirportRTW, RealtekBT
│       ├── Resources/              # OpenCanopy GoldenGate theme
│       ├── OpenCore.efi
│       └── config.plist            # Sanitized SMBIOS; validated with ocvalidate 1.0.8
├── acpi-source/                    # ASL source files for custom SSDTs
├── docs/
│   ├── INSTALLATION.md             # BIOS setup, recovery download, and NVMe/USB install
│   ├── DUAL_BOOT_OPENCANOPY.md     # OpenCanopy, OpenLinuxBoot, ScanPolicy, and GRUB chainload
│   ├── ACPI_AND_KEXTS.md           # SSDT breakdown and upstream kext credits
│   ├── POST_INSTALL.md             # GenSMBIOS, pmset sleep fix, and boot-arg reference
│   └── COMPARISON.md               # Ubuntu vs. macOS hardware and screenshot comparison
├── assets/
│   ├── ubuntu/                     # Ubuntu comparison screenshots
│   └── macos/                      # macOS comparison screenshots
├── CODE_OF_CONDUCT.md
├── CONTRIBUTING.md
├── LICENSE
└── SECURITY.md
```

## Installation

1. Clone this repository:
   ```bash
   git clone https://github.com/dulithdivisekara/hp-pavilion-x360-14-dh1xxx-opencore-efi.git
   cd hp-pavilion-x360-14-dh1xxx-opencore-efi
   ```
2. Generate your own `MacBookPro16,3` SMBIOS using `GenSMBIOS` and fill in `PlatformInfo -> Generic` inside `EFI/OC/config.plist`.
3. Follow [docs/INSTALLATION.md](docs/INSTALLATION.md), [docs/DUAL_BOOT_OPENCANOPY.md](docs/DUAL_BOOT_OPENCANOPY.md), and [docs/POST_INSTALL.md](docs/POST_INSTALL.md).

## Security and Privacy

- All personal SMBIOS serials (`SystemSerialNumber`, `MLB`, `SystemUUID`, `ROM`), disk UUIDs, and debug logs are excluded from this repository.
- See [SECURITY.md](SECURITY.md) for reporting vulnerabilities (`contact@dulith.me`).

## License

This project is licensed under the [MIT License](LICENSE). All third-party kexts and OpenCore binaries remain under their respective upstream licenses and are credited in [docs/ACPI_AND_KEXTS.md](docs/ACPI_AND_KEXTS.md).
