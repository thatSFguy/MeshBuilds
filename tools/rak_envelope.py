# Usage: python rak_envelope.py 3D_RAK19007.stp 3D_RAK4631.stp rak_envelope.scad   (pip install gmsh)
# Build an OpenSCAD envelope (union of component bounding boxes) from RAK STEP files.
import gmsh, sys
def boxes(path):
    gmsh.initialize(); gmsh.option.setNumber("General.Terminal",0)
    gmsh.model.occ.importShapes(path); gmsh.model.occ.synchronize()
    out=[]
    for d,t in gmsh.model.getEntities(3):
        b=gmsh.model.occ.getBoundingBox(d,t); n=gmsh.model.getEntityName(d,t)
        out.append((b,n))
    gmsh.finalize(); return out
base=boxes(sys.argv[1]); core=boxes(sys.argv[2])
def keep(b,n,skip):
    s=[b[3]-b[0],b[4]-b[1],b[5]-b[2]]
    if min(s)<0.05: return False          # copper / mask / silkscreen layers
    if any(k in n for k in skip): return False
    return True
lines=["// AUTO-GENERATED from RAK's official STEP models (bounding-box envelope).",
       "// 3D_RAK19007.stp + 3D_RAK4631.stp from downloads.rakwireless.com/3D_File/WisBlock/",
       "// Origin: RAK19007 board corner, z = 0 at the board bottom. Units mm.",
       "// Optional 2.54 mm header pins (J10-J12) are excluded; they are not fitted by default.",
       "module rak19007_envelope() {", "  cube([60, 30, 1.03]);"]
nb=0
for b,n in base:
    if "Dielectric" in n or "SOLDERMASK" in n: continue
    if keep(b,n,["PH254"]):
        lines.append("  translate([%.2f,%.2f,%.2f]) cube([%.2f,%.2f,%.2f]); // %s"%(b[0],b[1],b[2],b[3]-b[0],b[4]-b[1],b[5]-b[2],n.split('/')[-1][:30])); nb+=1
lines.append("}")
# core: connector J1 centre -> base J5 centre; core PCB bottom 1.5 mm above base top
dx=22.0-(-34.96); dy=28.2-7.75; dz=1.02+1.5+0.75
lines += ["// RAK4631 placed on the CPU slot (J5); 1.5 mm board-to-board stacking height.",
          "module rak4631_envelope() translate([%.2f,%.2f,%.2f]) {"%(dx,dy,dz)]
nc=0
for b,n in core:
    if keep(b,n,[]):
        lines.append("  translate([%.2f,%.2f,%.2f]) cube([%.2f,%.2f,%.2f]);"%(b[0],b[1],b[2],b[3]-b[0],b[4]-b[1],b[5]-b[2])); nc+=1
lines.append("}")
lines.append("module rak_stack_envelope() { rak19007_envelope(); rak4631_envelope(); }")
open(sys.argv[3],"w").write("\n".join(lines)+"\n")
print("base boxes",nb,"core boxes",nc)
