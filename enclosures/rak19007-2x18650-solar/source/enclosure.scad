// RAK WisBlock (RAK19007 + RAK4631) - 2x 18650 - solar panel - side antenna channel
// MeshBuilds: enclosures/rak19007-2x18650-solar
//
// Three printed parts, stacked:
//   "bezel" - holds the solar panel; its outer face is the front of the case.
//   "tray"  - the enclosure. Its floor sits on the back of the panel. Cells,
//             board, antenna channel, rocker switch.
//   "top"   - L-shaped back cover. Swap it for other attachment options.
//
// Other values for `part`:
//   "assembly"    - everything stacked, with the RAK board/core, cells, switch,
//                   antenna and panel (slow on software OpenGL)
//   "print"       - all three parts laid out flat in print orientation
//   "check_parts" - overlap between the printed parts and every component
//                   envelope. Should render empty, or show only zero-thickness
//                   contacts (standoffs/board, floor/cells).
//
// Coordinates: x = width, y = length with y = 0 at the TOP (antenna) end,
// z = 0 at the bottom of the tray (where it meets the panel). Units mm.

part = "tray";   // "assembly" previews slowly on software OpenGL (e.g. OpenSCAD inside WSL)

use <rak_envelope.scad>   // generated from RAK's official STEP models

/* [Shell] */
wall      = 2.4;
floor_t   = 1.6;
corner_r  = 3.0;

/* [18650 cells - terminal geometry from the 18650 battery holder v002] */
cell_d       = 18.6;
cradle_d     = 19.5;   // cradle arc diameter
cell_rib     = 1.0;    // space between the two cradles
bay_len      = 71.6;   // between the terminal lip faces (65 mm cells + AAA terminals, with room for button-top/protected cells)
term_slot    = 1.2;    // slot thickness for the terminal plate
term_w       = 11.0;   // slot width
term_lip     = 1.0;    // lips in front of the plate
term_window  = 6.0;    // opening in the lips for the cell contact
term_contact = 4.45;   // contact centre above the slot bottom
top_gap      = 1.2;    // solid backing behind the top terminal plates (plus the wall)
rib_pos      = [0.15, 0.45, 0.88];  // cradle ribs, fraction of bay length (clear of the lead slot)

/* [Antenna channel] */
ant_base_d   = 14.0;   // antenna base diameter
ant_base_len = 51.0;   // non-radiating base, kept inside the channel
ant_len      = 165.0;  // overall antenna length (assembly view only)
ch_clear     = 1.0;    // clearance each side of the base
ch_extra     = 2.0;    // extra channel length beyond the base
sma_hole_d   = 6.6;    // 1/4"-36 bulkhead thread
sma_flat     = 0;      // >0: D-flat width across, e.g. 5.8
sma_inside   = 10.0;   // room behind the bulkhead for nut, body and pigtail crimp

/* [Board: RAK19007 + RAK4631] */
// Verified against RAK's official 3D_RAK19007.stp (Ver.B) - see
// electronics/rak19007-rak4631/mechanical.md. Board coords: [along 60, along 30]
// from the corner nearest the solar connector, viewed from the top.
board_l      = 60.0;   // runs across the case
board_w      = 30.0;
board_t      = 1.0;    // RAK19007 PCB is 1.0 mm
board_clear  = 0.8;
board_end_gap= 5.5;    // room for the bottom corner screw posts
board_flip   = false;  // false: USB-C faces the LEFT wall; true: rotated 180, USB-C faces RIGHT
board_holes  = [[4, 4], [4, 26], [56, 4], [58, 28]];   // Ø2.7 holes, Ø5 pads -> M2.5
standoff_h   = 4.0;    // underside parts reach 2.7 mm below the board
standoff_d   = 5.0;
standoff_hole= 2.2;    // M2.5 self-tapping pilot (use 3.6 for M2.5 heat-set inserts)
show_rak     = true;   // show the RAK envelope (from the STEP files) in the assembly view

