# Enclosures

Cases, mounts, and housings for the [electronics builds](../electronics/).

Each enclosure gets its own folder using [the template](../templates/enclosure.md). Suggested layout:

```
enclosures/<name>/
├── README.md     # what it fits, print settings, hardware
├── stl/          # ready-to-print files
├── source/       # STEP / F3D / OpenSCAD / etc.
└── images/
```

If the design is hosted elsewhere (Printables, Thingiverse, MakerWorld, Onshape), a folder with just a README linking to it is fine.

| Enclosure | Fits | Source |
|---|---|---|
| [18650-battery-holder](18650-battery-holder/) | Any build: one 18650 on AAA terminals | STEP / STL |
| [rak19007-2x18650-solar](rak19007-2x18650-solar/) | [RAK19007 + RAK4631](../electronics/rak19007-rak4631/), 2× 18650, 60×110 solar panel, rocker switch, side antenna channel; 3 parts, 65.6×120.8×26.6 mm | OpenSCAD |
