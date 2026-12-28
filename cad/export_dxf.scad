// Export individual 2D CNC laser-cutting flat patterns to DXF
include <params.scad>
use <modules/frame_parts.scad>

part = "module_baffle";

if (part == "side_rail") {
  side_rail_2d();
} else if (part == "module_baffle") {
  module_baffle_2d();
} else if (part == "top_bottom_header") {
  top_bottom_header_2d();
} else if (part == "caster_base") {
  caster_base_2d();
} else if (part == "rack_latch_bracket") {
  rack_latch_bracket_2d();
} else if (part == "condensate_gutter") {
  condensate_gutter_2d();
} else if (part == "demister_frame") {
  demister_frame_2d();
}
