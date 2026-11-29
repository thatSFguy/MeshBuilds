# RAK19007 + RAK4631 — Mechanical Reference

Official 3D models and drawings for designing enclosures around the RAK WisBlock base board and core. The STEP files are large (the RAK19007 model is 55 MB), so they're linked here rather than stored in the repo.

## Official 3D models (STEP)

| Part | File | Source page |
|---|---|---|
| RAK19007 base board (Ver.B) | [3D_RAK19007.stp](https://downloads.rakwireless.com/3D_File/WisBlock/3D_RAK19007.stp) | [RAK19007 overview](https://docs.rakwireless.com/product-categories/wisblock/rak19007/overview/) |
| RAK4631 core (nRF52840 + SX1262) | [3D_RAK4631.stp](https://downloads.rakwireless.com/3D_File/WisBlock/3D_RAK4631.stp) | [RAK4631 overview](https://docs.rakwireless.com/product-categories/wisblock/rak4631/overview/) |
| 40-pin female connector (core slot, on the base) | [F40S1003K6M.stp](https://downloads.rakwireless.com/3D_File/Accessory/WisConnector/F40S1003K6M.stp) | RAK19007 overview |
| 40-pin male connector (on the core) | [M40S1003K6M.stp](https://downloads.rakwireless.com/3D_File/Accessory/WisConnector/M40S1003K6M.stp) | RAK4631 overview |
| 24-pin female connector (sensor slots) | [F24S1003K6M.stp](https://downloads.rakwireless.com/3D_File/Accessory/WisConnector/F24S1003K6M.stp) | RAK19007 overview |

Other WisBlock modules follow the same pattern: `https://downloads.rakwireless.com/3D_File/WisBlock/3D_<MODULE>.stp`, linked from each module's *Overview* page in the [rakwireless-docs repo](https://github.com/RAKWireless/rakwireless-docs). RAK's own enclosure STEP files (the Unify enclosures) are in [RAKWireless/Awesome-WisBlock](https://github.com/RAKWireless/Awesome-WisBlock/tree/main/Unify-Enclosure).

## Official drawings

From the [RAK19007 datasheet](https://docs.rakwireless.com/product-categories/wisblock/rak19007/datasheet/), *Mechanical Characteristics* section:

- [Board dimensions](https://images.docs.rakwireless.com/wisblock/rak19007/datasheet/image-20220218090849344.png)
- [Mounting holes, top](https://images.docs.rakwireless.com/wisblock/rak19007/datasheet/mholes-rak19007-top.png) and [bottom](https://images.docs.rakwireless.com/wisblock/rak19007/datasheet/mholes-rak19007-bottom.png)
- [Top-side component map](https://images.docs.rakwireless.com/wisblock/rak19007/datasheet/rak19007-top-interface.png)

## Key dimensions

Measured from `3D_RAK19007.stp` (Ver.B, dated 2022-03-30) and `3D_RAK4631.stp`.

**Coordinates:** origin is the board corner nearest the solar connector, viewed from the top. x runs along the 60 mm edge, y along the 30 mm edge, and z = 0 is the bottom of the PCB.

| Feature | Value |
|---|---|
| PCB | 60 × 30 × **1.0 mm** |
| Mounting holes | **Ø2.7 mm (M2.5)**, Ø5.0 mm pads, at **(4, 4), (4, 26), (56, 4), (58, 28)** |
| USB-C (mid-mount) | On the x = 0 edge, centred at y = 18.3, 8.94 mm wide, z 0.42 → 4.18. It overhangs the board edge by 0.78 mm. |
| Battery connector P1 | JST PH 2.0, vertical (top entry), x 6.8–11.3, y 23.9–29.8, 6.0 mm tall |
| Solar connector P2 | JST ZH 1.5, vertical (top entry), x 6.9–10.7, y 0.1–4.6, 4.5 mm tall |
| Reset button J3 | On the x = 0 edge, y 8.1–12.6 |
| Lowest part underneath | Inductor L1, **2.71 mm below the board**. Connector pins reach 2.4 mm below. |
| Header pads J10–J12 | 2.54 mm, near the y = 30 edge, x 34–55. Not fitted by default. If you fit pins, they stand 9.2 mm above the board. |
| RAK4631 core | 20 × 30 mm on the CPU slot, x ≈ 12–32. With 1.5 mm board-to-board stacking, the shield top is ≈ **6.3 mm above the base-board bottom**. Its IPEX connectors stand ≈ 5.5 mm above the base-board bottom. |

> **Drawing discrepancy.** The datasheet's board-dimension drawing puts the fourth hole at (52, 6.9). Both the Ver.B STEP model and the Ver.B component photo put it at **(56, 4)**. Use the STEP values for Ver.B boards, and check older boards with calipers.

## Using these in OpenSCAD

[`enclosures/rak19007-2x18650-solar/source/rak_envelope.scad`](../../enclosures/rak19007-2x18650-solar/source/rak_envelope.scad) is generated from the two STEP files. It's a simplified 3D outline of the board and core, built from each component's bounding box.

- `rak19007_envelope()` — the base board
- `rak4631_envelope()` — the core
- `rak_stack_envelope()` — both together

These modules use the same coordinates as the table above. Intersect one with your enclosure: an empty result means no collisions. To regenerate it, run [`tools/rak_envelope.py`](../../tools/rak_envelope.py). It needs `pip install gmsh`.