/* [USB-C cutout] */
usb_enable   = true;
usb_y_on_board = 18.32; // connector centre along the 30 mm edge (from the STEP)
usb_z_on_board = 2.30;  // connector centre above the board bottom (mid-mount)
usb_w        = 13.5;    // opening for the plug overmold
usb_h        = 8.0;

/* [Rocker switch - right wall, recessed] */
sw_enable    = true;
sw_cut_l     = 14.8;   // panel cutout, long side (vertical); body measured 14.5
sw_cut_w     = 8.8;    // panel cutout, short side; body measured 8.5 (listing says 8)
sw_bezel_l   = 15.0;
sw_bezel_w   = 10.5;
sw_bezel_t   = 1.5;
sw_rocker    = 2.6;    // rocker height above the bezel
sw_body      = 15.0;   // body + terminals behind the panel (19 mm overall - 4.1)
sw_panel_t   = 1.5;    // panel thickness the snap clips grip
sw_clear     = 0.3;    // clearance around the bezel in the recess
sw_sunk      = 0.4;    // rocker top sits this far below the case surface

/* [Solar panel + bezel] */
panel_w      = 60.0;
panel_l      = 110.0;
panel_t      = 2.3;
tape_t       = 0.3;    // thin double-sided tape / sealant between panel and floor
panel_clear  = 0.3;    // each side, in the bezel pocket
bezel_lip    = 0.8;    // front lip thickness
bezel_overlap= 1.0;    // lip overlap onto the panel edge
lead_slot    = [6, 13];// opening through the floor at the panel centre [x, y]
lead_groove  = 3.0;    // wire groove through the floor, from the slot to beside the cells

/* [Top (back cover)] */
top_t        = 2.0;
tongue_h     = 3.0;
tongue_t     = 1.2;
tongue_clear = 0.25;

/* [Screws] */
// Top:   6x M2.5 x 10 button/pan head, self-tapping into the post tops
//        (4 corners + inside corner of the L + left long wall).
// Bezel: 4x M2 x 8 flat head (countersunk), self-tapping into the post bottoms,
//        + 2x M1.5 x 8 pan head at mid-length on the long edges, heads recessed
//        into the bezel face, self-tapping into small bosses on the long walls.
// The posts sit close to the end walls (the bezel screws must clear the panel),
// so self-tapping pilots are used instead of heat-set inserts.
post_r       = 3.5;
top_screw_d  = 2.9;
insert_d     = 2.2;    // M2.5 self-tapping pilot (3.6 for M2.5 heat-set inserts)
insert_depth = 9.0;
bz_screw_d   = 2.2;
bz_head_d    = 4.0;
bz_pilot_d   = 1.7;
bz_pilot_len = 7.0;
side_x       = 1.8;    // side screws: centre from the outer edge (frame is only 2.5 mm wide here)
side_screw_d = 1.7;    // M1.5 clearance
side_head_d  = 3.4;    // M1.5 pan head (3.0-3.2) + clearance
side_head_t  = 1.2;    // head recess depth in the bezel face
side_pilot_d = 1.2;    // M1.5 self-tapping pilot
side_boss_r  = 1.6;    // boss on the inside of the long wall around the pilot

$fn = $preview ? 24 : 48;   // fewer facets while previewing (F5); full detail for render (F6) and STL export
eps = 0.01;

// ---------------- derived layout ----------------
ch_w   = ant_base_d + 2*ch_clear;
ch_len = ant_base_len + ch_extra;

cell_x0  = wall + 0.4;
cell_x   = [cell_x0 + cradle_d/2, cell_x0 + 1.5*cradle_d + cell_rib];
bay_right= cell_x0 + 2*cradle_d + cell_rib;

W = max(panel_w + 2*(panel_clear + 2.2), board_l + board_clear + 2*wall, bay_right + 0.4 + wall + ch_w);
ch_x0  = W - ch_w;            // channel (open)
chw_x0 = ch_x0 - wall;        // channel inner wall

