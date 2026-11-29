# RAK WisBlock 2×18650 Solar Case

A compact, solar-topped case for a **RAK19007 base board + RAK4631 core** with **two 18650 cells**. The antenna's non-radiating base sits in a **side channel**, and a back plate mounts it to **backpack shoulder straps or MOLLE**.

![Assembly](images/assembly.png)

| | |
|---|---|
| Outer size | **65.6 × 120.8 mm** footprint, **~32 mm** thick incl. panel and mount plate |
| Electronics | RAK19007 + RAK4631 — see [electronics/rak19007-rak4631](../../electronics/rak19007-rak4631/) |
| Power | 2× 18650 in parallel on AAA battery terminals, 60 × 110 mm 5 V / 200 mA solar panel on the lid |
| Antenna | 165 mm SMA whip. The 51 mm base sits in a side channel, so ~112 mm of radiating element clears the top of the case. |
| Mounting | Strap channels on the back: across (shoulder strap) and lengthwise (MOLLE) |
| Source | [`source/enclosure.scad`](source/enclosure.scad) — fully parametric OpenSCAD |

## Layout

![Tray](images/tray.png)

Worn vertically, the antenna end is up.

- **Cells — left side.** Two 18650s sit side by side in cradle ribs. The AAA terminal slots copy the *18650 battery holder v002* design:
  - 68 mm between the contact faces
  - 1.2 × 11 mm plate slots
  - 1 mm lips with a 6 mm contact window
  - a tab notch under each slot
- **Antenna channel — right side, top.** An open-sided channel, 16 × 53 mm, holds the antenna base. The SMA bulkhead goes through the channel's end wall, with its nut and pigtail inside the case beside the cells. The lid and back plate cover the channel, and the side stays open so you can grip the base to screw it on.
- **Board — bottom end.** The RAK19007 lies across the case and is held with **4× M2 screws** into standoffs on the RAK19007 hole pattern. USB-C exits the side wall.
- **Lid.** Flat top for the solar panel (VHB tape) with a **25 × 25 mm opening** under the panel centre for its leads. An inner tongue follows the L-shaped interior.
- **Mount plate.** The channels face the case, so the strap runs between the plate and the case. **5× M3 screws** from the back go through the plate and tray into heat-set inserts in the lid.

## Parts to print

![Print layout](images/print-layout.png)

| File | Material | Orientation | Notes |
|---|---|---|---|
| `stl/tray.stl` | PETG / ASA | as exported | no supports |
| `stl/lid.stl` | PETG / ASA | top face down | no supports |
| `stl/plate.stl` | PETG / ASA | as exported | no supports |
| `stl/bezel.stl` | PETG / ASA | lip down | optional — captures the panel edges |
| `stl/gasket.stl` | TPU | flat | optional — between tray and lid |
| `stl/usb_plug.stl` | TPU | flat | optional — USB-C dust plug |

**Don't use PLA.** A dark case on a backpack in the sun will soften and warp it.

Suggested: 0.2 mm layers, 4 walls, 25 % infill.

## Hardware

| Qty | Part | Notes |
|---|---|---|
| 5 | M3 × 20 screw (button / socket head) | M3 × 16 if you skip the mount plate |
| 5 | M3 heat-set insert | 4.0 mm hole, ≤ 5 mm long; pressed into the lid bosses |
| 4 | M2 × 5–6 self-tapping screw | Board to standoffs (1.7 mm pilot). For M2 inserts set `standoff_hole = 3.2`. |
| 2 | AAA flat (+) terminal | |
| 2 | AAA spring (−) terminal | |
| 1 | IPEX/u.FL → SMA bulkhead pigtail | Match the antenna: **SMA vs RP-SMA** |
| 1 | JST PH 2.0 2-pin lead | Battery → RAK19007 BAT |
| 1 | JST ZH 1.5 2-pin lead | Solar → RAK19007 SOLAR (check your board) |
| — | VHB tape, silicone sealant | Panel mount |
| 1–2 | 1" (25 mm) strap | Velcro strap, webbing, or a MOLLE strap |

## Assembly

1. **Heat-set inserts** into the 5 lid bosses.
2. **Terminals.** Slide them into the slots from the top. Put the **flat (+)** terminals at one end and the **spring (−)** terminals at the other, so both cells face the same way.
3. **Wire the cells in parallel (1S2P).** Join + to + and − to −, then run one pair to the JST PH lead. There's room for wires in the gap between the cells and the antenna channel, and over the divider.
   - Only fit cells that are **at the same voltage** (within ~0.1 V).
   - **Check the JST polarity** against the RAK19007 silkscreen. Third-party leads are often reversed.
4. **SMA bulkhead** through the channel's end wall from inside. Fit the nut, then connect the IPEX end to the RAK4631 LoRa connector. Never power up without an antenna.
5. **Board** onto the standoffs with 4× M2 screws, USB-C toward the side cutout. If it lands on the wrong wall, set `board_flip = true` or `usb_wall = "left"`.
6. **Solar panel.** Run its leads through the 25 × 25 opening to the SOLAR connector, then stick the panel down with VHB tape all the way round so it seals the opening.
7. **Close up.** Add the gasket (optional) and fit the lid. Put the mount plate on the back (channels facing the case) and drive the 5× M3 screws from the back into the lid inserts.
8. **Antenna.** Screw it onto the bulkhead through the open side of the channel.

## Mounting

The plate's channels fit a 1" (25 mm) strap up to ~3.5 mm thick.

- **Shoulder strap** — run one or two velcro straps through the **cross channels** and around the shoulder strap.
- **MOLLE / PALS** — weave a 1" MOLLE strap through the webbing rows on the pack and the **lengthwise channel**. Add a second strap through a cross channel if it wobbles.

## Customising

Open `source/enclosure.scad` in OpenSCAD; the parameters at the top are grouped.

**Check these before printing:**

| Parameter | Default | Why |
|---|---|---|
| `bay_len` | 68 | From your holder design. Increase it for long protected cells. |
| `board_holes` | RAK19007 pattern | Taken from two published RAK19007 models; check against your board |
| `usb_wall`, `usb_offset`, `board_flip` | `"right"`, 0, false | Where the USB-C connector lands |
| `ant_base_d`, `ant_base_len` | 14, 51 | Your antenna |
| `panel_w`, `panel_l`, `panel_hole` | 60, 110, 25 | Your solar panel and its lead opening |
| `sma_hole_d`, `sma_flat` | 6.6, 0 | Set `sma_flat` (e.g. 5.8) if your bulkhead has a D-flat |

Export STLs:

```bash
cd enclosures/rak19007-2x18650-solar
for p in tray lid plate bezel gasket usb_plug; do openscad -o stl/$p.stl -D "part=\"$p\"" source/enclosure.scad; done
```

## Status

🟡 **Untested print.** Print the tray first and test-fit the cells, terminals, board holes and the SMA bulkhead before printing the rest.
