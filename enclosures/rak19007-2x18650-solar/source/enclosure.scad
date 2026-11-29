// RAK WisBlock (RAK19007 + RAK4631) - 2x 18650 - solar lid - side antenna channel
// MeshBuilds: enclosures/rak19007-2x18650-solar
//
// Parts (set `part`, or pass -D 'part="tray"' on the command line):
//   "assembly"  - everything stacked, with dummy cells/board/antenna/panel
//   "print"     - all printable parts laid out flat
//   "tray"      - main body: cells, board, antenna channel, USB     (PETG/ASA)
//   "lid"       - solar panel lid, printed top-face down             (PETG/ASA)
//   "plate"     - back mount plate with strap / MOLLE channels       (PETG/ASA)
//   "bezel"     - optional frame that captures the panel edges       (PETG/ASA)
//   "gasket"    - optional rim gasket                                (TPU)
//   "usb_plug"  - optional USB-C dust plug                           (TPU)
//
// Coordinates: x = width, y = length with y = 0 at the TOP (antenna) end,
// z = 0 at the bottom of the tray. All dimensions in mm.

part = "assembly";

/* [Shell] */
wall      = 2.4;
floor_t   = 2.0;
corner_r  = 3.0;

/* [18650 cells - terminal geometry from the 18650 battery holder v002] */
cell_d       = 18.6;
cradle_d     = 19.5;   // cradle arc diameter
cell_rib     = 1.0;    // space between the two cradles
bay_len      = 68.0;   // between the terminal lip faces (fits 65 mm cells + AAA terminals)
term_slot    = 1.2;    // slot thickness for the terminal plate
term_w       = 11.0;   // slot width
term_lip     = 1.0;    // lips in front of the plate
term_window  = 6.0;    // opening in the lips for the cell contact
term_contact = 4.45;   // contact centre above the slot bottom
top_gap      = 4.8;    // solid zone at the top end (holds the corner screw post)

/* [Antenna channel] */
ant_base_d   = 14.0;   // antenna base diameter
ant_base_len = 51.0;   // non-radiating base, kept inside the channel
ant_len      = 165.0;  // overall antenna length (assembly view only)
ch_clear     = 1.0;    // clearance each side of the base
ch_extra     = 2.0;    // extra channel length beyond the base
sma_hole_d   = 6.6;    // 1/4"-36 bulkhead thread
sma_flat     = 0;      // >0: D-flat width across, e.g. 5.8

/* [Board: RAK19007 + RAK4631] */
board_l      = 60.0;   // runs across the case
board_w      = 30.0;
board_t      = 1.6;
board_clear  = 0.8;
board_end_gap= 5.5;    // room for the bottom corner screw posts
board_flip   = false;  // rotate the board 180 deg (swaps which wall the USB faces)
// RAK19007 mounting holes, from the board corner [along 60, along 30]
board_holes  = [[3.81, 4.08], [3.81, 26.08], [55.81, 4.08], [57.81, 28.08]];
standoff_h   = 4.0;
standoff_d   = 5.0;
standoff_hole= 1.7;    // M2 self-tapping pilot (use 3.2 for M2 heat-set inserts)

/* [USB-C cutout] */
usb_wall     = "right"; // "right", "left" or "none"
usb_offset   = 0;       // shift along the wall from the board centre
usb_w        = 13.0;
usb_h        = 7.5;
usb_z_above_board = 1.6;

/* [Lid + solar panel] */
lid_t        = 2.0;
panel_w      = 60.0;
panel_l      = 110.0;
panel_t      = 2.5;
tape_t       = 0.5;
panel_hole   = 25.0;   // square opening under the panel centre for its leads
tongue_h     = 3.0;
tongue_t     = 1.2;
tongue_clear = 0.25;

/* [Case screws: M3 from the back into heat-set inserts in the lid] */
post_r       = 3.2;
boss_r       = 3.5;
screw_d      = 3.4;
insert_d     = 4.0;
insert_depth = 5.0;
boss_len     = 6.0;
head_d       = 6.0;
head_depth   = 3.0;

/* [Mount plate] */
plate_base     = 1.6;
channel_depth  = 3.6;
strap_w        = 26.0;
cross_channels = true;
cross_pos      = [0.29, 0.79];  // fraction of case length
molle_channel  = true;
molle_x        = 28.0;          // centre of the lengthwise channel (kept clear of screws)

/* [Bezel] */
bezel_overlap = 1.0;
bezel_top     = 0.8;
panel_clear   = 0.6;

