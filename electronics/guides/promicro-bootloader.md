# Flashing / updating the ProMicro nRF52840 bootloader

New ProMicro boards often ship with an old bootloader. Update it before flashing Meshtastic, MeshCore, or RNode firmware.

The preferred bootloader is **oltaco's OTAFIX** build of the Adafruit nRF52 bootloader. It fixes OTA (over-the-air / BLE DFU) updates, so later firmware updates can be done wirelessly.

- Source & releases: [oltaco/Adafruit_nRF52_Bootloader_OTAFIX](https://github.com/oltaco/Adafruit_nRF52_Bootloader_OTAFIX/releases)

## Option 1 — MeshCore web flasher (easiest, if your board is listed)

1. Open the [MeshCore flasher](https://flasher.meshcore.io).
2. Pick your board and choose the bootloader update option if it's offered.
3. Follow the on-screen steps.

## Option 2 — Manual UF2 update

1. Download the bootloader update `.uf2` for your board (ProMicro / nice!nano) from the [OTAFIX releases](https://github.com/oltaco/Adafruit_nRF52_Bootloader_OTAFIX/releases).
2. Put the ProMicro in bootloader mode by shorting **GND** and **RST** twice in quick succession.
3. A new USB drive appears on your computer.
4. Copy the `.uf2` file onto the drive. The board reboots when it's done.
5. Double-tap reset again and check `INFO_UF2.TXT` on the drive to confirm the new bootloader version.

## Full erase and flash

To start clean or flash firmware from the browser, use the [nRF52 web flasher](https://thatsfguy.github.io/MeshBuilds/flasher/) (Chrome or Edge):

1. **Enter DFU mode** — or double-tap reset.
2. **Erase flash** — optional. Wipes all settings and the node's identity. Only for a fresh start, not for updates.
3. **Enter DFU mode** again, then **Flash** the firmware's OTA `.zip`.

Then flash your mesh firmware of choice — see the [firmware links](../../README.md#firmware--software).
