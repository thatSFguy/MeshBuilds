# RAK WisBlock 2×18650 Solar Case

A compact, solar-topped case for a **RAK19007 base board + RAK4631 core** with **two 18650 cells**, an **SMA antenna**, and a back plate for **backpack shoulder straps or MOLLE**.

![Assembly](images/assembly.png)

| | |
|---|---|
| Outer size | **65.6 × 117.6 mm** footprint, **~32 mm** thick incl. panel and mount plate |
| Electronics | RAK19007 + RAK4631 — see [electronics/rak19007-rak4631](../../electronics/rak19007-rak4631/) |
| Power | 2× 18650 in parallel on AAA battery terminals, 60 × 110 mm solar panel on the lid |
| Antenna | SMA bulkhead (14 mm antenna base) on the top end |
| Mounting | Strap channels on the back: across (shoulder strap) and lengthwise (MOLLE) |
| Source | [`source/enclosure.scad`](source/enclosure.scad) — fully parametric OpenSCAD |

## Layout

![Tray](images/tray.png)

- **Antenna end** — 2 cells side by side in cradle ribs, with AAA terminal slots on the end wall and the divider. The SMA bulkhead sits in the empty corner beside the cells.
- **Board end** — the RAK19007 lies across the case on 3 mm pads. Lid pins press the corners down. USB-C exits the side wall.
- **Lid** — flat top for the solar panel (VHB tape) with a small hole for the panel leads. An inner tongue aligns and seals it, and the screw bosses hold M3 heat-set inserts.
- **Mount plate** — the channels face the case, so the strap runs *between* the plate and the case. One set of 4 screws holds plate, tray and lid together.

Worn vertically, the antenna points up.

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
| 4 | M3 × 20 screw (button / socket head) | M3 × 16 if you skip the mount plate |
| 4 | M3 heat-set insert | 4.0 mm hole, ≤ 5 mm long; pressed into the lid bosses |
| 2 | AAA flat (+) terminal | |
| 2 | AAA spring (−) terminal | |
| 1 | IPEX/u.FL → SMA bulkhead pigtail | Match the antenna: **SMA vs RP-SMA** |
| 1 | JST PH 2.0 2-pin lead | Battery → RAK19007 BAT |
| 1 | JST ZH 1.5 2-pin lead | Solar → RAK19007 SOLAR (check your board) |
| — | VHB tape, silicone sealant | Panel mount, sealing the lead hole |
| 1–2 | 1" (25 mm) strap | Velcro strap, webbing, or a MOLLE strap |

## Assembly

1. **Heat-set inserts** into the 4 lid bosses.
2. **Terminals.** Slide them into the slots from the top. Put the **flat (+)** terminals at one end and the **spring (−)** terminals at the other, so the cells sit in the same direction. Bend the solder tabs up.
3. **Wire the cells in parallel (1S2P).** Join + to + and − to −, then run one pair to the JST PH lead. Route the wires beside the cells and over the divider.
   - Only fit cells that are **at the same voltage** (within ~0.1 V). Unequal cells dump current into each other.
   - **Check the JST polarity** against the RAK19007 silkscreen. Battery leads from different sellers are often reversed.
4. **SMA bulkhead** through the end wall. Nut inside, then connect the IPEX end to the RAK4631 LoRa connector. Never power up without an antenna.
5. **Board** onto the pads, USB-C toward the side cutout.
6. **Solar panel.** Feed the leads through the lid hole, stick the panel down with VHB, and seal the hole with silicone. Add the bezel if you're using it.
7. **Close up.** Add the gasket (optional) and fit the lid. Put the mount plate on the back (channels facing the case) and drive the 4 M3 screws from the back into the lid inserts.

## Mounting

The plate's channels fit a 1" (25 mm) strap up to ~3.5 mm thick.

- **Shoulder strap** — run one or two velcro straps through the **cross channels** and around the shoulder strap.
- **MOLLE / PALS** — weave a 1" MOLLE strap through the webbing rows on the pack and the **lengthwise channel**. It's a single-column attachment, so add a second strap through a cross channel if it wobbles.

Turn either channel set off with `cross_channels` / `molle_channel` in the source.

## Customising

Open `source/enclosure.scad` in OpenSCAD. The parameters at the top are grouped and Customizer-friendly. **Measure these before printing:**

| Parameter | Default | Why |
|---|---|---|
| `cell_len` | 65.2 | Protected 18650s can be 67–70 mm. The case grows to fit. |
| `term_w`, `term_h`, `term_contact`, `spring_comp` | 10.5, 11, 5.5, 3.5 | AAA terminals vary by seller |
| `board_w`, `board_d` | 60 × 30 | RAK19007 board outline |
| `usb_wall`, `usb_offset` | `"right"`, 0 | Where the USB-C connector lands on your board |
| `panel_w`, `panel_l`, `panel_t` | 60, 110, 2.5 | Your solar panel |
| `sma_hole_d`, `sma_flat` | 6.6, 0 | Set `sma_flat` (e.g. 5.8) if your bulkhead has a D-flat |

Export STLs from the command line:

```bash
cd enclosures/rak19007-2x18650-solar
for p in tray lid plate bezel gasket usb_plug; do openscad -o stl/$p.stl -D "part=\"$p\"" source/enclosure.scad; done
```

`part="assembly"` shows everything stacked with dummy cells, board and panel. `part="print"` lays out all the parts.

## Status

🟡 **Untested print.** The design was generated from typical part dimensions. Print the tray first and test-fit the cells, terminals and board before printing the rest.
