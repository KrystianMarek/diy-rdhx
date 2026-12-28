// Sheet-metal 2D DXF flat patterns & 3D formed parts (incl. stainless condensate gutters & demister frames)
include <../params.scad>

// --- PART 1: Main Side Rail (Left / Right, 2.0 mm steel) ---
module side_rail_2d() {
  flat_w = door_depth + 2 * flange_w;
  difference() {
    square([flat_w, door_height]);

    n_holes = floor((door_height - 80) / bolt_pitch);
    for (i = [0 : n_holes]) {
      hz = 40 + i * ((door_height - 80) / n_holes);
      translate([flange_w / 2, hz]) circle(d = m6_hole_d, $fn = 16);
      translate([flat_w - flange_w / 2, hz]) circle(d = m6_hole_d, $fn = 16);
    }

    for (m = [0 : module_count - 1]) {
      cz = (stack_start_z - base_z) + m * (mod_h + mod_gap) + mod_h / 2;
      for (dz = [-mod_h/2 + 30, 0, mod_h/2 - 30]) {
        translate([flange_w + plenum_depth - 6, cz + dz])
          circle(d = rivnut_d, $fn = 16);
      }
      // Condensate gutter mounting tab holes
      translate([flange_w + plenum_depth + core_d/2, cz - mod_h/2 - gutter_h/2])
        circle(d = m6_hole_d, $fn = 16);
      // Manifold clamp mounting holes
      translate([flange_w + manifold_y, cz])
        circle(d = m6_hole_d, $fn = 16);
    }

    // Top sealed electronics bay cable grommet
    translate([flange_w + door_depth / 2, door_height - top_bay_h / 2])
      circle(d = 32, $fn = 24);
  }
}

module side_rail_3d(side = -1) {
  color([0.22, 0.25, 0.29]) {
    if (side < 0) {
      translate([-door_width/2, 0, base_z]) cube([sheet_t, door_depth, door_height]);
      translate([-door_width/2, 0, base_z]) cube([flange_w, sheet_t, door_height]);
      translate([-door_width/2, door_depth - sheet_t, base_z]) cube([flange_w, sheet_t, door_height]);
    } else {
      translate([door_width/2 - sheet_t, 0, base_z]) cube([sheet_t, door_depth, door_height]);
      translate([door_width/2 - flange_w, 0, base_z]) cube([flange_w, sheet_t, door_height]);
      translate([door_width/2 - flange_w, door_depth - sheet_t, base_z]) cube([flange_w, sheet_t, door_height]);
    }
  }
}

// --- PART 2: Radiator+Fan Module Cassette Baffle Plate (1.5 mm steel) ---
module module_baffle_2d() {
  bw = door_width - 2 * sheet_t - 4;
  bh = mod_h + mod_gap - 2;
  difference() {
    square([bw, bh], center = true);
    square([core_w - 8, core_h - 8], center = true);
    for (sx = [-1, 1], sz = [-1, 1]) {
      translate([sx * (mod_w/2 - 10), sz * (mod_h/2 - 25)])
        hull() {
          translate([-4, 0]) circle(d = m6_hole_d, $fn = 16);
          translate([ 4, 0]) circle(d = m6_hole_d, $fn = 16);
        }
    }
    for (sx = [-1, 1], sz = [-mod_h/2 + 30, 0, mod_h/2 - 30]) {
      translate([sx * (bw/2 - 12), sz]) circle(d = m6_hole_d, $fn = 16);
    }
  }
}

module module_baffle_3d() {
  color([0.33, 0.37, 0.42]) {
    rotate([90, 0, 0])
      linear_extrude(height = baffle_t)
        module_baffle_2d();
  }
}

