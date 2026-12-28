// Full Parametric 42U DIY RDHx 3D Assembly (with Sub-Dew-Point Demister Mesh, Sloped Gutters & Insulated Manifolds)
include <params.scad>
use <modules/radiator_fan_module.scad>
use <modules/frame_parts.scad>

module ghost_42u_rack() {
  color([0.45, 0.52, 0.60, 0.14]) {
    translate([-rack_width/2, -rack_depth_ghost, 0]) cube([8, rack_depth_ghost, rack_height]);
    translate([rack_width/2 - 8, -rack_depth_ghost, 0]) cube([8, rack_depth_ghost, rack_height]);
    translate([-rack_width/2, -rack_depth_ghost, rack_height - 10]) cube([rack_width, rack_depth_ghost, 10]);
    translate([-rack_width/2, -rack_depth_ghost, 0]) cube([rack_width, rack_depth_ghost, 15]);
  }
  color([0.30, 0.35, 0.42, 0.55]) {
    translate([-rack_width/2, -rack_post_w, 0]) cube([rack_post_w, rack_post_w, rack_height]);
    translate([rack_width/2 - rack_post_w, -rack_post_w, 0]) cube([rack_post_w, rack_post_w, rack_height]);
    translate([-rack_width/2, -rack_post_w, rack_height - 65]) cube([rack_width, rack_post_w, 65]);
    translate([-rack_width/2, -rack_post_w, 0]) cube([rack_width, rack_post_w, 65]);
  }
  color([0.35, 0.40, 0.48, 0.22]) {
    for (u = [4, 10, 16, 22, 28, 34]) {
      translate([-224, -rack_depth_ghost + 80, 75 + u * 44.45])
        cube([448, 720, 4 * 44.45 - 6]);
    }
  }
}

module epdm_gasket() {
  color([0.08, 0.08, 0.09]) {
    translate([-door_width/2 + 6, -epdm_t, base_z]) cube([20, epdm_t, door_height]);
    translate([door_width/2 - 26, -epdm_t, base_z]) cube([20, epdm_t, door_height]);
    translate([-door_width/2 + 6, -epdm_t, base_z + door_height - 20]) cube([door_width - 12, epdm_t, 20]);
    translate([-door_width/2 + 6, -epdm_t, base_z]) cube([door_width - 12, epdm_t, 20]);
  }
}

// Vertical condensate drain downcomer collecting runoff from all sloped horizontal gutters into bottom pan
module condensate_downcomer() {
  top_gutter_z = stack_start_z + (module_count - 1) * (mod_h + mod_gap) + 6;
  dc_h = top_gutter_z - (base_z + 10);
  color([0.14, 0.72, 0.84]) {
    translate([drain_x, drain_y, base_z + 10])
      cylinder(h = dc_h, d = drain_od, $fn = 20);
  }
}

// Armaflex-insulated parallel vertical DN25 supply (blue bands) & return (red bands) manifolds
module hydronic_manifolds() {
  man_z0 = base_z + drip_tray_h + 15;
  man_h  = door_height - drip_tray_h - top_bay_h + 25;

  // Closed-cell elastomeric Armaflex insulation jackets (prevents exterior sweating below dew point!)
  color([0.14, 0.15, 0.17]) {
    translate([manifold_x_l, manifold_y, man_z0 + 25])
      cylinder(h = man_h - 50, d = insul_od, $fn = 24);
    translate([manifold_x_r, manifold_y, man_z0 + 25])
      cylinder(h = man_h - 50, d = insul_od, $fn = 24);
  }

