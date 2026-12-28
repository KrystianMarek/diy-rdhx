# Radiator Analysis and Preliminary BOM Estimate

Engineering sizing, complete automotive radiator + fan module comparison, sub-dew-point condensate analysis (54 m³+ garage), weight budget, and Poland/EU cost estimate for the 42U DIY RDHx.

## 1. Baseline Assumptions (Standard Full-Height 42U Rack in Garage)

Calculations target a standard **42U** full-size server cabinet (2,000 mm external height, ~1,867 mm usable opening height, **600 mm** default width or **800 mm** wide preset) placed in a **single-car garage (3 x 6 m floor by 3 m height = 54 m³, or larger)** where chilling and dehumidifying the whole room is acceptable:

| Scenario | Continuous IT load | Air flow needed (dT_air = 10 K) | Air flow needed (dT_air = 15 K) | Coolant flow (30% PG, dT = 5 K) | Coolant flow (30% PG, dT = 8 K) |
| --- | --- | --- | --- | --- | --- |
| Homelab baseline | 2 kW | 615 m³/h | 410 m³/h | 6.0 L/min | 3.8 L/min |
| Mid-density AI/GPU | 5 kW | 1,537 m³/h | 1,025 m³/h | 15.0 L/min | 9.4 L/min |
| High-density | 10 kW | 3,074 m³/h | 2,050 m³/h | 30.1 L/min | 18.8 L/min |

Physical constants used: air at 30 °C (`rho * cp = 1.171 kJ/(m³·K)`), 30% propylene glycol/water at 25 °C (`rho * cp = 3.987 kJ/(L·K)`, or 66.5 W per L/min per K).

## 2. Candidate EU/Poland Complete Radiator + Fan Modules

| Candidate (Radiator + Factory Shroud/Fan) | Target 42U Rack | Core (L x H x D) | Overall incl. Tanks & Shroud | Door stack | Total core area | Face velocity @ 2 / 5 / 10 kW (dT = 12 K) | Est. capacity @ 8 K / 10 K LMTD | Wet mass (modules only) |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| VW Polo 9N / Skoda Fabia 6Y (compact) | **42U x 600 mm** | 430 x 415 x 23 mm | ~505 x 430 x 122 mm (incl. demister) | 4 units | 0.71 m² | 0.20 / 0.50 / 1.00 m/s | 8.4 / 10.5 kW | ~25 kg |
| Opel Astra H (Nissens 63028A + shroud/fan) | **42U x 800 mm** | 600 x 359 x 23 mm | ~680 x 375 x 124 mm (incl. demister) | 4 units | 0.86 m² | 0.17 / 0.41 / 0.83 m/s | 10.2 / 12.8 kW | ~28 kg |
| Ford Focus Mk2 (Nissens 62017A + 3M5H-8C607-RJ) | **42U x 800 mm** | 670 x 358 x 26 mm | ~745 x 375 x 126 mm (incl. demister) | 4 units | 0.96 m² | 0.15 / 0.37 / 0.74 m/s | 10.2 / 12.8 kW | ~31 kg |
| VW Golf V / Octavia II (Nissens 65279A + 1K0 959 455 PWM) | **42U x 800 mm** | 650 x 452 x 34 mm | ~720 x 465 x 134 mm (incl. demister) | 3 units | 0.88 m² | 0.16 / 0.40 / 0.81 m/s | 10.1 / 12.6 kW | ~30 kg |

## 3. Airflow, Demister Pressure Drop, and Condensate Rate (54 m³ Garage)

- **Brushless PWM OEM fan modules (required for 24/7 duty):** Brushed automotive fans wear out in ~3,000 to 5,000 hours (4 to 7 months continuous). Brushless PWM OEM modules (e.g., VW/Skoda 1K0 959 455, Ford Focus Mk2/Mk3 PWM, BMW E90/F30) are rated up to **40,000 hours** (~4.5 years continuous), feature soft-start, and run quietly at 15 to 35% duty (~10 to 30 W each) driven by an **ESP32** (10 to 100 Hz PWM) and a **Mean Well LRS-350-12** or **RSP-500-12** 12 V PSU.
- **Droplet-eliminator mesh pressure-drop impact:** Across 2 to 10 kW, core face velocity is **0.15 to 1.00 m/s**, well below the ~2.5 to 3.0 m/s HVAC condensate carryover threshold. Adding a removable woven AISI 304 stainless mesh (0.5 mm) or 10 to 15 mm PPI 20 demister pad behind each core adds only **~2 to 8 Pa** of air resistance, negligible for automotive puller fans.
- **Expected condensate rate (3 x 6 x 3 m = 54 m³ Polish garage, 10 °C coil surface):**

| Garage condition | Dew point | Steady-state @ 1.0 ACH (54 m³/h) | Steady-state @ 2.0 ACH (108 m³/h) | Initial pulldown peak (5 kW) |
| --- | --- | --- | --- | --- |
| Mild (20 °C, 60% RH) | 12.0 °C | 0.07 L/h | 0.14 L/h | 0.6 L/h |
| Warm summer (25 °C, 65% RH) | 18.0 °C | 0.34 L/h | 0.67 L/h | 3.1 L/h |
| Humid summer (30 °C, 75% RH) | 25.1 °C | 0.80 L/h | 1.60 L/h | 7.4 L/h |
| Extreme humid (30 °C, 80% RH) | 26.2 °C | 0.89 L/h | 1.77 L/h | 8.2 L/h |

A 16 mm vertical downcomer + 16 mm bottom gravity drain barb (or optional Sauermann Si-27 20 L/h condensate lift pump at 319 PLN) easily handles both steady infiltration and transient garage pulldown peaks.

## 4. Preliminary Weight Budget (42U Rolling Door)

