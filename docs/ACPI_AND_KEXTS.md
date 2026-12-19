# ACPI SSDTs, Kexts, and Credits

## Custom & Generated ACPI SSDTs (`EFI/OC/ACPI/`)

| File | Purpose | Notes |
|---|---|---|
| `SSDT-EC.aml` | Adds dummy `EC` (`ACID0001`) | Laptop-only stub; keeps real `EC0` active |
| `SSDT-PLUG.aml` | Enables native `XCPM` power management | Generated via `SSDTTime` |
| `SSDT-PNLF.aml` | Enables backlight control (`_UID 19`) | Paired with `PNLF to XNLF` rename |
| `SSDT-RTCAWAC.aml` | Disables `\_SB.AWAC` and enables RTC | Generated via `SSDTTime` |
| `SSDT-XOSI.aml` | Emulates Windows `_OSI` for I2C/devices | Paired with `_OSI to XOSI` rename |
| `SSDT-USBX.aml` | Injects Skylake+ USB power properties | Compiled from `acpi-source/SSDT-USBX.dsl` |
| `SSDT-BKeyQ1CQ1D.aml` | Maps HP EC `_Q1C`/`_Q1D` to `GFX0.DD02` | Fixes brightness keys with `BrightnessKeys.kext` |
| `SSDT-dGPU-Off.aml` | Calls `\_SB.PCI0.HGOF ()` on Darwin | Powers off NVIDIA MX130 (`10de:174d`) |
| `SSDT-SBUS-MCHC.aml` | Adds SMBus/MCHC compatibility device | Enables `AppleSMBusController` |

## Kexts & Upstream Credits (`EFI/OC/Kexts/`)

| Kext | Version | Upstream Project |
|---|---|---|
| `Lilu.kext` | 1.7.2 | Acidanthera (`acidanthera/Lilu`) |
| `VirtualSMC.kext` + `SMCBatteryManager` + `SMCProcessor` | 1.3.8 | Acidanthera (`acidanthera/VirtualSMC`) |
| `WhateverGreen.kext` | 1.7.1 | Acidanthera (`acidanthera/WhateverGreen`) |
| `AppleALC.kext` | 1.9.8 | Acidanthera (`acidanthera/AppleALC`) |
| `BrightnessKeys.kext` | 1.0.3 | Acidanthera (`acidanthera/BrightnessKeys`) |
| `NVMeFix.kext` | 1.1.3 | Acidanthera (`acidanthera/NVMeFix`) |
| `VoodooPS2Controller.kext` | 2.3.7 | Acidanthera (`acidanthera/VoodooPS2`) |
| `VoodooI2C.kext` + `VoodooI2CHID.kext` | 2.9.1 | VoodooI2C (`VoodooI2C/VoodooI2C`) |
| `ECEnabler.kext` | 1.0.6 | 1Revenger1 (`1Revenger1/ECEnabler`) |
| `AMFIPass.kext` | 1.4.1 | Acidanthera / Dortania |
| `AirportRTW.kext` | 2.3.3 | senmiko (`AirportRTW`, RTL8821CE Wi-Fi) |
| `RealtekBluetoothFirmware.kext` + `RealtekBTPatcher.kext` | 1.0.0 | Nguyen12345tt (`RealtekBluetoothFirmware`) |
| `BlueToolFixup.kext` | 2.7.2 | Acidanthera (`acidanthera/BrcmPatchRAM`) |
| `HoRNDIS.kext` | 9.2 | Joshua Wise (`jwise/HoRNDIS`, Android RNDIS) |
| `USBMap.kext` | 1.0 | Custom 9-port map for HP Pavilion x360 14-dh1xxx |