  // Color-coded supply (blue) & return (red) ends & quick-disconnect stubs
  color([0.12, 0.42, 0.78]) {
    translate([manifold_x_l, manifold_y, man_z0]) cylinder(h = 30, d = pipe_od, $fn = 24);
    translate([manifold_x_l, manifold_y, man_z0 + man_h - 30]) cylinder(h = 30, d = pipe_od, $fn = 24);
    translate([manifold_x_l, manifold_y, man_z0]) rotate([-90, 0, 0]) cylinder(h = 60, d = pipe_od, $fn = 20);
  }
  color([0.78, 0.20, 0.16]) {
    translate([manifold_x_r, manifold_y, man_z0]) cylinder(h = 30, d = pipe_od, $fn = 24);
    translate([manifold_x_r, manifold_y, man_z0 + man_h - 30]) cylinder(h = 30, d = pipe_od, $fn = 24);
    translate([manifold_x_r, manifold_y, man_z0]) rotate([-90, 0, 0]) cylinder(h = 60, d = pipe_od, $fn = 20);
  }

  // Brass automatic air-bleed valves & bottom drain stubs
  color([0.82, 0.68, 0.22]) {
    translate([manifold_x_l, manifold_y, man_z0 + man_h]) cylinder(h = 34, d = 24, $fn = 20);
    translate([manifold_x_r, manifold_y, man_z0 + man_h]) cylinder(h = 34, d = 24, $fn = 20);
    translate([manifold_x_l, manifold_y, man_z0 - 22]) cylinder(h = 22, d = 22, $fn = 16);
    translate([manifold_x_r, manifold_y, man_z0 - 22]) cylinder(h = 22, d = 22, $fn = 16);
  }

  // Insulated EPDM branch coolant hoses
  color([0.16, 0.17, 0.19]) {
    for (m = [0 : module_count - 1]) {
      cz = stack_start_z + m * (mod_h + mod_gap) + mod_h / 2;
      spigot_y = plenum_depth + core_d + (tank_d - core_d)/2 + 40;
      hull() {
        translate([-core_w/2 - tank_w/2, spigot_y, cz - mod_h/2 + 55]) sphere(d = hose_od * 0.9, $fn = 16);
        translate([manifold_x_l, manifold_y, cz - mod_h/2 + 55]) sphere(d = hose_od * 0.9, $fn = 16);
      }
      hull() {
        translate([core_w/2 + tank_w/2, spigot_y, cz + mod_h/2 - 55]) sphere(d = hose_od * 0.9, $fn = 16);
        translate([manifold_x_r, manifold_y, cz + mod_h/2 - 55]) sphere(d = hose_od * 0.9, $fn = 16);
      }
    }
  }
}

module electronics_bay() {
  ez = base_z + door_height - top_bay_h + sheet_t + 4;
  color([0.78, 0.80, 0.82]) {
    translate([-135, 70, ez]) cube([215, 115, 34]);
  }
  color([0.16, 0.48, 0.36]) {
    translate([105, 85, ez]) cube([110, 85, 42]);
  }
}

module rack_latches() {
  color([0.82, 0.56, 0.14]) {
    for (sx = [-1, 1], lz = [350, 1050, 1750]) {
      translate([sx * (door_width/2 + 4), -12, lz])
        cube([12, 75, 32], center = true);
    }
  }
}

module rdhx_42u_assembly() {
  if (show_ghost_rack) {
    ghost_42u_rack();
  }

  caster_base_3d();
  side_rail_3d(-1);
  side_rail_3d(1);
  drip_tray_3d();
  top_header_3d();
  epdm_gasket();
  rack_latches();
  condensate_downcomer();

  for (m = [0 : module_count - 1]) {
    cz = stack_start_z + m * (mod_h + mod_gap) + mod_h / 2;
    ex = exploded ? explode_dist : 0;

    // Laser-cut baffle plate
    translate([0, plenum_depth + baffle_t, cz])
      module_baffle_3d();

    // Sloped horizontal AISI 304 condensate gutter directly beneath each radiator + demister
    translate([0, plenum_depth + (core_d + demister_d)/2, cz - mod_h/2 - gutter_h - 1])
      condensate_gutter_3d();

    // Complete radiator + demister mesh + factory shroud + brushless PWM puller fan
    translate([0, plenum_depth + ex, cz])
      radiator_fan_module(exploded_internal = exploded);
  }

  translate([0, exploded ? explode_dist * 1.65 : 0, 0])
    hydronic_manifolds();
  electronics_bay();
}

rdhx_42u_assembly();
