# RAK WisBlock 2×18650 Solar Case

A compact, three-part case for a **RAK19007 base board + RAK4631 core** with **two 18650 cells**, a **60 × 110 mm solar panel** on the front, a **recessed rocker switch**, and a side channel that holds the antenna's non-radiating base.

![Assembly](images/assembly.png)

| | |
|---|---|
| Outer size | **65.6 × 120.8 × 26.6 mm** |
| Printed parts | 3: bezel, tray, top (PETG) |
| Electronics | RAK19007 + RAK4631 — see [electronics/rak19007-rak4631](../../electronics/rak19007-rak4631/) and its [mechanical reference](../../electronics/rak19007-rak4631/mechanical.md) |
| Power | 2× 18650 in parallel on AAA battery terminals; 60 × 110 × 2.3 mm 5 V / 200 mA solar panel |
| Switch | Mini rocker, 15 × 10.5 mm bezel. Recessed in the right wall so it can't be bumped. |
| Antenna | 165 mm SMA whip. The 51 mm base sits in the side channel, so ~112 mm clears the top of the case. |
| Source | [`source/enclosure.scad`](source/enclosure.scad) — parametric OpenSCAD |

## How it goes together

![Side view](images/side.png)

1. **Bezel (front).** A frame that holds the solar panel. Its 0.8 mm lip overlaps the panel edge by 1 mm, so the bezel's outer face is the front of the case.
2. **Tray.** Its floor sits on the back of the panel. A **6 × 13 mm slot** at the panel centre lets you solder the panel leads from inside. The tray holds everything:
   - the cells and their AAA terminals
   - the RAK board on 4 standoffs
   - the antenna channel with the SMA bulkhead
   - the rocker switch
3. **Top (back).** An L-shaped cover that follows the tray outline and leaves the antenna channel open. It's held by 6 screws: the 4 corners, the inside corner of the L, and the left long wall. It's the part to **swap for attachment options** later (strap loops, clips, mounts). Any replacement only needs the same outline, tongue and 6 screw holes.

Worn vertically, the antenna end is up.

## Layout

![Tray](images/tray.png)

- **Cells — left side.** Two 18650s sit in cradle ribs. The terminal slots use the [18650 battery holder](../18650-battery-holder/)'s 1.2 × 11 mm profile, with 71.6 mm between contacts. The top-end holders sit just inside the end wall, which leaves room for button-top and protected cells.
- **Panel leads.** The lead slot sits under the right-hand cell. A 3 mm groove through the floor carries the two wires from the slot to the gap beside the cells. Use thin silicone wire, ≤ 1.5 mm across.
- **Antenna channel — right side, top.** Open-sided and 16 × 53 mm. The SMA bulkhead goes through its end wall.
- **Rocker switch — right wall.** It sits between the SMA bulkhead and the divider, in a recess 4.5 mm deep with the rocker 0.4 mm below the surface. The switch body (15 mm behind the panel) ends clear of the cells.
- **Screw posts.** Four corner posts hold both the bezel screws (from below) and the top screws (from above). Two top-only posts sit at the inside corner of the L and on the left long wall. The left-wall post is at the divider, because the cells fill the wall above it and the board fills it below.
- **Side bezel screws.** The corner screws alone let the bezel lift along its long edges, so a small M1.5 screw goes in at mid-length on each long edge, into a boss on the inside of the wall. The bezel frame there is only 2.5 mm wide, too narrow for M2, so these use pan heads in a 1.2 mm recess.
- **Board — bottom end.** The RAK19007 lies across the case on 4 mm standoffs, held with M2.5 screws. USB-C exits the **left** wall.

## Print

![Print layout](images/print-layout.png)

| File | Orientation | Supports |
|---|---|---|
| `stl/bezel.stl` | front lip down | none |
| `stl/tray.stl` | floor down | none |
| `stl/top.stl` | outer face down | none |

PETG, 0.2 mm layers, 4 walls, 25 % infill.

## Hardware

