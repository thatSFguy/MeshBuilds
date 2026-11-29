// RAK WisBlock (RAK19007 + RAK4631) - 2x 18650 - solar lid - backpack mount
// MeshBuilds: enclosures/rak19007-2x18650-solar
//
// Parts (set `part`, or pass -D 'part="tray"' on the command line):
//   "assembly"  - everything stacked, with dummy cells/board/panel (for checking)
//   "print"     - all printable parts laid out flat
//   "tray"      - main body: batteries, board, SMA, USB          (PETG/ASA)
//   "lid"       - solar panel lid, printed top-face down          (PETG/ASA)
//   "plate"     - back mount plate with strap / MOLLE channels    (PETG/ASA)
//   "bezel"     - optional frame that captures the panel edges    (PETG/ASA)
//   "gasket"    - optional rim gasket                             (TPU)
//   "usb_plug"  - optional USB-C dust plug                        (TPU)
//
// All dimensions in mm. Measure your parts and adjust the parameters below.

part = "assembly";

/* [Shell] */
wall      = 2.4;
floor_t   = 2.0;
corner_r  = 3.0;

/* [18650 cells + AAA terminals] */
cell_d       = 18.6;   // 18650 diameter
cell_len     = 65.2;   // measure! protected cells can be 67-70
cell_clear   = 0.8;    // added to diameter
term_w       = 10.5;   // AAA terminal plate width
term_h       = 11.0;   // AAA terminal plate height
term_contact = 5.5;    // height of contact centre above plate bottom
term_slot    = 0.9;    // slot thickness for the plate (plate ~0.5)
term_lip     = 1.0;    // thickness of the lips holding the plate
spring_comp  = 3.5;    // spring length when compressed
contact_bump = 1.0;    // flat (+) contact bump height

/* [Board: RAK19007 + RAK4631] */
board_w      = 60.0;   // long side, runs across the case
board_d      = 30.0;
board_t      = 1.6;
board_clear  = 0.8;
board_pad_h  = 3.0;    // stand-off pads under the board
board_end_gap= 5.5;    // space for the corner screw posts
board_pins   = true;   // lid pins that press the board corners down

/* [USB-C cutout] */
usb_wall     = "right";   // "right", "left", "end" or "none"
usb_offset   = 0;         // shift along the wall from the board centre
usb_w        = 13.0;
usb_h        = 7.5;
usb_z_above_board = 1.6;  // connector centre above board top

/* [Antenna: SMA bulkhead] */
sma_hole_d   = 6.6;    // 1/4"-36 thread
sma_base_d   = 14.0;   // antenna base, outside the case
sma_flat     = 0;      // >0: D-flat width across for anti-rotation (e.g. 5.8)

/* [Lid + solar panel] */
lid_t        = 2.0;
panel_w      = 60.0;
panel_l      = 110.0;
panel_t      = 2.5;
tape_t       = 0.5;    // VHB / adhesive under the panel
tongue_h     = 3.0;
tongue_t     = 1.2;
tongue_clear = 0.25;
solar_hole_d = 3.5;

/* [Screws: M3 from the back, into heat-set inserts in the lid] */
post_r       = 3.5;
post_inset   = 1.5;    // post centre from interior wall face
screw_d      = 3.4;
insert_d     = 4.0;    // M3 heat-set insert hole
insert_depth = 5.0;
boss_len     = 6.0;
head_d       = 6.0;
head_depth   = 3.0;

/* [Mount plate] */
plate_base     = 1.6;
channel_depth  = 3.6;  // fits 1" webbing, velcro or a MOLLE strap
strap_w        = 26.0; // 1" strap + clearance
cross_channels = true; // across the case: wrap around a shoulder strap
molle_channel  = true; // along the case: weave through MOLLE/PALS rows
cross_pos      = [0.30, 0.70]; // fraction of case length

/* [Bezel] */
bezel_overlap = 1.0;
bezel_top     = 0.8;
panel_clear   = 0.6;

$fn = 48;
eps = 0.01;

