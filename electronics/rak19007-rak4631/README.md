# RAK WisBlock: RAK19007 + RAK4631

RAK's modular WisBlock system: the **RAK19007** base board with a **RAK4631** core (nRF52840 + SX1262). It has onboard Li-ion charging with a solar input, so no extra charge controller is needed.

## Parts

| Qty | Part | Notes |
|---|---|---|
| 1 | RAK19007 WisBlock base board | 60 × 30 × 1.0 mm, M2.5 mounting |
| 1 | RAK4631 core module | nRF52840 + SX1262 LoRa |
| 1 | LoRa antenna + IPEX → SMA pigtail | Match your region's band, SMA vs RP-SMA |
| 1 | BLE antenna | Usually included with the RAK4631 |
| 1+ | 3.7 V Li-ion cell(s) | e.g. 2× 18650 in parallel |
| 1 | 5 V solar panel (optional) | To the SOLAR connector, e.g. 60 × 110 mm 5 V / 200 mA |

## Firmware

Stock firmware, no custom build required.

| Project | Target |
|---|---|
| Meshtastic | RAK4631 |
| MeshCore | RAK4631 (companion / repeater / room server) |
| RNode | RAK4631 |

Flash links: see the [main README](../../README.md#firmware--software).

## Power notes

- **Battery connector:** JST PH 2.0. **Check polarity** against the board silkscreen before plugging in — third-party leads are often reversed and will kill the board.
- **Solar connector:** 5 V panel input. A 5 V / 200 mA (1 W) panel connects directly — no extra charge controller needed.
- **Parallel cells:** only connect cells that are at the same voltage.
- The RAK4631 radio tops out at 22 dBm with no external PA, so stock TX power settings are fine.

## Mechanical

Official STEP models, drawings and the key measurements are in **[mechanical.md](mechanical.md)**:
- M2.5 mounting holes at (4,4), (4,26), (56,4), (58,28)
- PCB 1.0 mm thick
- USB-C on the short edge

## Enclosure

- [RAK WisBlock 2×18650 solar case](../../enclosures/rak19007-2x18650-solar/) — OpenSCAD, 3 printed parts, solar front, recessed rocker switch, swappable back
