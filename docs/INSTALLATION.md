# macOS Ventura Installation Guide

## Prerequisites

- HP Pavilion x360 Convertible 14-dh1xxx (`i5-10210U`, Intel UHD `8086:9b41`)
- Secure Boot set to `Disabled` in HP BIOS (`F10`) (complete the 4-digit confirmation prompt on reboot)
- Valid `MacBookPro16,3` SMBIOS generated via `GenSMBIOS` or `macserial`

## Target Disk Notes (Intel SATA RAID `8086:282a`)

HP consumer BIOS hides the SATA Controller Mode toggle and locks the internal SATA controller (`8086:282a`) in RAID mode. As a result, macOS Disk Utility cannot detect an internal 2.5-inch SATA drive on this controller. Two supported options exist:

1. **NVMe Partitioning (Used Here):** Shrink your primary NVMe SSD from a live Linux USB (such as GParted Live) to create a `150 GB` APFS partition for macOS while keeping Ubuntu intact.
2. **External USB-to-SATA Enclosure:** Place a 2.5-inch SATA SSD/HDD in a USB 3.0 enclosure so macOS sees it over USB.

## Recovery Boot & Installation

1. Download macOS Ventura (`13`) recovery using `macrecovery.py` from `OpenCorePkg`:
   ```bash
   python3 macrecovery.py -b Mac-B4831CEBD52A0C4C -m 00000000000000000 download
   ```
2. Copy `EFI/` and `com.apple.recovery.boot/` onto a FAT32 EFI System Partition (`1.5 GB`).
3. Boot OpenCore, press `Spacebar` if auxiliary entries are hidden, and select `OPENCORE (dmg)`.
4. In Disk Utility (`View -> Show All Devices`), erase only the target macOS partition as `APFS` (`Macintosh HD`).
5. Install macOS Ventura. On each automatic reboot, select `macOS Installer` (then `Macintosh HD`) in OpenCore.