slot_total = term_slot + term_lip;
top_y1  = wall + top_gap;                 // end of solid top zone / back of top slots
bay_y0  = top_y1 + slot_total;
bay_y1  = bay_y0 + bay_len;
div_y0  = bay_y1 + slot_total;
div_t   = 2.0;
div_y1  = div_y0 + div_t;
board_y0 = div_y1 + 0.5;
board_y1 = board_y0 + board_w + board_clear;
L = max(board_y1 + board_end_gap + wall, panel_l + 2*(panel_clear + 4.8));

tray_h  = floor_t + cell_d + 1.0;
block_h = tray_h - tongue_h - 0.3;       // top of internal blocks, below the top's tongue
cell_z  = floor_t + cell_d/2;            // cells rest on the floor
slot_z0 = cell_z - term_contact;         // terminal slot bottom

bz_t = bezel_lip + panel_t + tape_t;     // bezel thickness

board_x  = wall + board_clear/2;
board_yy = board_y0 + board_clear/2;

sma_x = W - ch_w/2;
sma_z = tray_h/2;

// rocker switch: right wall, between the SMA bulkhead and the divider
sw_recess = sw_bezel_t + sw_rocker + sw_sunk;
sw_pk     = [sw_bezel_w + 2*sw_clear, sw_bezel_l + 2*sw_clear];   // recess [y, z]
sw_y      = ch_len + wall + sma_inside + sw_pk[0]/2 + 1.5;
sw_zc     = tray_h/2;
sw_boss_x = W - sw_recess - sw_panel_t;  // inner face of the switch boss
sw_boss_y = sw_pk[0]/2 + 1.2;

// 4 corner posts: top screws from above, bezel screws from below
posts = [
    [wall + 1.5,           wall + 0.5],
    [ch_x0 - post_r - 0.2, wall + 0.5],
    [wall + 1.5,           L - wall - 0.5],
    [W - wall - 1.5,       L - wall - 0.5] ];

// side bezel screws (from below only): mid-length on both long edges
side_posts = [[side_x, L/2], [W - side_x, L/2]];
side_boss_h = bz_pilot_len + 1.0;
module at_side() for (p = side_posts) translate([p[0], p[1], 0]) children();

// extra top-only screw posts [x, y, r]: inside corner of the L, and the left
// long wall in the gap between the cells and the board (the cells fill the rest)
xposts = [
    [chw_x0 + 0.4, ch_len + wall - 0.4, 2.6],
    [wall, (bay_y1 + board_yy)/2, min(2.4, (board_yy - bay_y1)/2 - 0.1)] ];
module at_xposts(grow = 0) for (p = xposts) translate([p[0], p[1], 0]) children();

function bh(h) = board_flip ? [board_l - h[0], board_w - h[1]] : h;

echo(str("Outer size  W x L = ", W, " x ", L, " mm"));
echo(str("Bezel ", bz_t, " + tray ", tray_h, " + top ", top_t, " = ", bz_t + tray_h + top_t, " mm thick"));
echo(str("Antenna channel ", ch_w, " x ", ch_len, " mm; radiating part sticks out ",
         ant_len - ch_len, " mm past the top"));
echo(str("Extra top posts ", xposts));
echo(str("Side bezel screws (M1.5 pan head) ", side_posts));
echo(str("Switch recess ", sw_recess, " deep, centred y = ", sw_y,
         "; body reaches x = ", sw_boss_x - sw_body, " (cells end at ", cell_x[1] + cell_d/2, ")"));

// ---------------- helpers ----------------
module rrect(w, l, r) translate([r, r]) offset(r = r) square([w - 2*r, l - 2*r]);
module at_posts() for (p = posts) translate([p[0], p[1], 0]) children();
// rounded rectangle in the y-z plane, extruded along +x from x = 0
module yz_rrect(wy, hz, r, depth)
    rotate([0, 90, 0]) linear_extrude(depth) offset(r = r) square([hz - 2*r, wy - 2*r], center = true);

