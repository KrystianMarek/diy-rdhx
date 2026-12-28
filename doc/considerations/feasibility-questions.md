# Feasibility Questions and Decisions

Summary of engineering questions resolved during the feasibility study, Phase 2 baseline 42U CAD decisions (including sub-dew-point garage operation), and remaining user-specific inputs before cutting metal.

## Feasibility Verdict: Go-With-Changes

Building a locally manufactured, self-assembled 42U DIY RDHx using **complete automotive radiator + matching factory shroud/fan modules** for a **single-car garage (3 x 6 x 3 m = 54 m³ or larger)** is **technically and economically feasible** (~5,620 to 9,230 PLN / ~1,307 to 2,147 EUR vs. 65,000 to 99,000+ PLN for commercial units), **with five mandatory design rules**:

1. **Use brushless PWM OEM fan modules (not brushed):** Older brushed carbon-brush motors fail in ~3,000 to 5,000 hours (4 to 7 months of 24/7 duty). Specify brushless PWM modules (up to 40,000 h life, soft-start, quiet 15 to 35% duty) powered by a Mean Well 12 V PSU (LRS-350-12 or RSP-500-12) and an ESP32 10 to 100 Hz PWM controller.
2. **Full sub-dew-point condensate capture:** Because radiators can operate below dew point in the garage (room chilling and dehumidification are acceptable), fit every module with a removable AISI 304 / PPI 20 droplet-eliminator mesh, a sloped AISI 304 horizontal condensate gutter draining into a 16 mm vertical downcomer and sealed bottom collector pan (plus Armaflex insulation on cold DN25 manifolds and a sealed dry top bay for the 12 V PSU/ESP32).
3. **Mandatory thermal dump alongside HPWH:** A 250 L DHW tank absorbs only 13.1 kWh/day versus 48 to 240 kWh/day from a 2 to 10 kW rack. An automated 3-way diverting valve to a secondary heat sink is non-negotiable.
4. **Prefer new aftermarket radiator cores paired with tested OEM brushless PWM shrouds:** Four new aftermarket cores cost only ~380 to 420 PLN more than used pulls while avoiding sludge, oil residue, and brittle aged plastic tanks.
5. **Support the 64 to 86 kg wet assembly from the floor:** Standard rack hinges will sag. The Phase 2 CAD uses a 3.0 mm steel rolling caster base (4x lockable 50 mm PU casters, 240 kg total rating) latched to the rear of the 42U rack with 6x toggle latches.

## Resolved Engineering Decisions

- **Environment & target cabinet:** Single-car garage (3 x 6 x 3 m = 54 m³ or larger; whole-room chilling OK), standard full-height **42U** server rack (2,000 mm external height), parametric OpenSCAD presets for **600 mm** (`42u_600`, 4x compact Polo/Fabia modules) and **800 mm** (`42u_800`, 4x Astra H; `42u_800_golf`, 3x Golf V/Octavia II).
- **Sub-dew-point condensate hardware:** Per-module removable demister mesh (AISI 304 0.5 mm or 15 mm PPI 20), per-module 2-degree sloped AISI 304 horizontal gutters, 16 mm vertical downcomer, sealed 38 mm bottom collector pan with 16 mm drain barb (optional Sauermann Si-27 lift pump), and 13 to 19 mm Armaflex manifold insulation.
- **Fabrication:** 13 CNC laser-cutting DXF flat patterns across 3 material zones (1.5/2.0 mm steel frame, 3.0 mm steel caster base, 1.5 mm AISI 304 stainless gutters & demister frames) in [cad/README.md](../../cad/README.md).

## Remaining Open Questions (Before Ordering Metal / Components)

- **Exact 42U rack width and rear opening:** Confirm 600 mm vs. 800 mm width, measured rear frame opening (W x H in mm), and rear aisle clearance (>= 360 mm for the 275 mm door + hoses). TBD.
- **Garage condensate drain:** Confirm whether a gravity floor drain is available near the rack or whether to include the optional Sauermann Si-27 condensate lift pump. TBD.
- **Exact automotive module chosen:** Measure the actual purchased radiator + brushless PWM shroud/fan unit (mounting ear spacing and spigot locations) and update `cad/params.scad` before final DXF export. TBD.
- **Actual IT heat load & HPWH / thermal dump setup:** Continuous kW load, HPWH model (secondary coil availability), and preferred secondary thermal dump destination. TBD.

## Related

- [Parametric 42U CAD & DXF flat patterns](../../cad/README.md)
- [RDHx concept](../architecture/rdhx-concept.md)
- [HPWH integration](../architecture/hpwh-integration.md)
- [Radiator and BOM estimate](../benchmarks/radiator-and-bom-estimate.md)
- [Feasibility study plan](../plans/2026-12-28-feasibility-study.md)
- [Brief](../sources/2026-12-28-diy-rdhx-brief.md)
