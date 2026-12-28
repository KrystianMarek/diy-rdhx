# Wiki Index

Master catalog of every page in this development-focused LLM Wiki. Read this
first when answering a query, then drill into the relevant pages. Update it on
every ingest (see [AGENTS.md -> Project as an LLM Wiki](../AGENTS.md#project-as-an-llm-wiki)).

Status: ✅ live · 🚧 stub / planned

## Core wiki pages

| Page | Summary | Status |
|---|---|---|
| [overview.md](overview.md) | High-level idea: what this project is, who uses it, headline tech | ✅ |
| [goals.md](goals.md) | Long-horizon (north star) and short-horizon (current cycle) goals | ✅ |
| [status.md](status.md) | Current progress snapshot, cross-linked to `bd` | ✅ |
| [log.md](log.md) | Append-only chronological log of ingests / decisions / progress / lint | ✅ |
| [index.md](index.md) | This catalog | ✅ |

## Project pages (DIY RDHx)

| Page | Summary | Status |
|---|---|---|
| [architecture/rdhx-concept.md](architecture/rdhx-concept.md) | Mechanical & thermal concept: modular vane frame, local CNC fabrication, mounting, corrosion control | ✅ |
| [architecture/hpwh-integration.md](architecture/hpwh-integration.md) | Residential HPWH / CWU coupling topologies, daily energy balance, mandatory thermal dump, dew-point safety | ✅ |
| [benchmarks/radiator-and-bom-estimate.md](benchmarks/radiator-and-bom-estimate.md) | EU/Poland car radiator candidates, thermal & airflow scaling, weight budget, and BOM vs commercial RDHx | ✅ |
| [benchmarks/grounded-bom-pl-eu.md](benchmarks/grounded-bom-pl-eu.md) | Verified Poland/EU supplier BOM with live 2026-12-28 offer links, SKUs, PLN/EUR totals, and CNC shops | ✅ |
| [considerations/feasibility-questions.md](considerations/feasibility-questions.md) | Go-With-Changes feasibility verdict, resolved trade-offs, and remaining rack/HPWH inputs | ✅ |
| [plans/2026-12-28-feasibility-study.md](plans/2026-12-28-feasibility-study.md) | Feasibility study plan, completed milestones, and Phase 2 CAD next steps | ✅ |
| [sources/2026-12-28-diy-rdhx-brief.md](sources/2026-12-28-diy-rdhx-brief.md) | Original project brief, 28 Dec 2026 (immutable) | ✅ |
| [sources/2026-12-28-market-and-component-research.md](sources/2026-12-28-market-and-component-research.md) | Verified Poland/EU pricing and specs for radiators, fans, sheet metal, hydronics, and HPWH units (immutable) | ✅ |
| [sources/2026-12-28-fan-module-and-42u-packaging-research.md](sources/2026-12-28-fan-module-and-42u-packaging-research.md) | Verified specs and PL pricing for brushless PWM fan modules, 12 V Mean Well PSUs, and 42U x 600 mm packaging (immutable) | ✅ |
| [sources/2026-12-28-condensate-and-garage-environment-research.md](sources/2026-12-28-condensate-and-garage-environment-research.md) | Verified PL pricing for demister mesh, Armaflex insulation, lift pump, and 54 m³ garage psychrometrics (immutable) | ✅ |
| [../cad/README.md](../cad/README.md) | Phase 2 parametric 42U OpenSCAD model, presets (600 / 800 mm), 2D CNC DXF flat patterns, and PNG renders | ✅ |

## Raw sources (immutable)

| Area | Summary |
|---|---|
| [sources/](sources/README.md) | Requirements, transcripts, external references, research notes |
| [guidance/](guidance/README.md) | External expert consultations (requests + responses) |
| [inbox/](inbox/README.md) | Untriaged incoming feature requests |
| [external/readme.md](../external/readme.md) | Manifest of local-only third-party reference clones (paired with `doc/sources/`) |

## Knowledge & decisions

| Area | Summary |
|---|---|
| [architecture/](architecture/README.md) | System design, component / concept pages |
| [decisions/](decisions/README.md) | Architecture Decision Records (ADRs) |
| [considerations/](considerations/README.md) | Open trade-offs, risks, unresolved questions |
| [vision/](vision/README.md) | Exploratory product ideas and future concepts |

## Execution & operations

| Area | Summary |
|---|---|
| [plans/](plans/README.md) | Implementation plans and task tracking |
| [runbooks/](runbooks/README.md) | Operational procedures (incl. [wiki-lint](runbooks/wiki-lint.md)) |
| [development/](development/README.md) | Developer guides, setup, post-mortems |
| [benchmarks/](benchmarks/README.md) | E2E verification scenarios and benchmark runs |

## Related

- [AGENTS.md](../AGENTS.md): the wiki schema (conventions + ingest/query/lint workflows)
- Discrete work items live in `bd`; run `bd ready` / `bd status`.