// ---------------- derived layout ----------------
cell_pitch = cell_d + cell_clear;
bay_w      = 2 * cell_pitch;
slot_total = term_slot + term_lip;
bay_len    = cell_len + spring_comp + contact_bump + 0.5;

// interior Y layout, from the battery/antenna end (y = 0)
bay_y0   = slot_total;
bay_y1   = bay_y0 + bay_len;
div_y0   = bay_y1 + slot_total;
div_t    = 2.0;
div_y1   = div_y0 + div_t;
board_y0 = div_y1 + 0.5;
board_y1 = board_y0 + board_d + board_clear;

in_w = max(board_w + board_clear, bay_w + 18, panel_w + 2*2.0 - 2*wall);
in_l = max(board_y1 + board_end_gap, panel_l + 2*2.0 - 2*wall);
in_h = cell_d + 1.0;

W = in_w + 2*wall;
L = in_l + 2*wall;
tray_h = floor_t + in_h;

cell_z  = floor_t + 0.4 + cell_d/2;              // cell centre height
cell_x  = [in_w/2 - cell_pitch/2, in_w/2 + cell_pitch/2];
gap_w   = (in_w - bay_w)/2;                     // space beside the cells
board_x0 = (in_w - board_w - board_clear)/2;
board_top = floor_t + board_pad_h + board_t;

sma_x = wall + gap_w/2;                         // left side gap, battery end
sma_z = tray_h/2;

post_h = in_h - boss_len - 0.3;
posts = [ [post_inset,        18],
          [in_w - post_inset, 18],
          [post_inset,        in_l - post_inset],
          [in_w - post_inset, in_l - post_inset] ];

echo(str("Outer size  W x L = ", W, " x ", L, " mm"));
echo(str("Tray height ", tray_h, ", lid ", lid_t, ", plate ", plate_base+channel_depth));
echo(str("Total thickness with panel + plate: ",
         plate_base+channel_depth + tray_h + lid_t + tape_t + panel_t, " mm"));
echo(str("Screw length with plate: ", plate_base+channel_depth-head_depth + floor_t + post_h + 0.3,
         " + 3..5 into insert  (M3x20 or M3x22)"));
echo(str("Screw length without plate: ", floor_t + post_h + 0.3, " + 3..5 into insert"));

// ---------------- helpers ----------------
module rrect(w, l, r) {
    translate([r, r]) offset(r = r) square([w - 2*r, l - 2*r]);
}
module at_posts() {
    for (p = posts) translate([wall + p[0], wall + p[1], 0]) children();
}

// ---------------- tray ----------------
module term_holder(cx, y_face, dir) {
    // dir = +1: holder in front of a face at y_face, slot opening towards +y
    zb   = cell_z - term_contact;                 // slot bottom
    ztop = min(zb + term_h + 1, tray_h - tongue_h - 0.3);
    bw   = term_w + 0.6 + 2*1.5;
    translate([wall + cx - bw/2, wall + (dir > 0 ? y_face : y_face - slot_total), floor_t - eps])
    difference() {
        cube([bw, slot_total, ztop - floor_t + eps]);
        // slot for the plate, open at the top
        translate([1.5, dir > 0 ? 0 : term_lip, zb - floor_t])
            cube([term_w + 0.6, term_slot, 50]);
        // front window so the cell reaches the contact
        translate([(bw - (term_w - 2))/2, dir > 0 ? term_slot - eps : -eps, zb - floor_t + 1])
            cube([term_w - 2, term_lip + 2*eps, 50]);
    }
}