| Qty | Part | Notes |
|---|---|---|
| 4 | M2 × 8 flat-head (countersunk) screw | Bezel → tray at the corners, self-tapping into the post bottoms |
| 2 | M1.5 × 8 pan-head screw | Bezel → tray at mid-length on the long edges. Heads sit in recesses in the bezel face; self-tapping into the wall bosses |
| 6 | M2.5 × 10 button/pan-head screw | Top → tray, self-tapping into the post tops |
| 4 | M2.5 × 6 screw | RAK19007 → standoffs, self-tapping |
| 1 | Mini rocker switch | 15 × 10.5 mm bezel, 15 × 8 mm cutout (e.g. the 2-pin "mini rocker" sold in 12-packs) |
| 2 + 2 | AAA flat (+) and spring (−) terminals | |
| 1 | IPEX/u.FL → SMA bulkhead pigtail | Match the antenna: **SMA vs RP-SMA** |
| 1 | JST PH 2.0 2-pin lead | Battery → RAK19007 BAT, through the switch |
| 1 | JST ZH 1.5 2-pin lead | Solar → RAK19007 SOLAR |
| — | Thin double-sided tape or sealant | Panel to floor, sealing round the lead slot |

## Assembly

1. **Panel into the bezel.** Run tape or a bead of sealant on the panel's back around the lead pads.
2. **Tray onto the bezel.** Line up the lead slot with the panel's pads and fit the 4× M2 countersunk screws at the corners and the 2× M1.5 pan-head screws at mid-length on the long edges, all from the front.
3. **Terminals.** Slide them into the slots from the top. Put the **flat (+)** terminals at one end and the **spring (−)** terminals at the other.
4. **Wire the cells in parallel (1S2P).** Join + to + and − to −.
   - Run + through the switch to the JST PH lead.
   - Only fit cells at the same voltage (within ~0.1 V).
   - **Check the JST polarity** against the RAK19007 silkscreen.
5. **Switch.** Press it into the recess from outside until the clips snap.
6. **SMA bulkhead** through the channel's end wall from inside. Fit the nut and connect the pigtail to the RAK4631 LoRa IPEX. Never power up without an antenna.
7. **Board** onto the standoffs with 4× M2.5 screws, USB-C to the left-wall opening.
8. **Solar leads.** Solder wires to the panel through the slot, lay them in the floor groove, and connect them to the SOLAR JST.
9. **Top** on with 6× M2.5 screws. Screw the antenna on through the open channel.

## Verification

The design is checked in OpenSCAD against RAK's official 3D models and against outline models of the other parts. `part = "check_parts"` intersects the bezel, tray and top with all of these. **The result is empty:**

- the RAK19007 + RAK4631 (built from RAK's STEP files)
- 2× 18650
- the solar panel
- the antenna base
- the SMA nut and body
- the rocker switch: bezel, rocker, and 15 mm of body behind the panel

The tray and top also don't overlap, and nothing sticks out past the outer outline.

![Board fit](images/board-fit.png)

**Not verified until printed:**
- AAA terminal fit
- SMA thread length against the 2.4 mm wall
- rocker clip grip on the 1.5 mm panel (adjust `sw_panel_t`)
- cutout fit (`sw_cut_l`, `sw_cut_w`)
- self-tapping screw hold in PETG

## Customising

Key parameters at the top of `source/enclosure.scad`:

| Parameter | Default | Why |
|---|---|---|
| `panel_w`, `panel_l`, `panel_t`, `lead_slot` | 60, 110, 2.3, [6, 13] | Your solar panel |
| `sw_cut_l`, `sw_cut_w`, `sw_body`, `sw_panel_t` | 14.8, 8.8, 15, 1.5 | Your rocker switch |
| `bay_len` | 71.6 | Distance between the contact lips; longer cells need a longer case |
| `board_flip` | false | USB-C on the left (false) or right (true) wall |
| `sma_inside` | 10 | Room behind the bulkhead; the switch moves with it |

Export STLs:

```bash
cd enclosures/rak19007-2x18650-solar
for p in bezel tray top; do openscad -o stl/$p.stl -D "part=\"$p\"" source/enclosure.scad; done
```

## Status

🟡 **Checked in CAD, not yet printed.** Print the tray first and test-fit the cells, terminals, switch, SMA and board before printing the bezel and top.
