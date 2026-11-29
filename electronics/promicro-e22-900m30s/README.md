# ProMicro nRF52840 + EByte E22-900M30S

A ProMicro-style nRF52840 board paired with a 1 W EByte E22-900M30S (SX1262) module.

![Wiring diagram](images/wiring.png)

## Parts

| Qty | Part | Notes |
|---|---|---|
| 1 | ProMicro nRF52840 (nice!nano clone) | |
| 1 | EByte E22-900M30S | 868/915 MHz, SX1262, 30 dBm |
| 1 | Antenna + u.FL/IPEX pigtail | Match your region's band |
| 2 | 1 MΩ resistor | Optional — [battery sensing](../guides/battery-voltage-sensing.md) |

## Firmware

Stock firmware, no custom build required.

| Project | Target |
|---|---|
| Meshtastic | DIY ProMicro |
| MeshCore | Faketec |
| RNode | untested |

Flash links: see the [main README](../../README.md#firmware--software).

## Enclosure

None documented yet — add one under [`enclosures/`](../../enclosures/) and link it here.

## Notes

- Make sure the bootloader is current before flashing — see [ProMicro bootloader](../guides/promicro-bootloader.md).
- Never transmit without an antenna attached, especially with a 1 W module.