// interior outline (2D): rectangle minus the antenna channel + its walls
module interior2d() difference() {
    translate([wall, wall]) square([W - 2*wall, L - 2*wall]);
    translate([chw_x0, -1]) square([W, ch_len + wall + 1]);
}
// outer outline of the tray and top (2D): rounded rectangle minus the open channel
module tray2d() difference() {
    rrect(W, L, corner_r);
    translate([ch_x0, -1]) square([ch_w + 1, ch_len + 1]);
}
// switch boss footprint (2D) - also cut from the top's tongue
module sw_boss2d() if (sw_enable)
    translate([sw_boss_x, sw_y - sw_boss_y]) square([W - wall - sw_boss_x + eps, 2*sw_boss_y]);

// ---------------- tray ----------------
module term_cuts(cx, y_back, dir) {
    // slot for the plate (open at top), window in the lips, tab notch below
    yb = dir > 0 ? y_back : y_back - term_slot;
    translate([cx - term_w/2, yb, slot_z0]) cube([term_w, term_slot, 50]);
    yl = dir > 0 ? y_back + term_slot - eps : y_back - slot_total - eps;
    translate([cx - term_window/2, yl, slot_z0]) cube([term_window, term_lip + 2*eps, 50]);
    translate([cx - 1.5, yl, slot_z0 - 1]) cube([3, term_lip + 2*eps, 1 + eps]);
}

module tray() {
    difference() {
        union() {
            // shell
            difference() {
                linear_extrude(tray_h) tray2d();
                translate([0, 0, floor_t]) linear_extrude(tray_h) interior2d();
            }
            // solid top zone + top terminal holders
            translate([wall - eps, wall - eps, 0]) cube([chw_x0 - wall + 2*eps, top_gap + slot_total, block_h]);
            // bottom terminal holders + divider
            translate([wall - eps, bay_y1, 0]) cube([bay_right - wall + 1.5, slot_total + eps, block_h]);
            translate([wall - eps, div_y0, 0]) cube([W - 2*wall + 2*eps, div_t, block_h]);
            // corner posts, full height, clipped to the outer shape
            intersection() {
                union() {
                    at_posts() cylinder(r = post_r, h = tray_h);
                    for (p = xposts) translate([p[0], p[1], 0]) cylinder(r = p[2], h = tray_h);
                    at_side() cylinder(r = side_boss_r, h = side_boss_h);
                }
                linear_extrude(tray_h) tray2d();
            }
            // cradle ribs
            for (f = rib_pos)
                translate([cell_x0, bay_y0 + f*bay_len - 1, 0])
                difference() {
                    cube([bay_right - cell_x0, 2, cell_z - 2]);
                    for (cx = cell_x) translate([cx - cell_x0, -1, cell_z])
                        rotate([-90, 0, 0]) cylinder(d = cradle_d, h = 4);
                }
            // board standoffs
            for (h = board_holes) translate([board_x + bh(h)[0], board_yy + bh(h)[1], 0])
                cylinder(d = standoff_d, h = floor_t + standoff_h);
            // switch boss
            linear_extrude(tray_h) sw_boss2d();
        }
        // terminal slots
        for (cx = cell_x) {
            term_cuts(cx, top_y1, +1);
            term_cuts(cx, div_y0, -1);
        }
        // cells must not hit the blocks (concentric with the cells, never below the floor)
        intersection() {
            for (cx = cell_x) translate([cx, bay_y0, cell_z]) rotate([-90, 0, 0])
                cylinder(d = cradle_d, h = bay_len);
            translate([0, 0, floor_t]) cube([W, L, tray_h]);
        }
        // pilots: top screws from above, bezel screws from below
        at_posts() {
            translate([0, 0, tray_h - insert_depth]) cylinder(d = insert_d, h = insert_depth + 1);
            translate([0, 0, -1]) cylinder(d = bz_pilot_d, h = bz_pilot_len + 1);
        }
        at_xposts() translate([0, 0, tray_h - insert_depth]) cylinder(d = insert_d, h = insert_depth + 1);
        at_side() translate([0, 0, -1]) cylinder(d = side_pilot_d, h = bz_pilot_len + 1);
        // board screw pilots
        for (h = board_holes) translate([board_x + bh(h)[0], board_yy + bh(h)[1], 1])
            cylinder(d = standoff_hole, h = floor_t + standoff_h);
        // solar lead slot at the panel centre + wire groove to beside the cells
        translate([W/2 - lead_slot[0]/2, L/2 - lead_slot[1]/2, -1])
            cube([lead_slot[0], lead_slot[1], floor_t + 2]);
        translate([W/2, L/2 - lead_groove/2, -1])
            cube([bay_right + 2 - W/2, lead_groove, floor_t + 2]);
        // SMA bulkhead through the channel end wall
        translate([sma_x, ch_len - 1, sma_z]) rotate([-90, 0, 0])
            intersection() {
                cylinder(d = sma_hole_d, h = wall + 2);
                if (sma_flat > 0)
                    translate([-sma_hole_d/2, -sma_flat/2, 0]) cube([sma_hole_d, sma_flat, wall + 2]);
            }
        usb_cut();
        switch_cut();
    }
}

