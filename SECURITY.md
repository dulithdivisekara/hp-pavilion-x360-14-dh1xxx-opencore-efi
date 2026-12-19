# Security Policy

## Sensitive Data Handling

- `EFI/OC/config.plist` in this repository ships with sanitized `PlatformInfo -> Generic` placeholders (`C02XXXXXXXXX`, zeroed `SystemUUID`, and dummy `ROM`).
- Always generate your own unique `MacBookPro16,3` SMBIOS via `GenSMBIOS` or `macserial` before signing into Apple services.
- Never commit `opencore-*.txt` debug logs or personal `config.plist` files containing real serial numbers or disk UUIDs.

## Reporting a Vulnerability

If you discover a security or privacy issue in this repository, please report it responsibly to `contact@dulith.me`.
