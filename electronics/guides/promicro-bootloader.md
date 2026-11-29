# Flashing a new ProMicro nRF52840

New ProMicro boards often ship with an old bootloader. Update it before flashing Meshtastic or MeshCore.

1. Get the bootloader files from: **TODO — add link**
2. Put the ProMicro in bootloader mode by shorting **GND** and **RST** twice in quick succession.
3. A new USB drive appears on your computer.
4. Copy the **HEX** file(s) **first**.
5. Then copy the **UF2** file.

> ⚠️ It has to be done in that order.