module usb_cut() {
    z  = floor_t + standoff_h + usb_z_on_board;
    yc = board_yy + (board_flip ? board_w - usb_y_on_board : usb_y_on_board);
    if (usb_enable)
        translate([board_flip ? W - wall - 1 : -1, yc, z])
            rotate([0, 90, 0]) linear_extrude(wall + 2)
                offset(r = 1.5) square([usb_h - 3, usb_w - 3], center = true);
}

module switch_cut() if (sw_enable) {
    // recess for bezel + rocker, then the snap-in panel cutout
    translate([W - sw_recess, sw_y, sw_zc]) yz_rrect(sw_pk[0], sw_pk[1], 1.0, sw_recess + 1);
    translate([sw_boss_x - 1, sw_y, sw_zc]) yz_rrect(sw_cut_w, sw_cut_l, 0.3, sw_panel_t + 2);
}

// ---------------- top (assembled: sits on the tray, z = 0 at the tray rim) ----------------
module top() {
    difference() {
        union() {
            linear_extrude(top_t) tray2d();
            translate([0, 0, -tongue_h])
            linear_extrude(tongue_h + eps) difference() {
                offset(delta = -tongue_clear) interior2d();
                offset(delta = -(tongue_clear + tongue_t)) interior2d();
                for (p = posts) translate(p) circle(r = post_r + 0.4);
                for (p = xposts) translate([p[0], p[1]]) circle(r = p[2] + 0.4);
                offset(delta = 0.4) sw_boss2d();
            }
        }
        at_posts() translate([0, 0, -1]) cylinder(d = top_screw_d, h = top_t + 2);
        at_xposts() translate([0, 0, -1]) cylinder(d = top_screw_d, h = top_t + 2);
    }
}

// top flipped outer-face-down for printing. A rotation, not a mirror, so the L
// still matches the tray once the printed part is turned over.
module top_print() translate([0, L, top_t]) rotate([180, 0, 0]) top();