$fn = 48;
eps = 0.01;

// ---------------- derived layout ----------------
ch_w   = ant_base_d + 2*ch_clear;
ch_len = ant_base_len + ch_extra;

cell_x0  = wall + 0.4;
cell_x   = [cell_x0 + cradle_d/2, cell_x0 + 1.5*cradle_d + cell_rib];
bay_right= cell_x0 + 2*cradle_d + cell_rib;

W = max(panel_w + 4, board_l + board_clear + 2*wall, bay_right + 0.4 + wall + ch_w);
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
L = max(board_y1 + board_end_gap + wall, panel_l + 4);

tray_h  = floor_t + cell_d + 1.0;
block_h = tray_h - tongue_h - 0.3;       // top of internal blocks, below the lid tongue
cell_z  = floor_t + cell_d/2;            // cells rest on the floor
slot_z0 = cell_z - term_contact;         // slot bottom

board_x  = wall + board_clear/2;
board_yy = board_y0 + board_clear/2;
board_top = floor_t + standoff_h + board_t;

sma_x = W - ch_w/2;
sma_z = tray_h/2;

post_h = tray_h - boss_len - 0.3;        // top of tray posts (absolute z)
posts = [
    [wall + 1.6,          wall + 1.6],          // top-left, in the solid top zone
    [ch_x0 - post_r - 0.2, wall + 1.6],         // top-right, beside the antenna channel
    [W - wall - 1.5,      div_y0 - post_r - 0.3], // right, past the SMA bulkhead
    [wall + 1.5,          L - wall - 1.5],      // bottom corners
    [W - wall - 1.5,      L - wall - 1.5] ];

function bh(h) = board_flip ? [board_l - h[0], board_w - h[1]] : h;

echo(str("Outer size  W x L = ", W, " x ", L, " mm"));
echo(str("Tray ", tray_h, " + lid ", lid_t, " + plate ", plate_base + channel_depth,
         " + panel ", tape_t + panel_t, " = ",
         tray_h + lid_t + plate_base + channel_depth + tape_t + panel_t, " mm thick"));
echo(str("Antenna channel ", ch_w, " x ", ch_len, " mm; radiating part sticks out ",
         ant_len - ant_base_len - (ch_len - ant_base_len), " mm past the top"));
echo(str("Case screw: plate ", plate_base + channel_depth - head_depth, " + tray ", post_h,
         " + gap 0.3 + 3..5 into insert -> M3x20 (M3x16 without the plate)"));

// ---------------- helpers ----------------
module rrect(w, l, r) translate([r, r]) offset(r = r) square([w - 2*r, l - 2*r]);
module at_posts() for (p = posts) translate([p[0], p[1], 0]) children();

// interior outline (2D): rectangle minus the antenna channel + its walls
module interior2d() difference() {
    translate([wall, wall]) square([W - 2*wall, L - 2*wall]);
    translate([chw_x0, -1]) square([W, ch_len + wall + 1]);
}
// outer outline of the tray (2D): rounded rectangle minus the open channel
module tray2d() difference() {
    rrect(W, L, corner_r);
    translate([ch_x0, -1]) square([ch_w + 1, ch_len + 1]);
}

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
            // screw posts
            at_posts() cylinder(r = post_r, h = post_h);
            // cradle ribs
            for (f = [0.2, 0.5, 0.8])
                translate([cell_x0, bay_y0 + f*bay_len - 1, 0])
                difference() {
                    cube([bay_right - cell_x0, 2, cell_z - 2]);
                    for (cx = cell_x) translate([cx - cell_x0, -1, cell_z + 0.5])
                        rotate([-90, 0, 0]) cylinder(d = cradle_d, h = 4);
                }
            // board standoffs
            for (h = board_holes) translate([board_x + bh(h)[0], board_yy + bh(h)[1], 0])
                cylinder(d = standoff_d, h = floor_t + standoff_h);
        }
        // terminal slots
        for (cx = cell_x) {
            term_cuts(cx, top_y1, +1);
            term_cuts(cx, div_y0, -1);
        }
        // cells must not hit the blocks
        for (cx = cell_x) translate([cx, bay_y0, cell_z + 0.5]) rotate([-90, 0, 0])
            cylinder(d = cradle_d, h = bay_len);
        // case screw holes, and room for the lid bosses above the posts
        at_posts() {
            translate([0, 0, -1]) cylinder(d = screw_d, h = tray_h + 2);
            translate([0, 0, post_h]) cylinder(r = boss_r + 0.4, h = tray_h);
        }
        // board screw pilots
        for (h = board_holes) translate([board_x + bh(h)[0], board_yy + bh(h)[1], 1])
            cylinder(d = standoff_hole, h = floor_t + standoff_h);
        // SMA bulkhead through the channel end wall
        translate([sma_x, ch_len - 1, sma_z]) rotate([-90, 0, 0])
            intersection() {
                cylinder(d = sma_hole_d, h = wall + 2);
                if (sma_flat > 0)
                    translate([-sma_hole_d/2, -sma_flat/2, 0]) cube([sma_hole_d, sma_flat, wall + 2]);
            }
        usb_cut();
    }
}

