# 18650 Battery Holder (AAA terminals)

A single-cell 18650 holder that uses standard **AAA battery terminals** as contacts. It's a drop-in power module for any build.

![18650 battery holder](images/holder.png)

| | |
|---|---|
| Outer size | 77 × 21 × 16 mm |
| Fits | One 18650 cell (~65 mm, unprotected) |
| Contacts | 1× AAA flat (+) and 1× AAA spring (−) terminal |
| Source | [`source/18650_battery_holder.step`](source/18650_battery_holder.step) (FreeCAD) |
| Printable | [`stl/18650_battery_holder.stl`](stl/18650_battery_holder.stl) |

## Terminal slot geometry

The [RAK WisBlock 2×18650 solar case](../rak19007-2x18650-solar/) uses these same dimensions, so terminals that fit here fit there too.

| Feature | Size |
|---|---|
| Between contact faces (lip to lip) | 68 mm |
| Terminal plate slot | 1.2 mm thick × 11 mm wide, open at the top |
| Retaining lips | 1.0 mm thick, 6 mm contact window |
| Slot bottom | 4.85 mm above the floor (contact centre ≈ cell centre) |
| Solder tab notch | 3 × 1 mm under the slot, with a wire drop through the floor |
| Cell cradle | Ø 19.5 mm, 2 mm floor |
| Finger reliefs | 14 mm wide, on both sides at the middle |

## Use

1. Print flat (opening up), no supports. Use PETG or ASA if it'll see heat or sun.
2. Slide the terminals into the end slots from the top. Bend the solder tabs down into the notch and run the wires out through the floor.
3. For more capacity, wire several holders in parallel. Only connect cells that are at the same voltage.

## Status

Original design, carried over from an earlier build. The STL was converted from the STEP file; re-export from the STEP if you need a finer mesh.
