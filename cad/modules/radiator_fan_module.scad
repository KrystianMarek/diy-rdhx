// Complete Automotive Radiator + Droplet-Eliminator Demister Mesh + Factory Shroud + Brushless PWM Puller Fan
include <../params.scad>

module demister_mesh_assembly(cw = core_w, ch = core_h, dd = demister_d) {
  // 1.5 mm AISI 304 stainless steel retaining frame
  color([0.78, 0.82, 0.86]) {
    difference() {
      translate([-cw/2 - 8, 0, -ch/2 - 8])
        cube([cw + 16, dd, ch + 16]);
      translate([-cw/2 + 4, -2, -ch/2 + 4])
        cube([cw - 8, dd + 4, ch - 8]);
    }
  }
  // Droplet-eliminator knitted SS304 / PPI 20 demister mesh screen (visible teal-silver weave)
  color([0.24, 0.68, 0.66, 0.78]) {
    translate([-cw/2 + 4, 2, -ch/2 + 4])
      cube([cw - 8, dd - 4, ch - 8]);
  }
  // Fine horizontal & vertical weave ribs for clear visual legibility in CAD renders
  color([0.14, 0.45, 0.46]) {
    n_h = floor(ch / 26);
    for (i = [1 : n_h - 1]) {
      translate([-cw/2 + 4, 1.2, -ch/2 + i * (ch / n_h) - 1])
        cube([cw - 8, dd - 2.4, 2]);
    }
    n_v = floor(cw / 26);
    for (j = [1 : n_v - 1]) {
      translate([-cw/2 + j * (cw / n_v) - 1, 1.2, -ch/2 + 4])
        cube([2, dd - 2.4, ch - 8]);
    }
  }
}

module radiator_fan_module(
  cw = core_w,
  ch = core_h,
  cd = core_d,
  tw = tank_w,
  td = tank_d,
  dd = demister_d,
  sd = shroud_d,
  fd = fan_d,
  exploded_internal = false
) {
  mw = cw + 2 * tw;
  mh = ch + 15;
  demister_offset = exploded_internal ? 55 : 0;
  shroud_offset   = exploded_internal ? 120 : 0;

  // 1. Aluminum finned core (origin at center X, center Z, front face at Y=0)
  color([0.74, 0.77, 0.80]) {
    translate([-cw/2, 0, -ch/2])
      cube([cw, cd, ch]);
  }
  color([0.60, 0.63, 0.66]) {
    n_tubes = floor(ch / 22);
    for (i = [1 : n_tubes - 1]) {
      tz = -ch/2 + i * (ch / n_tubes);
      translate([-cw/2 + 2, -0.6, tz - 1.5])
        cube([cw - 4, cd + 1.2, 3]);
    }
  }
  color([0.68, 0.70, 0.73]) {
    translate([-cw/2, -2, ch/2]) cube([cw, cd + 4, 7.5]);
    translate([-cw/2, -2, -ch/2 - 7.5]) cube([cw, cd + 4, 7.5]);
  }

  // 2. PA66-GF30 plastic end tanks (left and right)
  color([0.16, 0.17, 0.19]) {
    translate([-cw/2 - tw, -(td - cd)/2, -mh/2]) cube([tw, td, mh]);
    translate([cw/2, -(td - cd)/2, -mh/2]) cube([tw, td, mh]);

    // Rearward-facing 32 mm coolant hose spigots
    translate([-cw/2 - tw/2, cd + (td - cd)/2 - 2, -mh/2 + 55])
      rotate([-90, 0, 0]) cylinder(h = 46, d = hose_od, $fn = 24);
    translate([cw/2 + tw/2, cd + (td - cd)/2 - 2, mh/2 - 55])
      rotate([-90, 0, 0]) cylinder(h = 46, d = hose_od, $fn = 24);

    // 4 mounting ears
    for (sx = [-1, 1], sz = [-1, 1]) {
      translate([sx * (mw/2 - 10), cd/2, sz * (mh/2 - 25)])
        cube([24, 8, 22], center = true);
    }
  }

  // 3. Removable droplet-eliminator / demister mesh directly behind core
  translate([0, cd + 1 + demister_offset, 0])
    demister_mesh_assembly(cw = cw, ch = ch, dd = dd);

  // 4. Factory moulded puller fan shroud + brushless PWM fan behind demister
  translate([0, cd + dd + 2 + shroud_offset, 0]) {
    color([0.18, 0.19, 0.21]) {
      difference() {
        union() {
          hull() {
            translate([-cw/2 - 4, 0, -ch/2 - 4]) cube([cw + 8, 6, ch + 8]);
            translate([-cw/2 + 12, sd - 12, -ch/2 + 12]) cube([cw - 24, 12, ch - 24]);
          }
          translate([0, sd - 20, 0])
            rotate([-90, 0, 0]) cylinder(h = 26, d = fd + 18, $fn = 48);
        }
        translate([0, -2, 0])
          rotate([-90, 0, 0]) cylinder(h = sd + 20, d = fd + 4, $fn = 48);
      }
      for (a = [45, 135, 225, 315]) {
        translate([0, sd + 2, 0])
          rotate([0, a, 0])
            translate([0, 0, fan_hub_d/2 - 5])
              cube([10, 6, (fd - fan_hub_d)/2 + 12], center = true);
      }
    }

    // Brushless PWM motor hub + integrated PWM controller heatsink
    color([0.24, 0.27, 0.31]) {
      translate([0, sd - 10, 0])
        rotate([-90, 0, 0]) cylinder(h = fan_motor_d, d = fan_hub_d, $fn = 36);
    }
    color([0.52, 0.55, 0.59]) {
      translate([cw/2 - 45, sd - 8, -ch/2 + 38])
        cube([56, 22, 42], center = true);
    }

    // 7-blade axial puller fan impeller
    color([0.28, 0.31, 0.35]) {
      for (i = [0 : 6]) {
        a = i * (360 / 7);
        translate([0, sd - 4, 0])
          rotate([0, a, 0])
            rotate([0, 0, 22])
              translate([0, 0, fan_hub_d/2 + (fd/2 - fan_hub_d/2)/2 - 2])
                cube([34, 4, (fd - fan_hub_d)/2 - 4], center = true);
      }
      translate([0, sd - 6, 0])
        rotate([-90, 0, 0])
          difference() {
            cylinder(h = 10, d = fd - 2, $fn = 48);
            translate([0, 0, -1]) cylinder(h = 12, d = fd - 10, $fn = 48);
          }
    }
  }
}
