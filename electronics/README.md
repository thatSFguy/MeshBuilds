# Electronics

Each folder is one board + radio combination. Every build README follows [the template](../templates/electronics-build.md): parts list, wiring, firmware targets, and notes.

| Build | Radio | Power | Notes |
|---|---|---|---|
| [promicro-e22-900m30s](promicro-e22-900m30s/) | EByte E22-900M30S | 1 W | High power, good for repeaters. **Firmware TX power ≤ 22 dBm** |
| [promicro-wio-sx1262](promicro-wio-sx1262/) | Seeed Wio-SX1262 | ~22 dBm | Compact, low power |
| [rak19007-rak4631](rak19007-rak4631/) | RAK4631 (SX1262) | 22 dBm | Modular, onboard solar charging |

## Guides

- [ProMicro bootloader](guides/promicro-bootloader.md)
- [Battery voltage sensing](guides/battery-voltage-sensing.md)
