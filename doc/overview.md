# Overview

The synthesis front page of this wiki. Start here, then follow the links.

## What this is

`diy-rdhx` is a design and feasibility study for a do-it-yourself Rear Door
Heat Exchanger (RDHx) that fits a common full-size server rack cabinet. Instead
of a purpose-built coil, the door uses (used) car radiators as the liquid
cooling vanes. Parts should be manufacturable locally, for example by a
dedicated or third-party machine shop, and the unit should be assembled by hand.
The longer-term idea is to connect the cooling loop to a residential heat pump
water heater so server waste heat helps produce domestic hot water.

**Primary content:** Markdown documentation, CAD files and drawings (to be added)
**Package manager:** none

## The core idea

1. **Local manufacturing.** Use sheet metal, laser cutting, bending and standard fasteners that a local machine shop can produce from drawings.
2. **Low cost.** Reuse salvaged or used automotive radiators and off-the-shelf plumbing, fittings and seals.
3. **Self assembly.** Keep the design modular, with manageable part weights, common tools and easy maintenance (cleaning, draining, leak checks).
4. **Heat reuse.** Plan the hydraulic interface to a residential heat pump water heater (DHW / CWU), including heat recovery, controls and dew-point safety.

The concept is sketched in [architecture/rdhx-concept.md](architecture/rdhx-concept.md).
Open questions are in [considerations/feasibility-questions.md](considerations/feasibility-questions.md),
and the work plan is in [plans/2026-12-28-feasibility-study.md](plans/2026-12-28-feasibility-study.md).

This project's `doc/` tree is maintained as a development-focused LLM Wiki.
See [AGENTS.md, Project as an LLM Wiki](../AGENTS.md#project-as-an-llm-wiki).

## Related

- [goals.md](goals.md) · [status.md](status.md) · [index.md](index.md)
- [../README.md](../README.md) · [../AGENTS.md](../AGENTS.md)