module tray() {
    difference() {
        union() {
            // shell
            difference() {
                linear_extrude(tray_h) rrect(W, L, corner_r);
                translate([wall, wall, floor_t]) cube([in_w, in_l, tray_h]);
            }
            // screw posts
            at_posts() cylinder(r = post_r, h = floor_t + post_h);
            // terminal holders: battery-end wall and divider
            for (cx = cell_x) {
                term_holder(cx, 0, +1);
                term_holder(cx, div_y0, -1);
            }
            // divider between cells and board
            translate([wall, wall + div_y0, 0])
                cube([in_w, div_t, tray_h - tongue_h - 0.3]);
            // cradle ribs
            for (f = [0.2, 0.5, 0.8])
                translate([wall + gap_w, wall + bay_y0 + f*bay_len - 1, 0])
                difference() {
                    cube([bay_w, 2, cell_z - 2]);
                    for (cx = cell_x)
                        translate([cx - gap_w, -1, cell_z])
                            rotate([-90, 0, 0]) cylinder(d = cell_d + 0.4, h = 4);
                }
            // board pads
            for (x = [0, board_w - 5], y = [0, board_d - 5])
                translate([wall + board_x0 + board_clear/2 + x,
                           wall + board_y0 + board_clear/2 + y, 0])
                    cube([5, 5, floor_t + board_pad_h]);
        }
        // screw holes through floor and posts
        at_posts() translate([0, 0, -1]) cylinder(d = screw_d, h = tray_h + 2);
        // SMA bulkhead on the battery-end wall
        translate([sma_x, -1, sma_z]) rotate([-90, 0, 0])
            intersection() {
                cylinder(d = sma_hole_d, h = wall + 2);
                if (sma_flat > 0)
                    translate([-sma_hole_d/2, -sma_flat/2, 0]) cube([sma_hole_d, sma_flat, wall + 2]);
            }
        // USB-C
        usb_cut();
    }
}

module usb_cut() {
    z  = board_top + usb_z_above_board;
    yc = wall + board_y0 + (board_d + board_clear)/2 + usb_offset;
    if (usb_wall == "right" || usb_wall == "left")
        translate([usb_wall == "right" ? W - wall - 1 : -1, yc, z])
            rotate([0, 90, 0]) linear_extrude(wall + 2)
                offset(r = 1.5) square([usb_h - 3, usb_w - 3], center = true);
    if (usb_wall == "end")
        translate([W/2 + usb_offset, L - wall - 1, z]) rotate([-90, 0, 0])
            linear_extrude(wall + 2) offset(r = 1.5) square([usb_w - 3, usb_h - 3], center = true);
}

// ---------------- lid (assembled orientation: top face at z = lid_t) ----------------
module lid() {
    difference() {
        union() {
            linear_extrude(lid_t) rrect(W, L, corner_r);
            // alignment tongue inside the walls
            translate([0, 0, -tongue_h])
            difference() {
                linear_extrude(tongue_h + eps)
                    difference() {
                        translate([wall + tongue_clear, wall + tongue_clear])
                            square([in_w - 2*tongue_clear, in_l - 2*tongue_clear]);
                        translate([wall + tongue_clear + tongue_t, wall + tongue_clear + tongue_t])
                            square([in_w - 2*(tongue_clear + tongue_t), in_l - 2*(tongue_clear + tongue_t)]);
                    }
                at_posts() translate([0, 0, -1]) cylinder(r = post_r + 0.4, h = tongue_h + 2);
            }
            // insert bosses
            at_posts() translate([0, 0, -boss_len]) cylinder(r = post_r, h = boss_len + eps);
            // board hold-down pins
            if (board_pins)
                for (x = [3, board_w - 3], y = [3, board_d - 3])
                    translate([wall + board_x0 + board_clear/2 + x,
                               wall + board_y0 + board_clear/2 + y,
                               -(tray_h - board_top - 0.2)])
                        cylinder(d = 3.5, h = tray_h - board_top - 0.2 + eps);
        }
        // heat-set insert holes
        at_posts() translate([0, 0, -boss_len - 1]) cylinder(d = insert_d, h = insert_depth + 1);
        // solar lead hole, over the board area
        translate([W/2, wall + board_y0 + board_d/2, -1]) cylinder(d = solar_hole_d, h = lid_t + 2);
    }
}

