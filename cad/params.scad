// Parametric configuration for DIY 42U RDHx (Complete Automotive Radiator + Fan Modules + Sub-Dew-Point Condensate)
// Units: millimeters (mm)

// Active preset: "42u_600" (default), "42u_800", or "42u_800_golf"
preset = "42u_600";

// Rack dimensions (standard 42U full-size server cabinet, garage 3x6x3 m or larger)
rack_u = 42;
rack_height = 2000;          // External cabinet height (42U = 1866.9 mm usable)
rack_depth_ghost = 900;      // Reference ghost rack depth for visualization
rack_width = (preset == "42u_600") ? 600 : 800;
rack_post_w = 50;            // Typical rear vertical post width each side
rack_opening_w = rack_width - 2 * rack_post_w;
rack_opening_h = 1867;       // Standard 42U opening height

// Sheet metal parameters (local Polish CNC fiber-laser + press brake)
sheet_t = 2.0;               // Main structural frame thickness (DC01/S235 steel)
baffle_t = 1.5;              // Radiator cassette baffle plate thickness
gutter_t = 1.5;              // AISI 304 stainless steel condensate gutter & demister frame thickness
base_t = 3.0;                // Floor caster base plate thickness
flange_w = 35;               // Perimeter bending flange width
epdm_t = 10;                 // Closed-cell EPDM D-profile gasket thickness (uncompressed)

// Rolling caster base (floor-supported, zero hinge load on rack)
caster_h = 75;               // Low-profile heavy-duty 50 mm PU lockable swivel caster (60 kg/ea = 240 kg)
caster_wheel_d = 50;
caster_wheel_w = 24;
drip_tray_h = 38;            // Sealed bottom condensate collector pan height above caster base
base_z = caster_h + base_t;  // Bottom of main frame = 78 mm

// Door overall geometry
door_width = rack_width;
door_height = rack_height - base_z; // Exact 2,000 mm total assembly height from floor
door_depth = 275;            // Total rear depth (accommodates core + demister + puller fan + insulated manifolds)
plenum_depth = 60;           // Sealed intake plenum between rack rear and radiator face

// Complete automotive radiator + factory shroud/fan module presets
// 42u_600:      4x VW Polo 9N / Skoda Fabia (430x415x23 core, 505x430 overall)
// 42u_800:      4x Opel Astra H Nissens 63028A (600x359x23 core, 680x375 overall)
// 42u_800_golf: 3x VW Golf V / Octavia II Nissens 65279A (650x452x34 core, 720x465 overall)
module_count = (preset == "42u_800_golf") ? 3 : 4;
core_w       = (preset == "42u_600") ? 430 : (preset == "42u_800") ? 600 : 650;
core_h       = (preset == "42u_600") ? 415 : (preset == "42u_800") ? 359 : 452;
core_d       = (preset == "42u_600") ? 23  : (preset == "42u_800") ? 23  : 34;

tank_w       = (preset == "42u_600") ? 37.5 : (preset == "42u_800") ? 40 : 35;
tank_d       = core_d + 16;
mod_w        = core_w + 2 * tank_w;
mod_h        = core_h + 15;

// Sub-dew-point droplet-eliminator / demister mesh & horizontal condensate gutters
demister_d   = 14;           // Removable stainless/PPI20 demister mesh + 1.5 mm retaining frame behind core
gutter_h     = 18;           // Horizontal sloped condensate trough height beneath each module
gutter_d     = core_d + demister_d + 18; // Catches both radiator core and demister mesh runoff
gutter_slope = 2.0;          // 2 deg slope toward vertical condensate drain downcomer
drain_od     = 16;           // 16 mm vertical condensate drain downcomer pipe OD
drain_x      = -door_width/2 + 34; // Left side interior condensate downcomer X
drain_y      = plenum_depth + core_d + demister_d/2;

// Factory puller fan shroud (sits immediately behind demister mesh)
shroud_d     = 48;
fan_d        = (preset == "42u_800_golf") ? 390 : (preset == "42u_600") ? 340 : 320;
fan_hub_d    = 110;
fan_motor_d  = 34;

// Vertical module stack layout
// Top bay (88 mm on 600, 165 mm on 800) sealed above wet zone for Mean Well 12 V PSU + ESP32
top_bay_h    = (preset == "42u_600") ? 88 : 165;
mod_gap      = 22;           // Vertical clearance between modules for sloped condensate gutter
stack_h      = module_count * mod_h + (module_count - 1) * mod_gap;
usable_h     = door_height - drip_tray_h - top_bay_h;
stack_start_z = base_z + drip_tray_h + (usable_h - stack_h) / 2;

// Hydronic manifolds (vertical DN25 parallel supply & return headers with Armaflex insulation)
pipe_od      = 33.7;         // DN25 pipe OD
insul_od     = 58;           // Pipe + 13 mm closed-cell Armaflex elastomeric insulation OD
hose_od      = 32;           // Automotive EPDM coolant hose OD
manifold_y   = plenum_depth + core_d + demister_d + shroud_d + 54;
manifold_x_l = -door_width/2 + 28; // Cold supply manifold (left, insulated)
manifold_x_r =  door_width/2 - 28; // Warm return manifold (right, insulated)

// Fasteners
m6_hole_d    = 6.6;
rivnut_d     = 9.1;
bolt_pitch   = 150;

// Visualization toggles
show_ghost_rack = true;
exploded = false;
explode_dist = 135;
