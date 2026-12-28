# Status

Current progress snapshot, the narrative complement to `bd status`. Refresh on
any status change and during each [wiki-lint](runbooks/wiki-lint.md) pass.

_Last updated: 2026-12-28_

## In progress

- Phase 2 baseline **42U parametric CAD model** and **13 CNC laser-cutting DXF flat patterns** complete for complete automotive radiator + brushless PWM fan modules with **sub-dew-point droplet-eliminator meshes, sloped horizontal AISI 304 condensate gutters, and Armaflex-insulated manifolds** for a single-car garage (3 x 6 x 3 m or larger). Waiting on exact rack width, garage drain check, and sample module measurements before requesting Polish CNC shop quotes.

## Done recently

- 2026-12-28: Audited the 42U BOM against live Poland/EU suppliers and published [benchmarks/grounded-bom-pl-eu.md](benchmarks/grounded-bom-pl-eu.md) with verified offer links, SKUs, PLN gross / EUR totals (Budget 5,845 PLN / Recommended 7,917 PLN for 42U x 600 mm gravity drain), Polish CNC shop rate cards, and the Polo 9N brushed-vs-PWM fan compatibility catch.
- 2026-12-28: Added sub-dew-point condensate hardware (per-module demister mesh cassettes, sloped horizontal AISI 304 gutters, 16 mm vertical downcomer, bottom collector pan with drain barb, Armaflex manifold insulation), documented 3 x 6 x 3 m garage room-chilling/dehumidification behavior, and embedded the 42U hero render in root `README.md`.
- 2026-12-28: Revised feasibility study and BOM for complete automotive radiator + matching factory brushless PWM shroud/fan modules and built parametric 42U OpenSCAD model + 2D DXFs + PNG renders in [cad/README.md](../cad/README.md).
- 2026-12-28: Applied `ai-assisted-engineering` template update (`4a99b60`, bumping `ai-assisted-development` to `b5ad2b8` with Mermaid guidance and `check-mermaid-blocks`).
- 2026-12-28: Repository created and bootstrapped from both templates.

## Blocked / waiting

- Exact 42U rack width (600 mm vs 800 mm), measured rear opening, rear aisle clearance, garage floor drain vs. condensate lift pump, and actual kW heat load. TBD.
- Residential HPWH / CWU model and preferred secondary thermal dump location. TBD.

## Next up

- Confirm 600 mm vs 800 mm rack width and bench-test one OEM brushless PWM automotive fan module with an ESP32 and 12 V PSU.
- Lock final mounting-ear dimensions in `cad/params.scad`, regenerate DXFs via `cad/build.sh`, and send to a local Polish laser-cutting and CNC-bending shop for quotes.

## Related

- [goals.md](goals.md) · [log.md](log.md) · [index.md](index.md) · [CAD README](../cad/README.md)
- [plans/2026-12-28-feasibility-study.md](plans/2026-12-28-feasibility-study.md)
- [considerations/feasibility-questions.md](considerations/feasibility-questions.md)
