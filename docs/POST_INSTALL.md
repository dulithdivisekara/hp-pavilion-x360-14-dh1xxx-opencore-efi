# Post-Install Configuration & Verification

## 1. Generate Your Own SMBIOS

`EFI/OC/config.plist` ships with placeholder SMBIOS values. Before signing into Apple services, run `GenSMBIOS` or `macserial` for `MacBookPro16,3` and populate:

- `PlatformInfo -> Generic -> SystemSerialNumber`
- `PlatformInfo -> Generic -> MLB`
- `PlatformInfo -> Generic -> SystemUUID`
- `PlatformInfo -> Generic -> ROM`

## 2. Disable Hibernation & Power Nap (Prevents Trackpad Sleep Dropouts)

Run in macOS Terminal:

```bash
sudo pmset -a hibernatemode 0 standby 0 autopoweroff 0 powernap 0 proximitywake 0 tcpkeepalive 0
```

## 3. Boot Arguments Explained

Current `NVRAM -> boot-args`: `-wegnoegpu alcid=24 -vi2c-force-polling`

- `-wegnoegpu`: Disables NVIDIA GeForce MX130 driver loading alongside `SSDT-dGPU-Off.aml`.
- `alcid=24`: Realtek ALC295 audio layout for HP Pavilion 14-dh series.
- `-vi2c-force-polling`: Uses polling mode for `SYNA328B` I2C trackpad so it stays responsive after sleep/wake.

## 4. Verification Commands (macOS Terminal)

```bash
kextstat | grep -E "Lilu|VirtualSMC|WhateverGreen|AppleALC|VoodooI2C|AirportRTW|RealtekBluetooth|USBMap"
system_profiler SPCameraDataType SPBluetoothDataType SPAudioDataType
pmset -g
```