// --- PART 3: Top Header / Bottom Condensate Collector Pan (2.0 mm steel / AISI 304) ---
module top_bottom_header_2d() {
  hw = door_width - 2 * sheet_t;
  hd = door_depth;
  difference() {
    square([hw, hd], center = true);
    for (sx = [-1, 1], py = [-hd/2 + 25, 0, hd/2 - 25]) {
      translate([sx * (hw/2 - 15), py]) circle(d = m6_hole_d, $fn = 16);
    }
    // Insulated DN25 manifold pass-through holes
    translate([manifold_x_l, manifold_y - hd/2]) circle(d = insul_od + 4, $fn = 24);
    translate([manifold_x_r, manifold_y - hd/2]) circle(d = insul_od + 4, $fn = 24);
    // Bottom condensate drain outlet barb + leak sensor port
    translate([drain_x, drain_y - hd/2]) circle(d = drain_od + 4, $fn = 20);
    translate([0, hd/2 - 45]) circle(d = 22, $fn = 20);
  }
}

module drip_tray_3d() {
  hw = door_width - 2 * sheet_t;
  color([0.62, 0.66, 0.70]) {
    // Sealed AISI 304 stainless bottom condensate collector pan
    translate([-hw/2, 0, base_z]) cube([hw, door_depth, sheet_t]);
    translate([-hw/2, 0, base_z]) cube([hw, sheet_t, drip_tray_h]);
    translate([-hw/2, door_depth - sheet_t, base_z]) cube([hw, sheet_t, drip_tray_h]);
    translate([-hw/2, 0, base_z]) cube([sheet_t, door_depth, drip_tray_h]);
    translate([hw/2 - sheet_t, 0, base_z]) cube([sheet_t, door_depth, drip_tray_h]);
  }
  // Brass 16 mm condensate drain outlet barb exiting rear of bottom collector pan
  color([0.84, 0.68, 0.22]) {
    translate([drain_x, door_depth - 2, base_z + 14])
      rotate([-90, 0, 0])
        cylinder(h = 40, d = 16, $fn = 20);
    translate([drain_x, door_depth + 34, base_z + 14])
      rotate([-90, 0, 0])
        cylinder(h = 6, d = 19, $fn = 20);
  }
}

module top_header_3d() {
  hw = door_width - 2 * sheet_t;
  color([0.22, 0.25, 0.29]) {
    translate([-hw/2, 0, base_z + door_height - sheet_t]) cube([hw, door_depth, sheet_t]);
    // Sealed moisture barrier shelf keeping 12 V PSU & ESP32 dry above wet zone
    translate([-hw/2, 0, base_z + door_height - top_bay_h]) cube([hw, door_depth, sheet_t]);
    translate([-hw/2, 0, base_z + door_height - top_bay_h]) cube([hw, sheet_t, top_bay_h]);
  }
}

// --- PART 4: Heavy-Duty Floor Caster Base Plate (3.0 mm steel) ---
module caster_base_2d() {
  bw = door_width + 40;
  bd = door_depth + 85;
  difference() {
    square([bw, bd], center = true);
    for (sx = [-1, 1], sy = [-1, 1]) {
      cx = sx * (bw/2 - 55);
      cy = sy * (bd/2 - 50);
      for (dx = [-26, 26], dy = [-20, 20]) {
        translate([cx + dx, cy + dy]) circle(d = 8.6, $fn = 16);
      }
    }
    square([bw - 220, bd - 180], center = true);
  }
}

module caster_wheel_3d() {
  color([0.55, 0.57, 0.60]) {
    translate([0, 0, caster_h - 4]) cube([76, 64, 4], center = true);
    translate([0, 0, caster_h - 18]) cylinder(h = 14, d = 34, $fn = 20);
    for (sx = [-1, 1]) {
      translate([sx * (caster_wheel_w/2 + 3), 6, caster_wheel_d/2 + 8])
        cube([4, 28, 36], center = true);
    }
  }
  color([0.15, 0.35, 0.65]) {
    translate([0, 8, caster_wheel_d/2])
      rotate([0, 90, 0])
        cylinder(h = caster_wheel_w, d = caster_wheel_d, center = true, $fn = 28);
  }
  color([0.75, 0.18, 0.18]) {
    translate([0, 28, caster_wheel_d/2 + 12])
      cube([20, 20, 5], center = true);
  }
}

