# ProMicro nRF52840 + Seeed Wio-SX1262

A ProMicro-style nRF52840 board paired with the compact Seeed Wio-SX1262 module.

![Wiring diagram](images/wiring.png)

![Mounted ProMicro and Wio-SX1262](images/mounted.jpg)

## Parts

| Qty | Part | Notes |
|---|---|---|
| 1 | ProMicro nRF52840 (nice!nano clone) | |
| 1 | Seeed Wio-SX1262 | 868/915 MHz |
| 1 | Antenna + u.FL/IPEX pigtail | Match your region's band |
| 2 | 1 MΩ resistor | Optional — [battery sensing](../guides/battery-voltage-sensing.md) |

## Firmware

Stock firmware, no custom build required.

| Project | Target |
|---|---|
| Meshtastic | DIY ProMicro |
| MeshCore | Faketec |
| RNode | ProMicro / Faketec |

Flash links: see the [main README](../../README.md#firmware--software).

## Enclosure

None documented yet — add one under [`enclosures/`](../../enclosures/) and link it here.

## Notes

- Update to the OTA-compatible bootloader before flashing — see [ProMicro bootloader](../guides/promicro-bootloader.md).
