# Wiki Log

Append-only chronological record of wiki activity. **Newest entries at the top.**

Each entry starts with a consistent prefix so the log is greppable:

```text
## [YYYY-MM-DD] <type> | <title>
```

Types: `ingest`, `decision`, `progress`, `lint`.
Timeline: `grep "^## \[" doc/log.md | head`.

---

## [2026-12-28] progress | Anonymized repository content for public release

Replaced personal names, local filesystem paths, and internal infrastructure references with neutral technical wording across `README.md`, `AGENTS.md`, `doc/index.md`, `doc/status.md`, `doc/log.md`, `doc/plans/2026-12-28-feasibility-study.md`, `doc/considerations/feasibility-questions.md`, `doc/sources/README.md`, and the project brief. Renamed the brief to [sources/2026-12-28-diy-rdhx-brief.md](sources/2026-12-28-diy-rdhx-brief.md).

## [2026-12-28] progress | Audited 42U BOM against live Poland & EU suppliers

Published [benchmarks/grounded-bom-pl-eu.md](benchmarks/grounded-bom-pl-eu.md) with verified 2026-12-28 Polish/EU supplier offer links, exact SKUs, PLN gross (23% VAT) and EUR totals for both `42u_600` and `42u_800` presets, and three Polish CNC laser/bending shops (Cut It Fast, Marketstal, Metall Technik). Documented the VW Polo 9N / Fabia 6Y `6Q0 959 455` 3-pin brushed fan catch so `42u_600` builds pair compact 430 x 415 mm Valeo `732863` / Van Wezel `76002005` cores with 4-pin OEM brushless PWM fans (`1K0 959 455` family). Linked from [index.md](index.md), [status.md](status.md), and root [README.md](../README.md).

## [2026-12-28] progress | Added sub-dew-point demister meshes, horizontal condensate gutters, garage sizing, and README hero image

Updated parametric 42U CAD (`cad/`) with per-module AISI 304 / PPI 20 droplet-eliminator meshes,
2-degree sloped horizontal AISI 304 condensate gutters, vertical 16 mm downcomer, bottom collector pan with drain barb,
and Armaflex-insulated DN25 manifolds (13 DXF flat patterns across 3 material zones).
Updated [architecture/rdhx-concept.md](architecture/rdhx-concept.md),
[architecture/hpwh-integration.md](architecture/hpwh-integration.md),
[benchmarks/radiator-and-bom-estimate.md](benchmarks/radiator-and-bom-estimate.md),
[considerations/feasibility-questions.md](considerations/feasibility-questions.md),
[plans/2026-12-28-feasibility-study.md](plans/2026-12-28-feasibility-study.md), [status.md](status.md),
and root [README.md](../README.md) with the 42U hero render for a 3 x 6 x 3 m+ garage environment.

## [2026-12-28] ingest | Sub-dew-point condensate, demister mesh, and garage psychrometric research

Captured verified Polish pricing for AISI 304 woven wire mesh, PPI 20 reticulated demister pads,
closed-cell Armaflex/K-Flex pipe insulation, and Sauermann Si-27 condensate lift pumps plus Magnus-Tetens
condensate rates for a 54 m³ garage in
[sources/2026-12-28-condensate-and-garage-environment-research.md](sources/2026-12-28-condensate-and-garage-environment-research.md).

## [2026-12-28] progress | Built parametric 42U CAD model, DXF flat patterns, and updated docs for complete radiator+fan modules

Revised [architecture/rdhx-concept.md](architecture/rdhx-concept.md),
[benchmarks/radiator-and-bom-estimate.md](benchmarks/radiator-and-bom-estimate.md),
[considerations/feasibility-questions.md](considerations/feasibility-questions.md),
[plans/2026-12-28-feasibility-study.md](plans/2026-12-28-feasibility-study.md), and [status.md](status.md)
for complete automotive radiator + matching factory brushless PWM fan/shroud modules on a standard 42U rack.
Added parametric OpenSCAD model (`42u_600`, `42u_800`, `42u_800_golf` presets), 9 CNC laser-cutting DXF flat patterns,
and rendered preview PNGs under [cad/README.md](../cad/README.md).

## [2026-12-28] ingest | Automotive brushless PWM fan module and 42U packaging research

Captured verified specs and Polish/EU pricing for brushed vs. brushless PWM automotive cooling fans,
VW/BMW/Mercedes OEM PWM control signals, Mean Well LRS-350-12 / RSP-500-12 12 V PSUs, and compact VW Polo / Skoda Fabia
radiator dimensions for 42U x 600 mm racks in
[sources/2026-12-28-fan-module-and-42u-packaging-research.md](sources/2026-12-28-fan-module-and-42u-packaging-research.md).

## [2026-12-28] progress | Completed DIY RDHx feasibility study (Go-With-Changes)

Completed baseline thermal, airflow, structural, local-manufacturing, and HPWH/CWU integration analysis across 2 kW, 5 kW, and 10 kW scenarios.
Added [architecture/hpwh-integration.md](architecture/hpwh-integration.md) and [benchmarks/radiator-and-bom-estimate.md](benchmarks/radiator-and-bom-estimate.md),
expanded [architecture/rdhx-concept.md](architecture/rdhx-concept.md), and updated [considerations/feasibility-questions.md](considerations/feasibility-questions.md),
[plans/2026-12-28-feasibility-study.md](plans/2026-12-28-feasibility-study.md), [status.md](status.md), and [index.md](index.md).
Applied `ai-assisted-engineering` update (`4a99b60`, `ai-assisted-development@b5ad2b8`).

## [2026-12-28] ingest | Poland and EU component market research

Captured verified specs and Polish/EU pricing for automotive radiators (VW Golf V, Opel Astra H, Ford Focus Mk2),
EC and PWM fans, local laser-cutting and CNC-bending rates, hydronic components, HPWH models, and commercial RDHx benchmarks in
[sources/2026-12-28-market-and-component-research.md](sources/2026-12-28-market-and-component-research.md).

## [2026-12-28] ingest | DIY RDHx project brief

Filed the brief as [sources/2026-12-28-diy-rdhx-brief.md](sources/2026-12-28-diy-rdhx-brief.md).
Drafted [architecture/rdhx-concept.md](architecture/rdhx-concept.md),
[considerations/feasibility-questions.md](considerations/feasibility-questions.md) and
[plans/2026-12-28-feasibility-study.md](plans/2026-12-28-feasibility-study.md), and registered them in [index.md](index.md).

## [2026-12-28] progress | Project bootstrapped from ai-assisted-development and ai-assisted-engineering

Repository created in `~/Development/diy-rdhx`. Applied `adopt.sh` from `ai-assisted-development`,
then overlaid the shared engineering layer (workspace profile) from `ai-assisted-engineering`.