// ---------------- bezel (assembled: z = 0 at the tray bottom, front face at -bz_t) ----------------
module bezel() {
    pocket = panel_t + tape_t;
    translate([0, 0, -bz_t]) difference() {
        linear_extrude(bz_t) rrect(W, L, corner_r);
        // panel pocket, open towards the tray
        translate([(W - panel_w)/2 - panel_clear, (L - panel_l)/2 - panel_clear, bezel_lip])
            cube([panel_w + 2*panel_clear, panel_l + 2*panel_clear, pocket + 1]);
        // window in the front lip
        translate([(W - panel_w)/2 + bezel_overlap, (L - panel_l)/2 + bezel_overlap, -1])
            cube([panel_w - 2*bezel_overlap, panel_l - 2*bezel_overlap, bz_t + 2]);
        // countersunk M2 screws
        at_posts() {
            translate([0, 0, -1]) cylinder(d = bz_screw_d, h = bz_t + 2);
            translate([0, 0, -eps]) cylinder(d1 = bz_head_d, d2 = bz_screw_d, h = (bz_head_d - bz_screw_d)/2);
        }
        // M1.5 pan-head screws on the long edges, heads recessed
        at_side() {
            translate([0, 0, -1]) cylinder(d = side_screw_d, h = bz_t + 2);
            translate([0, 0, -1]) cylinder(d = side_head_d, h = side_head_t + 1);
        }
    }
}

// ---------------- component envelopes (assembly view and checks) ----------------
module rak_placed() {
    translate([board_x, board_yy, floor_t + standoff_h])
        if (board_flip) translate([board_l, board_w, 0]) rotate([0, 0, 180]) children();
        else children();
}
module cells_env() for (cx = cell_x)
    translate([cx, bay_y0 + (bay_len - 65.2)/2, cell_z + 0.02]) rotate([-90, 0, 0]) cylinder(d = cell_d, h = 65.2);
module antenna_env(full = false) translate([sma_x, ch_len - 0.01, sma_z]) rotate([90, 0, 0]) {
    cylinder(d = ant_base_d, h = ant_base_len);
    if (full) cylinder(d = 9, h = ant_len);
}
module sma_env() translate([sma_x, ch_len + wall + 0.01, sma_z]) rotate([-90, 0, 0]) {
    cylinder(d = 9.3, h = 2.5, $fn = 6);
    cylinder(d = 6.5, h = sma_inside);
}
module switch_env() if (sw_enable) {
    translate([W - sw_recess + 0.01, sw_y, sw_zc]) yz_rrect(sw_bezel_w, sw_bezel_l, 0.8, sw_bezel_t);
    translate([W - sw_recess + sw_bezel_t, sw_y, sw_zc]) yz_rrect(sw_bezel_w - 2, sw_bezel_l - 2, 0.8, sw_rocker);
    translate([sw_boss_x - sw_body, sw_y, sw_zc]) yz_rrect(sw_cut_w - 0.4, sw_cut_l - 0.4, 0.3, sw_body + sw_panel_t);
}
module panel_env()
    translate([(W - panel_w)/2, (L - panel_l)/2, -panel_t - tape_t]) cube([panel_w, panel_l, panel_t]);

module components() {
    rak_placed() rak_stack_envelope();
    cells_env(); antenna_env(); sma_env(); switch_env(); panel_env();
}

module assembly() {
    color("DimGray") bezel();
    color("MidnightBlue") panel_env();
    color("SlateGray", 0.5) tray();
    if (show_rak) color("ForestGreen") rak_placed() rak_stack_envelope();
    color("RoyalBlue") cells_env();
    color("Silver") { antenna_env(true); sma_env(); }
    color("Black") switch_env();
    color("LightSlateGray", 0.8) translate([0, 0, tray_h]) top();
}

module print_layout() {
    translate([0, 0, bz_t]) bezel();
    translate([W + 10, 0, 0]) tray();
    translate([2*(W + 10), 0, 0]) top_print();
}

if (part == "assembly") assembly();
if (part == "print")    print_layout();
if (part == "tray")     tray();
if (part == "top")      top_print();
if (part == "bezel")    translate([0, 0, bz_t]) bezel();
if (part == "check_parts")
    intersection() {
        union() { bezel(); tray(); translate([0, 0, tray_h]) top(); }
        components();
    }
