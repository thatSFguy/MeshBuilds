# Mesh Builds

A collection of hardware builds for LoRa mesh networks — **Meshtastic**, **MeshCore**, and **RNode / Reticulum**.

🌐 **Website:** [thatsfguy.github.io/MeshBuilds](https://thatsfguy.github.io/MeshBuilds/)

⚡ **[nRF52 web flasher](https://thatsfguy.github.io/MeshBuilds/flasher/)** — enter DFU mode, fully erase and flash ProMicro / RAK4631 boards from Chrome or Edge.

This repo holds two things:

| Section | What's in it |
|---|---|
| [**Electronics**](electronics/) | Board + radio combinations, wiring diagrams, parts lists, and build notes |
| [**Enclosures**](enclosures/) | Cases and mounts — STL/STEP/source files, print settings, and which electronics build they fit |

Firmware is **not** stored here. Each build links to the upstream firmware it runs — see [Firmware & Software](#firmware--software) below.

## Builds at a glance

| Build | MCU | Radio | Meshtastic | MeshCore | RNode | Enclosure |
|---|---|---|---|---|---|---|
| [ProMicro + E22-900M30S](electronics/promicro-e22-900m30s/) ⚠️ | nRF52840 ProMicro | EByte E22-900M30S (SX1262, 1 W) | ✅ DIY ProMicro | ✅ Faketec | ✅ ProMicro / Faketec | — |
| [ProMicro + Wio-SX1262](electronics/promicro-wio-sx1262/) | nRF52840 ProMicro | Seeed Wio-SX1262 | ✅ DIY ProMicro | ✅ Faketec | ✅ ProMicro / Faketec | — |
| [RAK19007 + RAK4631](electronics/rak19007-rak4631/) | nRF52840 (RAK4631) | SX1262 (RAK4631) | ✅ RAK4631 | ✅ RAK4631 | ✅ RAK4631 | [2×18650 solar case](enclosures/rak19007-2x18650-solar/) |

✅ works with stock firmware · 🛠 needs a custom build · ❌ not supported · ❔ untested

⚠️ E22 builds: set firmware TX power to **22 dBm max** — the module's PA adds gain after the radio. See the build notes.

## Shared guides

- [nRF52 web flasher](https://thatsfguy.github.io/MeshBuilds/flasher/) — DFU mode, full erase, flash
- [Flashing / updating the ProMicro bootloader (OTAFIX)](electronics/guides/promicro-bootloader.md)
- [Adding battery voltage sensing](electronics/guides/battery-voltage-sensing.md)
- [MeshCore regions — explainer videos](guides/meshcore-regions/)

## Firmware & Software

Builds here aim to use **stock firmware** — no custom compile required.

| Project | Firmware source | Web flasher | Docs |
|---|---|---|---|
| Meshtastic | [meshtastic/firmware](https://github.com/meshtastic/firmware) | [flasher.meshtastic.org](https://flasher.meshtastic.org) | [meshtastic.org/docs](https://meshtastic.org/docs/) |
| MeshCore | [meshcore-dev/MeshCore](https://github.com/meshcore-dev/MeshCore) | [flasher.meshcore.io](https://flasher.meshcore.io) | [MeshCore wiki](https://github.com/meshcore-dev/MeshCore/wiki) |
| RNode / Reticulum | [markqvist/RNode_Firmware](https://github.com/markqvist/RNode_Firmware) | [RNode web flasher](https://liamcottle.github.io/rnode-flasher/) | [reticulum.network](https://reticulum.network/) |

Have your own software repo for a build (custom variant, config, tools)? Link it from that build's README under **Firmware**.

## Contributing a build

1. Copy [`templates/electronics-build.md`](templates/electronics-build.md) or [`templates/enclosure.md`](templates/enclosure.md).
2. Create a folder named `<mcu>-<radio>` (electronics) or `<name>` (enclosures), lowercase with dashes.
3. Put images in an `images/` subfolder and reference them with relative paths.
4. Add a row to the table above.