module usb_cut() {
    z  = board_top + usb_z_above_board;
    yc = board_yy + board_w/2 + usb_offset;
    if (usb_wall == "right" || usb_wall == "left")
        translate([usb_wall == "right" ? W - wall - 1 : -1, yc, z])
            rotate([0, 90, 0]) linear_extrude(wall + 2)
                offset(r = 1.5) square([usb_h - 3, usb_w - 3], center = true);
}

// ---------------- lid (assembled orientation: top face at z = lid_t) ----------------
module lid() {
    difference() {
        union() {
            linear_extrude(lid_t) rrect(W, L, corner_r);
            // alignment tongue inside the walls
            translate([0, 0, -tongue_h])
            difference() {
                linear_extrude(tongue_h + eps) difference() {
                    offset(delta = -tongue_clear) interior2d();
                    offset(delta = -(tongue_clear + tongue_t)) interior2d();
                }
                at_posts() translate([0, 0, -1]) cylinder(r = boss_r + 0.4, h = tongue_h + 2);
            }
            at_posts() translate([0, 0, -boss_len]) cylinder(r = boss_r, h = boss_len + eps);
        }
        at_posts() translate([0, 0, -boss_len - 1]) cylinder(d = insert_d, h = insert_depth + 1);
        // square opening for the panel leads, centred under the panel
        translate([W/2 - panel_hole/2, L/2 - panel_hole/2, -1]) cube([panel_hole, panel_hole, lid_t + 2]);
    }
}

// ---------------- mount plate (z = 0 faces the backpack) ----------------
module plate() {
    pt = plate_base + channel_depth;
    difference() {
        linear_extrude(pt) rrect(W, L, corner_r);
        if (cross_channels) for (f = cross_pos)
            translate([-1, f*L - strap_w/2, plate_base]) cube([W + 2, strap_w, pt]);
        if (molle_channel)
            translate([molle_x - strap_w/2, -1, plate_base]) cube([strap_w, L + 2, pt]);
        at_posts() {
            translate([0, 0, -1]) cylinder(d = screw_d, h = pt + 2);
            translate([0, 0, -1]) cylinder(d = head_d, h = head_depth + 1);
        }
    }
}

// ---------------- bezel (assembled: sits on the lid, z = 0) ----------------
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

module gasket() linear_extrude(1.0) difference() { tray2d(); interior2d(); }

module usb_plug() {
    translate([-(usb_w + 4)/2, -(usb_h + 4)/2, 0]) cube([usb_w + 4, usb_h + 4, 1.2]);
    translate([0, 0, 1.2 - eps]) linear_extrude(wall + 0.8)
        offset(r = 1.3) square([usb_w - 3 - 0.4, usb_h - 3 - 0.4], center = true);
}

// ---------------- dummies for the assembly view ----------------
module dummies() {
    color("RoyalBlue") for (cx = cell_x)
        translate([cx, bay_y0 + 1, cell_z]) rotate([-90, 0, 0]) cylinder(d = cell_d, h = 65);
    color("ForestGreen") translate([board_x, board_yy, floor_t + standoff_h])
        difference() {
            cube([board_l, board_w, board_t]);
            for (h = board_holes) translate([bh(h)[0], bh(h)[1], -1]) cylinder(d = 2.2, h = 5);
        }
    color("DimGray") translate([board_x + 6, board_yy + 4, board_top]) cube([24, 22, 4]);
    // antenna: base inside the channel, whip out past the top
    color("Silver") translate([sma_x, ch_len, sma_z]) rotate([90, 0, 0]) {
        cylinder(d = ant_base_d, h = ant_base_len);
        cylinder(d = 9, h = ant_len);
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
            translate([0, 0, lid_t]) color("MidnightBlue")
                translate([(W - panel_w)/2, (L - panel_l)/2, tape_t]) cube([panel_w, panel_l, panel_t]);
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
