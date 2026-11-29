# ProMicro nRF52840 + EByte E22-900M30S

A ProMicro-style nRF52840 board paired with a 1 W EByte E22-900M30S (SX1262) module.

> [!WARNING]
> **Do not set TX power above 22 dBm in firmware.**
> The E22-900M30S has a power amplifier *after* the SX1262. Firmware sets the SX1262's output only — it doesn't know about the PA. 22 dBm from the radio becomes ~30 dBm (1 W) at the antenna. Setting the firmware higher overdrives the PA, which distorts the signal and can damage the module.
>
> - Meshtastic: set **TX Power** to 22 (or lower).
> - MeshCore: set **tx power** to 22 (or lower).
> - RNode: set **txpower** to 22 (or lower).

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
| RNode | ProMicro / Faketec |

Flash links: see the [main README](../../README.md#firmware--software).

## Enclosure

None documented yet — add one under [`enclosures/`](../../enclosures/) and link it here.

## Notes

- Update to the OTA-compatible bootloader before flashing — see [ProMicro bootloader](../guides/promicro-bootloader.md).
- Never transmit without an antenna attached, especially with a 1 W module.
- Check your region's legal power limit — ~30 dBm at the antenna plus antenna gain may exceed it. Lower the firmware setting if needed.