module caster_base_3d() {
  bw = door_width + 40;
  bd = door_depth + 85;
  color([0.18, 0.20, 0.24]) {
    translate([0, door_depth/2 + 22, caster_h])
      linear_extrude(height = base_t)
        caster_base_2d();
  }
  for (sx = [-1, 1], sy = [-1, 1]) {
    cx = sx * (bw/2 - 55);
    cy = (door_depth/2 + 22) + sy * (bd/2 - 50);
    translate([cx, cy, 0])
      caster_wheel_3d();
  }
}

// --- PART 5: Rear Rack Toggle-Latch Alignment Bracket (2.0 mm steel) ---
module rack_latch_bracket_2d() {
  difference() {
    square([90, 45], center = true);
    for (dx = [-30, -10, 15, 32]) {
      translate([dx, 0]) circle(d = m6_hole_d, $fn = 16);
    }
  }
}

// --- PART 6: Sloped Horizontal Condensate Gutter (1.5 mm AISI 304 stainless steel) ---
// Flat pattern before U-channel bends (width = gutter_d + 2*gutter_h, length = core_w + 60)
module condensate_gutter_2d() {
  gl = core_w + 60;
  gw = gutter_d + 2 * gutter_h;
  difference() {
    square([gl, gw], center = true);
    // Corner bend relief notches
    for (sx = [-1, 1], sy = [-1, 1]) {
      translate([sx * (gl/2 - 6), sy * (gw/2 - gutter_h/2)])
        square([14, gutter_h + 2], center = true);
    }
    // Drain outlet hole at low (left) end connecting to vertical condensate downcomer
    translate([-gl/2 + 24, 0]) circle(d = 13, $fn = 20);
    // Mounting ear holes
    translate([-gl/2 + 12, gw/2 - 8]) circle(d = m6_hole_d, $fn = 16);
    translate([ gl/2 - 12, gw/2 - 8]) circle(d = m6_hole_d, $fn = 16);
  }
}

module condensate_gutter_3d() {
  gl = core_w + 60;
  // Bright brushed AISI 304 stainless steel U-trough sloped toward left downcomer
  rotate([0, -gutter_slope, 0]) {
    color([0.76, 0.82, 0.86]) {
      // Bottom trough floor
      translate([-gl/2, -gutter_d/2, 0]) cube([gl, gutter_d, gutter_t]);
      // Front & rear catchment walls
      translate([-gl/2, -gutter_d/2, 0]) cube([gl, gutter_t, gutter_h]);
      translate([-gl/2,  gutter_d/2 - gutter_t, 0]) cube([gl, gutter_t, gutter_h]);
      // Right sealed end cap
      translate([gl/2 - gutter_t, -gutter_d/2, 0]) cube([gutter_t, gutter_d, gutter_h]);
      // Left end cap with drain stub toward vertical downcomer
      translate([-gl/2, -gutter_d/2, 0]) cube([gutter_t, gutter_d, gutter_h]);
    }
    // Drain spout connecting gutter low end to vertical 16 mm condensate downcomer
    color([0.16, 0.72, 0.82]) {
      translate([-gl/2 - 18, 0, 7])
        rotate([0, 90, 0])
          cylinder(h = 24, d = 12, $fn = 16);
    }
  }
}

// --- PART 7: Removable Demister Mesh Retaining Frame (1.5 mm AISI 304 stainless steel) ---
module demister_frame_2d() {
  difference() {
    square([core_w + 16, core_h + 16], center = true);
    square([core_w - 8, core_h - 8], center = true);
    for (sx = [-1, 1], sz = [-1, 1]) {
      translate([sx * (core_w/2 + 2), sz * (core_h/2 - 20)])
        circle(d = m6_hole_d, $fn = 16);
    }
  }
}
