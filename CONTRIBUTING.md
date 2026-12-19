# Contributing

Contributions, bug reports, and ACPI/kext improvements for the HP Pavilion x360 14-dh1xxx are welcome.

## Guidelines

1. Never commit personal SMBIOS values (`SystemSerialNumber`, `MLB`, `SystemUUID`, `ROM`), disk UUIDs, or private credentials.
2. Validate any `EFI/OC/config.plist` changes with `ocvalidate` matching OpenCore `1.0.8` before opening a pull request.
3. Document tested macOS Ventura/Sonoma build numbers and hardware changes clearly in your pull request description.
4. For questions or maintainer contact, reach out to `contact@dulith.me`.
