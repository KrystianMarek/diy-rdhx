# RDHx Mechanical and Thermal Concept

Architectural concept for a locally manufactured, self-assembled DIY Rear Door Heat Exchanger (RDHx) for a standard full-height **42U** server rack in a **single-car garage (3 x 6 m floor by 3 m height, 54 m³, or larger)**, built around **complete automotive radiator + matching factory shroud/fan modules** and engineered for **sub-dew-point operation**.

## 1. System Overview and Garage Environment

The rolling unit seals to the rear of a standard 42U full-size server rack (2,000 mm external height, 600 mm default width or 800 mm wide preset). Warm server exhaust enters a sealed 60 mm rear intake plenum, passes through 3 to 4 automotive aluminum radiator cores, then through per-module **droplet-eliminator / demister meshes**, and is pulled out by the matching factory brushless PWM 12 V puller fans.

- **Garage placement (3 x 6 x 3 m = 54 m³ or larger):** Because the rack sits in a garage rather than a conditioned office, **room-neutral discharge is not required**. It is completely acceptable for the RDHx door to chill and dehumidify the whole garage when supplied with cold coolant below the room dew point.
- **Room-chilling & dehumidification benefit:** In a 54 m³ enclosed garage, sub-dew-point radiators pull down both ambient garage temperature and relative humidity within minutes, lowering server intake air temperature and reducing steady-state condensation to the rate of outdoor air infiltration (~0.1 to 1.8 L/h).

```mermaid
flowchart TD
  Rack["42U Server Rack Exhaust (30 to 40 C)"] --> Plenum["Sealed 60 mm Rear Plenum (EPDM Perimeter Gasket)"]
  Plenum --> Cores["3 to 4 Automotive Radiator Cores (Sub-Dew-Point Capable)"]
  Cores --> Demister["Per-Module Droplet-Eliminator Demister Mesh (AISI 304 / PPI 20)"]
  Demister --> Pullers["Factory Brushless PWM 12 V Puller Fans (ESP32 + Mean Well PSU)"]
  Pullers --> Garage["Garage Discharge (Chilling & Dehumidifying 54 m³+ Space OK)"]
  Cores --> Gutters["Per-Module Sloped Horizontal AISI 304 Gutters -> 16 mm Downcomer -> Bottom Pan"]
  Demister --> Gutters
  Cores <--> Loop["Armaflex-Insulated Closed 30% Glycol Loop"]
  Loop <--> HPWH["HPWH Coupling + Mandatory 3-Way Thermal Dump"]
```

## 2. 42U Rack Packaging: 600 mm vs. 800 mm Width

Automotive radiator end-tank hose spigots point straight rearward (engine side) rather than sideways, routing directly into the rear manifold bay without adding overall width. Total door depth is **275 mm** (60 mm intake plenum + radiator core + 14 mm demister cassette + 48 mm puller fan shroud + insulated rear manifold bay), matching commercial active RDHx depth (274 to 330 mm).

- **42U x 600 mm preset (default, `42u_600`):** Uses **4x compact-car modules** (e.g., VW Polo 9N / Skoda Fabia 6Y, 430 x 415 x 23 mm core, ~505 x 430 mm overall, **0.71 m²** core face area, ~8.4 kW at 8 K LMTD / ~10.5 kW at 10 K LMTD). Stacks cleanly inside 600 x 2,000 mm with 4x sloped condensate gutters, a 38 mm bottom collector pan, and a sealed 88 mm top electronics bay.
- **42U x 800 mm preset (`42u_800` / `42u_800_golf`):** Uses **4x Opel Astra H** (Nissens 63028A, 600 x 359 mm core, **0.86 m²**) or **3x VW Golf V / Skoda Octavia II** (Nissens 65279A, 650 x 452 mm core, **0.88 m²**).
- **Zero air bypass:** Each module bolts into a 1.5 mm laser-cut steel baffle plate with a precision core cutout and perimeter EPDM strip.

## 3. Sub-Dew-Point Operation, Demister Mesh, and Condensate Management

Because the radiators can be driven below room dew point (e.g., 10 to 16 °C supply water from cold mains pre-heat or a chilled water-to-water HPWH loop), the door incorporates full condensate capture and droplet elimination:

- **Per-module droplet-eliminator / demister mesh:** A removable 1.5 mm AISI 304 stainless steel retaining frame sits directly behind each radiator core (between core and puller fan shroud), holding woven AISI 304 stainless wire mesh (0.5 mm aperture) or a washable 10 to 15 mm reticulated PPI 20 demister pad. At RDHx face velocities of **0.17 to 1.00 m/s** (far below the 2.5 to 3.0 m/s HVAC carryover threshold), entrained mist coalesces on the mesh and drains downward with only **~2 to 8 Pa** added air resistance.
- **Per-module sloped horizontal condensate gutters:** Beneath every radiator + demister cassette sits a CNC-bent 1.5 mm AISI 304 stainless U-trough sloped 2 degrees toward the left interior channel. Upper modules drain into a **16 mm vertical condensate downcomer** rather than dripping onto lower radiators or fans.
- **Bottom condensate collector pan & drain outlet:** All gutters and the bottom module drain into a sealed 38 mm deep AISI 304 stainless bottom pan fitted with a **16 mm brass rear drain barb** (gravity hose to a garage floor drain, or an optional 20 L/h condensate lift pump such as Sauermann Si-27 if no floor drain is present) plus a leak-sensor pocket.
- **Sweat-free manifolds & dry top electronics bay:** Both vertical DN25 manifolds and EPDM branch hoses are wrapped in **13 to 19 mm closed-cell elastomeric Armaflex/K-Flex insulation** so cold plumbing does not sweat outside the drip zone. The top bay housing the Mean Well 12 V PSU and ESP32 sits above a sealed moisture barrier shelf, isolated from the wet cooling stack.

## 4. Brushless PWM Fan Control and 12 V Power Architecture

For continuous 24/7 server cooling, **brushless PWM OEM fan modules** (e.g., VW/Skoda 1K0 959 455, Ford Focus Mk2/Mk3 PWM, BMW E90/F30 brushless) are required over older brushed 2-speed fans:

- **24/7 reliability:** Brushed automotive fans wear out carbon brushes in ~3,000 to 5,000 hours (4 to 7 months continuous), whereas brushless automotive modules are rated up to **40,000 hours** (~4.5 years continuous).
- **Quiet low-speed operation & soft start:** Under 2 to 5 kW loads, modules run smoothly at 15 to 35% PWM duty (~10 to 30 W each) with integrated soft-start eliminating 12 V inrush spikes.
- **Control & PSU:** An **ESP32** outputs a 10 to 100 Hz PWM signal (via open-collector MOSFET stage) powered by a **Mean Well LRS-350-12** (350 W / 29 A) or **Mean Well RSP-500-12** (500 W / 41.7 A) mounted in the dry top electronics bay.

## 5. Local Machine-Shop Manufacturing and Rolling Base

Every structural and condensate sheet-metal part is designed for standard **2D CNC fiber-laser cutting and press-brake bending** in Poland (zero extrusions, zero custom tooling; parametric OpenSCAD sources and 13 DXF flat patterns live in [cad/README.md](../../cad/README.md)):

- **Three material zones:** 1.5 / 2.0 mm powder-coated DC01/S235 steel for side rails, baffles, and top header (nests onto one 2,500 x 1,250 mm sheet); 3.0 mm steel for the floor caster base; 1.5 mm AISI 304 stainless steel for the 4x sloped condensate gutters, 4x demister retaining frames, and bottom collector pan.
- **Floor-supported rolling base (zero rack hinge load):** At **64 to 86 kg wet**, the door rests on a 3.0 mm steel outrigger base with **4x low-profile lockable 50 mm PU swivel casters** (60 kg each = 240 kg total) and clamps to the 42U rear posts via **6x side toggle latches** against the EPDM perimeter gasket.

## 6. Coolant Loop and Corrosion Control

- Closed primary loop with **30% inhibited food-grade propylene glycol** (aluminum-safe OAT/Si-OAT inhibitor) and deionized water; avoid bare copper-to-aluminum junctions.
- Parallel vertical DN25 supply (left) and return (right) manifolds with Armaflex insulation, top automatic brass air-bleed valves, bottom drain valves, and dry-break quick-disconnects at the base.

## Related

- [Parametric 42U CAD & DXF flat patterns](../../cad/README.md)
- [HPWH integration architecture](hpwh-integration.md)
- [Radiator analysis and BOM estimate](../benchmarks/radiator-and-bom-estimate.md)
- [Feasibility questions and verdict](../considerations/feasibility-questions.md)
- [Condensate and garage research](../sources/2026-12-28-condensate-and-garage-environment-research.md)
