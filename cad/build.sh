#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$SCRIPT_DIR"
mkdir -p dxf renders

echo "=== Exporting 2D CNC Laser-Cutting DXFs (42U x 600 mm default) ==="
for part in side_rail module_baffle top_bottom_header caster_base rack_latch_bracket condensate_gutter demister_frame; do
  openscad -D 'preset="42u_600"' -D "part=\"${part}\"" -o "dxf/42u-600-${part}.dxf" export_dxf.scad
done

echo "=== Exporting 2D CNC Laser-Cutting DXFs (42U x 800 mm preset) ==="
for part in side_rail module_baffle top_bottom_header caster_base condensate_gutter demister_frame; do
  openscad -D 'preset="42u_800"' -D "part=\"${part}\"" -o "dxf/42u-800-${part}.dxf" export_dxf.scad
done

echo "=== Rendering Color PNG Previews ==="
# 1. 42U x 600 mm 3/4 rear isometric view (hero image with ghost 42U rack, demister meshes, gutters, insulated manifolds, casters)
xvfb-run -a openscad --colorscheme=Tomorrow --imgsize=1600,1200 \
  --autocenter --viewall --camera=0,0,0,66,0,145,1 \
  -D 'preset="42u_600"' -D 'show_ghost_rack=true' -D 'exploded=false' \
  -o renders/rdhx-42u-600-iso-rear.png rdhx_assembly.scad

# 2. 42U x 600 mm exploded interior view (shows radiator cores, teal demister mesh cassettes, sloped stainless gutters, cyan downcomer, insulated manifolds)
xvfb-run -a openscad --colorscheme=Tomorrow --imgsize=1600,1200 \
  --autocenter --viewall --camera=0,0,0,68,0,42,1 \
  -D 'preset="42u_600"' -D 'show_ghost_rack=false' -D 'exploded=true' \
  -o renders/rdhx-42u-600-interior-exploded.png rdhx_assembly.scad

# 3. 2D CNC sheet-metal flat-pattern layout preview (3 material zones: steel frame, 3mm caster base, AISI 304 stainless gutters & demister frames)
xvfb-run -a openscad --colorscheme=Tomorrow --imgsize=1800,720 \
  --projection=ortho --autocenter --viewall --camera=0,0,0,0,0,0,1 \
  -D 'preset="42u_600"' \
  -o renders/rdhx-42u-sheetmetal-flat.png sheetmetal_layout.scad

echo "=== Done ==="
ls -lh dxf/*.dxf renders/*.png
