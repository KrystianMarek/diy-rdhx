// Visual 2D sheet-metal layout preview (zero overlap, 3 material zones)
include <params.scad>
use <modules/frame_parts.scad>

// Sheet 1: 2500 x 1250 mm (1.5 / 2.0 mm DC01/S235 powder-coated steel)
color([0.45, 0.48, 0.52])
  linear_extrude(height = 1)
    difference() {
      square([2500, 1250]);
      translate([6, 6]) square([2488, 1238]);
    }

// Sheet 2: 520 x 1250 mm (3.0 mm steel caster base + 2.0 mm toggle-latch brackets)
color([0.55, 0.45, 0.58])
  translate([2580, 0, 0])
    linear_extrude(height = 1)
      difference() {
        square([520, 1250]);
        translate([6, 6]) square([508, 1238]);
      }

// Sheet 3: 1120 x 1250 mm (1.5 mm AISI 304 stainless: 4x condensate gutters + 4x demister retaining frames)
color([0.20, 0.62, 0.66])
  translate([3180, 0, 0])
    linear_extrude(height = 1)
      difference() {
        square([1120, 1250]);
        translate([6, 6]) square([1108, 1238]);
      }

// Sheet 1 parts: 2x Side Rails
color([0.16, 0.38, 0.64]) {
  translate([25, 25, 0])
    linear_extrude(height = 3)
      rotate([0, 0, -90]) translate([-(door_depth + 2*flange_w), 0]) side_rail_2d();
  translate([25, 395, 0])
    linear_extrude(height = 3)
      rotate([0, 0, -90]) translate([-(door_depth + 2*flange_w), 0]) side_rail_2d();
}

// Sheet 1 parts: 4x Module Baffle Plates
color([0.16, 0.58, 0.42]) {
  for (i = [0 : module_count - 1]) {
    translate([320 + i * (door_width + 18), 1005, 0])
      linear_extrude(height = 3) module_baffle_2d();
  }
}

// Sheet 1 parts: 2x Top Header / Bottom Collector Pan
color([0.78, 0.48, 0.16]) {
  translate([2085, 360, 0])
    linear_extrude(height = 3) rotate([0, 0, 90]) top_bottom_header_2d();
  translate([2365, 360, 0])
    linear_extrude(height = 3) rotate([0, 0, 90]) top_bottom_header_2d();
}

// Sheet 2 parts: Caster Base + 6x Toggle-Latch Brackets
color([0.52, 0.24, 0.58]) {
  translate([2840, 860, 0])
    linear_extrude(height = 3) rotate([0, 0, 90]) caster_base_2d();
}
color([0.78, 0.24, 0.24]) {
  for (i = [0 : 5]) {
    translate([2715 + (i % 2) * 140, 140 + floor(i / 2) * 95, 0])
      linear_extrude(height = 3) rack_latch_bracket_2d();
  }
}

// Sheet 3 parts (AISI 304 stainless): 4x Demister Retaining Frames (2x2 grid) + 4x Sloped Condensate Gutters
color([0.16, 0.68, 0.66]) {
  for (i = [0 : module_count - 1]) {
    col = i % 2;
    row = floor(i / 2);
    translate([3455 + col * (core_w + 60), 995 - row * (core_h + 46), 0])
      linear_extrude(height = 3) demister_frame_2d();
  }
}
color([0.12, 0.52, 0.72]) {
  for (i = [0 : module_count - 1]) {
    col = i % 2;
    row = floor(i / 2);
    translate([3465 + col * (core_w + 95), 210 - row * 120, 0])
      linear_extrude(height = 3) condensate_gutter_2d();
  }
}
