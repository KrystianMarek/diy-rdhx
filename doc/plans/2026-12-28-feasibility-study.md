# Plan: DIY RDHx Feasibility Study and Phase 2 Baseline CAD

Status: active (Phase 1 feasibility complete; Phase 2 baseline 42U parametric CAD with sub-dew-point demister meshes, sloped condensate gutters, and 13 DXF flat patterns complete)
Created: 2026-12-28

## Objective

Determine whether a DIY Rear Door Heat Exchanger (RDHx) using complete automotive radiator + matching factory fan modules in a single-car garage (3 x 6 x 3 m or larger) can meet four project goals (local manufacturing, low cost, self assembly, and residential HPWH coupling) including sub-dew-point operation, and produce a parametric 42U CAD model with 2D CNC laser-cutting DXF flat patterns.

## Tasks

- [x] Capture target requirements and baseline 2 / 5 / 10 kW scenarios.
- [x] Research EU/Poland automotive radiators and complete brushless PWM radiator+fan modules (dimensions, PWM control, 12 V PSU sizing, and pricing).
- [x] Compare passive vs. active fan-assisted airflow and brushed vs. brushless 24/7 duty.
- [x] Engineer sub-dew-point condensate management for a 54 m³+ garage: per-module droplet-eliminator demister meshes, sloped AISI 304 horizontal condensate gutters, 16 mm vertical downcomer, sealed bottom collector pan, Armaflex manifold insulation, and psychrometric L/h sizing.
- [x] Sketch local machine-shop fabrication concept (1.5 / 2.0 / 3.0 mm steel + 1.5 mm AISI 304 stainless, CNC laser-cut and bent, M6 rivet nuts, zero welding).
- [x] Plan self assembly: modular baffle cassettes, wet weight budget (64 to 86 kg), floor-supported rolling caster base.
- [x] Design the coolant loop concept and hydraulic interface to the heat pump water heater with mandatory 3-way thermal dump.
- [x] Build and revise BOM and cost estimate in PLN and EUR (~5,620 to 9,230 PLN vs. commercial RDHx).
- [x] Build Phase 2 parametric 42U OpenSCAD model (`42u_600` default + `42u_800` / `42u_800_golf` presets), export 13 2D CNC DXF flat patterns, and render preview PNGs.
- [ ] Measure exact purchased radiator+fan module and target 42U rack opening, confirm garage floor drain vs. lift pump, update `cad/params.scad`, and request local Polish CNC laser/bending quotes.

## Milestones

1. [x] Baseline requirements and 2 / 5 / 10 kW scenarios recorded.
2. [x] Complete radiator + brushless PWM fan module analysis, sub-dew-point garage sizing, and revised BOM completed ([Radiator and BOM estimate](../benchmarks/radiator-and-bom-estimate.md)).
3. [x] Door and loop concept updated for complete modules, demister meshes, sloped gutters, and 42U garage packaging ([RDHx concept](../architecture/rdhx-concept.md)).
4. [x] Heat pump water heater interface and sub-dew-point operation updated ([HPWH integration](../architecture/hpwh-integration.md)).
5. [x] Phase 2 parametric 42U CAD, 13 2D DXF flat patterns, and rendered previews generated ([CAD README](../../cad/README.md)).
6. [ ] Confirm exact rack width (600 vs 800 mm), garage floor drain, heat load, and HPWH model; bench-test one OEM brushless PWM fan module with an ESP32 before final CNC fabrication.

## Dependencies

- Exact measured 42U rack width/opening, rear aisle clearance, and garage drain availability. TBD.
- Actual purchased radiator+fan module mounting-ear measurements to lock DXF hole coordinates. TBD.
- Heat pump water heater model and secondary thermal dump location. TBD.

## Success Criteria

- [x] Documented go-with-changes recommendation backed by sourced Poland/EU data and revised BOM for complete automotive radiator+fan modules with sub-dew-point condensate management.
- [x] Reproducible parametric 42U CAD model with 13 verified 2D CNC DXF flat patterns and visually inspected preview renders.

## Related

- [Goals](../goals.md) · [Status](../status.md) · [Plans index](README.md) · [CAD README](../../cad/README.md)
- [RDHx concept](../architecture/rdhx-concept.md) · [HPWH integration](../architecture/hpwh-integration.md)
- [Radiator and BOM estimate](../benchmarks/radiator-and-bom-estimate.md) · [Feasibility questions](../considerations/feasibility-questions.md)
