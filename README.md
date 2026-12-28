# diy-rdhx

![42U x 600 mm DIY RDHx mated to a standard 42U server rack](cad/renders/rdhx-42u-600-iso-rear.png)

Design and feasibility study of a DIY Rear Door Heat Exchanger (RDHx) for a
standard full-height **42U** server rack cabinet placed in a single-car garage
(3 x 6 m floor by 3 m height, 54 m³, or larger). The rolling door uses complete
automotive cooling modules (aluminum radiator + matching factory brushless PWM
shroud/fan), includes per-module droplet-eliminator meshes and sloped horizontal
condensate gutters for sub-dew-point operation, and is designed to be cut and
bent by a local machine shop and assembled by hand.

## Goals

- **Enable local manufacturing:** 2D CNC fiber-laser cut and press-brake bent sheet metal with M6 rivet nuts, produced by a local or third-party machine shop.
- **Keep the cost down:** automotive radiator + brushless PWM fan modules, off-the-shelf hydronics, and standard fasteners (~87 to 92% below commercial RDHx pricing).
- **Enable self assembly:** modular baffle cassettes, floor-supported rolling caster base (zero rack hinge load), common hand tools, easy maintenance.
- **Plan for heat reuse:** connect the cooling loop to a residential heat pump water heater (DHW / CWU) with an automated 3-way thermal dump, while allowing sub-dew-point chilling and garage dehumidification.

## What lives where

| Area | Purpose |
|---|---|
| [cad/README.md](cad/README.md) | Phase 2 parametric 42U OpenSCAD model, 13 CNC DXF flat patterns, and rendered previews |
| [doc/overview.md](doc/overview.md) | What this project is and the overall approach |
| [doc/goals.md](doc/goals.md) | Long-horizon and current-cycle goals |
| [doc/status.md](doc/status.md) | Current progress snapshot |
| [doc/sources/2026-12-28-diy-rdhx-brief.md](doc/sources/2026-12-28-diy-rdhx-brief.md) | Original project brief (immutable source) |
| [doc/architecture/rdhx-concept.md](doc/architecture/rdhx-concept.md) | Concept: 42U rolling door, radiator+fan modules, demister mesh, condensate gutters, garage operation |
| [doc/architecture/hpwh-integration.md](doc/architecture/hpwh-integration.md) | Residential HPWH / CWU coupling topologies, thermal dump, and sub-dew-point operation |
| [doc/benchmarks/radiator-and-bom-estimate.md](doc/benchmarks/radiator-and-bom-estimate.md) | Sizing, psychrometric condensate rates, weight budget, and preliminary Poland/EU BOM |
| [doc/benchmarks/grounded-bom-pl-eu.md](doc/benchmarks/grounded-bom-pl-eu.md) | Grounded Poland/EU supplier BOM with verified 2026-12-28 offer links, SKUs, and CNC shops |
| [doc/considerations/feasibility-questions.md](doc/considerations/feasibility-questions.md) | Feasibility verdict, resolved trade-offs, and remaining pre-fabrication inputs |
| [doc/plans/2026-12-28-feasibility-study.md](doc/plans/2026-12-28-feasibility-study.md) | Feasibility study plan and Phase 2 CAD roadmap |
| [doc/index.md](doc/index.md) | Catalog of every wiki page |

## Status

Phase 1 feasibility study complete (**Go-With-Changes**) and Phase 2 baseline
parametric **42U** CAD model (including droplet-eliminator meshes, sloped
horizontal condensate gutters, and Armaflex-insulated manifolds) + 2D CNC DXF
flat patterns ready in [`cad/`](cad/README.md). Remaining rack-specific
measurements and HPWH model details are tracked as TBD.

## Conventions

- All documentation lives under `doc/` (see [AGENTS.md](AGENTS.md)).
- No fabricated test numbers or specs: unknown values stay TBD until measured or sourced.
- No em-dashes in documentation prose.

This repository follows the `ai-assisted-development` and
`ai-assisted-engineering` conventions. See [`AGENTS.md`](./AGENTS.md) and
[`AGENTS.engineering.md`](./AGENTS.engineering.md) for agent workflow and
conventions.
