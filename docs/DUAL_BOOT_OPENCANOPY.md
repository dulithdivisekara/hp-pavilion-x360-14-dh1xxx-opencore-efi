# Dual-Boot Switcher (OpenCanopy, OpenLinuxBoot, and GRUB)

## OpenCore Dual-Boot Architecture

OpenCore uses `OpenCanopy.efi` (with the `Acidanthera\GoldenGate` theme) alongside `OpenLinuxBoot.efi` and `ext4_x64.efi` to present a graphical boot picker for both macOS and Ubuntu.

- `Misc -> Security -> ScanPolicy = 3682563` (`0x00383103`): Enables scanning APFS and Linux `ext4` volumes while excluding raw EFI System Partitions so duplicate `NO NAME` and `OPENCORE` icons stay hidden.
- `Misc -> Boot -> HideAuxiliary = True`: Keeps Recovery and Reset NVRAM hidden behind `Spacebar`.
- `Misc -> Security -> AllowSetDefault = True`: Highlight your preferred OS and press `Ctrl + Enter` once to save it as the default.

## Automatic Boot Into OpenCore on HP BIOS

HP Pavilion BIOS often forces the primary NVMe Ubuntu entry ahead of secondary EFI entries in UEFI `BootOrder`. To launch OpenCore automatically at every power-on without holding `Esc` or `F9`:

1. Add a custom chainload entry in `/etc/grub.d/40_custom` (replace `<OPENCORE_EFI_UUID>` with your FAT32 EFI partition UUID from `lsblk -f`):
   ```sh
   #!/bin/sh
   exec tail -n +3 $0
   menuentry "OpenCore Switcher (macOS Ventura / Ubuntu)" {
       insmod part_gpt
       insmod fat
       search --no-floppy --fs-uuid --set=root <OPENCORE_EFI_UUID>
       chainloader /EFI/OC/OpenCore.efi
   }
   ```
2. Update `/etc/default/grub`:
   ```sh
   GRUB_DEFAULT="OpenCore Switcher (macOS Ventura / Ubuntu)"
   GRUB_TIMEOUT_STYLE=menu
   GRUB_TIMEOUT=2
   ```
3. Run `sudo chmod +x /etc/grub.d/40_custom && sudo update-grub`.