// ---------------- mount plate (z = 0 faces the backpack) ----------------
module plate() {
    pt = plate_base + channel_depth;
    difference() {
        linear_extrude(pt) rrect(W, L, corner_r);
        if (cross_channels)
            for (f = cross_pos)
                translate([-1, f*L - strap_w/2, plate_base]) cube([W + 2, strap_w, pt]);
        if (molle_channel)
            translate([W/2 - strap_w/2, -1, plate_base]) cube([strap_w, L + 2, pt]);
        at_posts() {
            translate([0, 0, -1]) cylinder(d = screw_d, h = pt + 2);
            translate([0, 0, -1]) cylinder(d = head_d, h = head_depth + 1);
        }
    }
}

// ---------------- bezel (assembled: sits on lid top, z = 0) ----------------
module bezel() {
    pocket = tape_t + panel_t;
    difference() {
        linear_extrude(pocket + bezel_top) rrect(W, L, corner_r);
        translate([(W - panel_w - panel_clear)/2, (L - panel_l - panel_clear)/2, -1])
            cube([panel_w + panel_clear, panel_l + panel_clear, pocket + 1]);
        translate([(W - panel_w)/2 + bezel_overlap, (L - panel_l)/2 + bezel_overlap, -1])
            cube([panel_w - 2*bezel_overlap, panel_l - 2*bezel_overlap, 10]);
    }
}

module gasket() {
    linear_extrude(1.0) difference() {
        rrect(W, L, corner_r);
        translate([wall, wall]) square([in_w, in_l]);
    }
}

module usb_plug() {
    translate([-(usb_w + 4)/2, -(usb_h + 4)/2, 0]) cube([usb_w + 4, usb_h + 4, 1.2]);
    translate([0, 0, 1.2 - eps]) linear_extrude(wall + 0.8)
        offset(r = 1.3) square([usb_w - 3 - 0.4, usb_h - 3 - 0.4], center = true);
}

// ---------------- dummy parts for the assembly view ----------------
module dummies() {
    color("RoyalBlue") for (cx = cell_x)
        translate([wall + cx, wall + bay_y0 + spring_comp, cell_z]) rotate([-90, 0, 0])
            cylinder(d = cell_d, h = cell_len);
    color("ForestGreen")
        translate([wall + board_x0 + board_clear/2, wall + board_y0 + board_clear/2, floor_t + board_pad_h])
            cube([board_w, board_d, board_t]);
    color("DimGray")
        translate([wall + board_x0 + 8, wall + board_y0 + 5, board_top]) cube([22, 20, 4]);
    color("Silver") translate([sma_x, 0, sma_z]) rotate([90, 0, 0]) {
        cylinder(d = sma_base_d, h = 12);
        translate([0, 0, 12]) cylinder(d = 10, h = 40);
    }
}

module assembly() {
    pt = plate_base + channel_depth;
    color("DarkSlateGray") plate();
    translate([0, 0, pt]) {
        color("SlateGray", 0.55) tray();
        dummies();
        translate([0, 0, tray_h]) {
            color("LightSlateGray", 0.8) lid();
            translate([0, 0, lid_t]) {
                color("MidnightBlue")
                    translate([(W - panel_w)/2, (L - panel_l)/2, tape_t]) cube([panel_w, panel_l, panel_t]);
                color("DimGray", 0.9) bezel();
            }
        }
    }
}

module print_layout() {
    tray();
    translate([W + 10, 0, lid_t]) mirror([0, 0, 1]) lid();
    translate([2*(W + 10), 0, 0]) plate();
    translate([3*(W + 10), 0, tape_t + panel_t + bezel_top]) mirror([0, 0, 1]) bezel();
}

if (part == "assembly") assembly();
if (part == "print")    print_layout();
if (part == "tray")     tray();
if (part == "lid")      translate([0, 0, lid_t]) mirror([0, 0, 1]) lid();
if (part == "plate")    plate();
if (part == "bezel")    translate([0, 0, tape_t + panel_t + bezel_top]) mirror([0, 0, 1]) bezel();
if (part == "gasket")   gasket();
if (part == "usb_plug") usb_plug();