| Subsystem | Estimated mass |
| --- | --- |
| 1.5 / 2.0 / 3.0 mm steel frame + caster base + AISI 304 gutters, demister frames & collector pan | 29 to 39 kg |
| 3 to 4x complete radiator + shroud + brushless fan modules (dry) + 6 to 8 L coolant | 24 to 30 kg |
| Armaflex-insulated DN25 manifolds, EPDM hoses, clamps, valves, QDCs, coolant in headers | 6 to 10 kg |
| Mean Well 12 V PSU, ESP32 controller, wiring, 4x low-profile heavy-duty casters | 5 to 7 kg |
| **Total wet rolling assembly mass** | **64 to 86 kg** |

Supported entirely on the floor by the 3.0 mm steel caster base (4x lockable 50 mm PU swivel casters rated 60 kg each = 240 kg total) and clamped to the rack rear posts with 6x toggle latches.

## 5. Revised BOM and Cost Estimate (Poland, Gross PLN / EUR)

Excludes the residential HPWH (~7,500 to 12,000 PLN) and optional outdoor dry cooler (~1,000 to 2,500 PLN).

| Category | Option 1: Budget DIY (used radiator + brushless PWM fan modules) | Option 2: Recommended DIY (new radiators + tested OEM brushless PWM fan modules) | Notes |
| --- | --- | --- | --- |
| Complete radiator + brushless PWM fan/shroud modules (4x) | 600 PLN (140 EUR) | 1,240 PLN (288 EUR) | Budget: 4x used sets (~150 PLN/ea). Recommended: 4x new cores (~800 PLN) + 4x tested used OEM brushless PWM shrouds (~440 PLN). |
| 12 V DC PSU + ESP32 PWM controller + temp sensors | 320 PLN (74 EUR) | 530 PLN (123 EUR) | Mean Well LRS-350-12 (~220 PLN) vs RSP-500-12 (410 PLN) + ESP32/MOSFET/NTC (~100 to 120 PLN) |
| Laser-cut & CNC-bent 1.5/2.0/3.0 mm steel frame + powder coat | 1,400 PLN (326 EUR) | 2,000 PLN (465 EUR) | Local Polish CNC shop (1x 2,500 x 1,250 mm sheet + 3 mm base + bending + coat) |
| Sub-dew-point condensate kit: demister mesh (AISI 304 / PPI 20), 4x stainless frames, 4x sloped AISI 304 gutters, 16 mm downcomer & brass drain barb | 320 PLN (74 EUR) | 450 PLN (105 EUR) | AISI 304 0.5 mm mesh (93 PLN/m²) or PPI 20 pad (~76 PLN/m²) + 1.5 mm AISI 304 laser/bent gutters & frames + drain tubing |
| Closed-cell elastomeric Armaflex/K-Flex pipe insulation (~6 m + tape) | 160 PLN (37 EUR) | 200 PLN (47 EUR) | 13 to 19 mm wall for DN25 manifolds & branch hoses (prevents exterior sweating) |
| Hardware, M6 rivet nuts, EPDM gasket, 4x lockable casters, 6x toggle latches | 370 PLN (86 EUR) | 520 PLN (121 EUR) | Zero hinge load; floor-supported rolling base |
| DN25 manifolds, EPDM hoses, clamps, union valves, QDCs | 650 PLN (151 EUR) | 950 PLN (221 EUR) | Parallel supply/return headers, drain/bleed ports |
| ECM circulation pump (Grundfos ALPHA1 / Wilo Yonos PICO) | 630 PLN (147 EUR) | 650 PLN (151 EUR) | 230 V variable-speed hydronic pump |
| Motorized 3-way diverting valve (Afriso AZV 643) | 470 PLN (109 EUR) | 470 PLN (109 EUR) | Mandatory DHW vs thermal dump switching |
| Expansion vessel (12 L), air separator, PRV, gauges, leak sensor | 450 PLN (105 EUR) | 550 PLN (128 EUR) | Closed-loop safety & monitoring |
| Inhibited 30% food-grade propylene glycol (~15 to 20 L) | 250 PLN (58 EUR) | 250 PLN (58 EUR) | Aluminum-safe corrosion protection |
| Optional brazed plate HX (Nordic Tec Ba-27-30 or double-wall) | 0 PLN (tank coil) | 0 to 1,100 PLN (0 to 256 EUR) | Needed only if isolating fluids or adding double-wall barrier |
| Optional condensate lift pump (Sauermann Si-27, 20 L/h) | 0 PLN (gravity drain) | 0 to 320 PLN (0 to 74 EUR) | 319 PLN gross only if garage lacks a floor drain |
| **Total DIY RDHx + Hydronic + Condensate Kit** | **~5,620 PLN (~1,307 EUR)** | **~7,810 to 9,230 PLN (~1,816 to 2,147 EUR)** | **86 to 92% cheaper than commercial RDHx** |
| Commercial RDHx benchmark (Motivair ChilledDoor alone) | 65,000 to 99,000+ PLN (15,200 to 23,100+ EUR) | 65,000 to 99,000+ PLN (15,200 to 23,100+ EUR) | Excludes CDU/chiller and adapter frame |

## Related

- [Benchmarks index](README.md)
- [Parametric 42U CAD & DXF flat patterns](../../cad/README.md)
- [RDHx concept](../architecture/rdhx-concept.md)
- [HPWH integration](../architecture/hpwh-integration.md)
- [Market and component research (baseline)](../sources/2026-12-28-market-and-component-research.md)
- [Fan module and 42U packaging research](../sources/2026-12-28-fan-module-and-42u-packaging-research.md)
- [Condensate and garage research](../sources/2026-12-28-condensate-and-garage-environment-research.md)
