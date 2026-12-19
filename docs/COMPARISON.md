# Ubuntu vs. macOS Hardware & Screenshot Comparison

This page tracks side-by-side hardware behavior and visual comparisons between **Ubuntu 26.04.1 LTS** and **macOS Ventura 13.7.8** on the **HP Pavilion x360 14-dh1xxx**.

## Hardware Comparison

| Component | Ubuntu 26.04.1 LTS | macOS Ventura 13.7.8 |
| :--- | :--- | :--- |
| **Kernel** | Linux `7.0.0-48-generic` | Darwin `22.6.0` |
| **iGPU (`8086:9b41`)** | Intel UHD (`i915`) | Intel UHD (`1536 MB`, Metal 3) |
| **dGPU (`10de:174d`)** | NVIDIA GeForce MX130 | Disabled (`SSDT-dGPU-Off` + `-wegnoegpu`) |
| **Wi-Fi (`10ec:c821`)** | `rtw88_8821ce` | `AirportRTW.kext` (`2.3.3`) |
| **Bluetooth (`0bda:b00a`)** | `btusb` + `btrtl` | `RealtekBluetoothFirmware` + `BlueToolFixup` |
| **Trackpad (`SYNA328B`)** | `i2c_hid_acpi` | `VoodooI2C` + `VoodooI2CHID` (`-vi2c-force-polling`) |
| **Audio (`ALC295`)** | `snd_hda_intel` | `AppleALC.kext` (`alcid=24`) |

## Ubuntu 26.04.1 LTS Screenshots

### System About
![Ubuntu About](../assets/ubuntu/ubuntu-about.png)

### Disk Partition Layout (Serial & UUID Redacted)
![Ubuntu Disks](../assets/ubuntu/ubuntu-disks.png)

### CPU Usage & Properties (`i5-10210U`)
![Ubuntu CPU Usage](../assets/ubuntu/ubuntu-cpu-usage.png)
![Ubuntu CPU Properties](../assets/ubuntu/ubuntu-cpu-properties.png)

### Memory Usage (`8.0 GiB`)
![Ubuntu Memory Usage](../assets/ubuntu/ubuntu-memory.png)

## macOS Ventura 13.7.8 Screenshots (`assets/macos/`)

Capture in macOS (`Cmd + Shift + 3` or `4`, redacting any personal serials) and place them in `assets/macos/`:
- `assets/macos/about-this-mac.png`
- `assets/macos/wifi-bluetooth.png`
- `assets/macos/activity-monitor.png`
