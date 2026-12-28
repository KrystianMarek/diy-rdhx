# Parametric 42U DIY RDHx CAD Model

OpenSCAD parametric 3D assembly and 2D CNC laser-cutting DXF flat patterns for a
standard full-height **42U** server rack Rear Door Heat Exchanger (RDHx) built
around **complete automotive radiator + factory shroud/fan modules**, engineered
for **sub-dew-point operation** in a garage environment (3 x 6 x 3 m or larger).

## Supported Presets

Set `preset` in `params.scad` or pass `-D 'preset="..."'` on the command line:

| Preset | Target 42U Rack | Automotive Module Reference | Modules | Core Area | Door Dimensions (W x H x D) |
| --- | --- | --- | --- | --- | --- |
| `42u_600` (default) | 42U x 600 mm | VW Polo 9N / Skoda Fabia (430 x 415 x 23 mm core) + factory puller fan | 4 | 0.71 m² | 600 x 2000 x 275 mm |
| `42u_800` | 42U x 800 mm | Opel Astra H Nissens 63028A (600 x 359 x 23 mm core) + factory puller fan | 4 | 0.86 m² | 800 x 2000 x 275 mm |
| `42u_800_golf` | 42U x 800 mm | VW Golf V / Octavia II Nissens 65279A (650 x 452 x 34 mm core) + 1K0 959 455 PWM fan | 3 | 0.88 m² | 800 x 2000 x 275 mm |

## Key Mechanical & Sub-Dew-Point Features

- **Per-module droplet-eliminator / demister mesh:** Removable 1.5 mm AISI 304 stainless steel retaining frame directly behind each radiator core holding knitted AISI 304 wire mesh (0.5 mm) or 10 to 15 mm reticulated PPI 20 demister pad to block entrained water droplets from reaching the puller fan or room.
- **Per-module sloped horizontal condensate gutters:** CNC-bent 1.5 mm AISI 304 stainless steel U-troughs beneath every radiator + demister cassette, sloped 2 degrees toward a left-side vertical 16 mm condensate drain downcomer so upper modules never drip onto lower radiators or fans.
- **Bottom condensate collector pan & drain barb:** Sealed 38 mm deep stainless collector pan at the bottom of the frame with a 16 mm brass rear drain outlet barb (gravity drain to garage floor drain, or optional condensate lift pump).
- **Insulated manifolds & dry top electronics bay:** Parallel vertical DN25 supply and return manifolds wrapped in 13 mm closed-cell elastomeric Armaflex insulation to prevent exterior sweating; top 88 mm (600 mm preset) / 165 mm (800 mm preset) bay sits above a sealed moisture barrier shelf to keep the Mean Well 12 V PSU and ESP32 dry.
- **Zero load on rack hinges:** Floor-supported 3.0 mm steel caster base on 4x low-profile lockable 50 mm PU swivel casters (rated 60 kg each, 240 kg total) with 6x side toggle latches clamping the door against the EPDM perimeter gasket.

## Directory Layout

- `params.scad`: All parametric dimensions, presets, sheet thicknesses, condensate gutter/demister geometry, and visualization toggles (`show_ghost_rack`, `exploded`).
- `modules/radiator_fan_module.scad`: Complete automotive radiator core, PA66-GF30 end tanks, rearward spigots, removable demister mesh cassette, factory shroud, 7-blade axial puller impeller, and brushless PWM motor hub.
- `modules/frame_parts.scad`: 2D DXF flat patterns and 3D formed parts (side rails, module baffle plates, top/bottom headers, caster base, toggle-latch brackets, sloped AISI 304 condensate gutters, and demister retaining frames).
- `rdhx_assembly.scad`: Full 3D assembly with optional translucent ghost 42U server rack reference.
- `export_dxf.scad`: Individual 2D DXF flat-pattern exporter for CNC laser cutting.
- `sheetmetal_layout.scad`: Combined 2D nested layout preview across 3 material zones (2,500 x 1,250 mm steel frame sheet, 3.0 mm caster base, and 1.5 mm AISI 304 stainless gutters + demister frames).
- `dxf/`: 13 pre-exported 2D DXF flat patterns for both `42u_600` and `42u_800` presets.
- `renders/`: Rendered PNG previews of the 42U x 600 mm assembly, exploded interior, and 3-zone sheet-metal layout.
- `build.sh`: Reproducible CLI script to regenerate all DXFs and PNG previews.

## Regenerating DXFs and Previews

Requires OpenSCAD (`brew install --cask openscad` on macOS, or `apt install openscad xvfb` on Linux):

```bash
cd cad
./build.sh
```
