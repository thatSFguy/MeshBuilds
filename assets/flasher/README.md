# Web flasher assets

Used by [`/flasher/`](../../flasher/index.html).

| File | Source | License |
|---|---|---|
| `dfu.js` | [meshcore-dev/flasher.meshcore.io](https://github.com/meshcore-dev/flasher.meshcore.io) `lib/dfu.js` — adafruit-nrfutil serial DFU in JS | MIT, see `LICENSE-meshcore-flasher` |
| `zip.min.js` | same repo, `lib/zip.min.js` — [zip.js](https://github.com/gildas-lormeau/zip.js) | BSD-3-Clause |
| `serial-polyfill.js` | same repo, `lib/polyfill/serial.js` — [Google web-serial-polyfill](https://github.com/google/web-serial-polyfill) | Apache-2.0 (header in file) |
| `firmware/FLASH_ERASE_nrf52_softdevice_v6.zip` | [flasher.meshcore.io](https://flasher.meshcore.io) erase firmware: formats the internal LittleFS storage | as distributed by MeshCore |

These are copied here because browsers block downloading them from another site (no CORS headers).
