# Residential Heat Pump Water Heater (HPWH / CWU) Integration

Engineering analysis of coupling the DIY RDHx coolant loop to a residential heat pump water heater (CWU) in Poland/EU, including sub-dew-point garage operation.

## 1. The Two Fundamental Constraints

Before selecting hardware, two physical realities govern any server-to-DHW heat recovery design:

1. **Temperature mismatch:** Server rear exhaust is typically 30 to 40 °C, which limits RDHx return coolant to roughly **24 to 34 °C**. Residential domestic hot water (DHW / CWU) must be stored at **50 to 55 °C** (with periodic 60 °C Legionella cycles). Therefore, the RDHx loop **cannot directly heat a DHW tank to final temperature**; it can only pre-heat cold mains water (~10 °C) or feed the evaporator of a water-to-water heat pump.
2. **Daily energy mismatch (critical):** Heating a 250 L DHW tank from 10 °C to 55 °C absorbs only **13.1 kWh** (300 L absorbs **15.7 kWh**). A 24/7 server rack produces far more energy per day:

| Continuous rack load | Daily heat output | Max share absorbed by 250 L DHW cycle (13.1 kWh) | Remaining heat that must be dumped |
| --- | --- | --- | --- |
| 2 kW (homelab baseline) | 48 kWh/day | 27% | 34.9 kWh/day |
| 5 kW (mid-density AI/GPU) | 120 kWh/day | 11% | 106.9 kWh/day |
| 10 kW (high-density) | 240 kWh/day | 5% | 226.9 kWh/day |

**Conclusion:** A residential DHW tank cannot be the sole heat sink for a 24/7 rack. An **automated thermal dump / fail-safe bypass** is mandatory so server cooling continues uninterrupted when the DHW tank is satisfied (55 °C) or during low hot-water usage.

## 2. Coupling Topologies Compared

### Topology 1: Direct Pre-Heat via HPWH Secondary Coil (Recommended Starting Point)

The RDHx loop circulates through the lower secondary spiral coil (`wężownica`) of an air-to-water HPWH (such as Galmet Basic 270 L with 1.0 m² coil, Atlantic Explorer 200 Coil, or Ariston Nuos Plus 250 SYS), or through a dedicated 100 to 150 L pre-heat buffer tank upstream of the HPWH cold inlet.

- **How it works:** Cold mains water (~10 °C) enters the bottom of the tank. The RDHx loop pre-heats the lower zone while cold draws temporarily supply 10 to 16 °C coolant back to the RDHx (handled safely by the sub-dew-point demister and condensate gutters). The HPWH compressor lifts the upper zone to 55 °C, cutting compressor runtime by roughly 25 to 35% per draw cycle.
- **Potable water safety:** Use food-grade inhibited propylene glycol and verify EN 1717 rules (or add an intermediate double-wall plate heat exchanger such as Alfa Laval CBH18DW).

### Topology 2: Water-to-Water CWU Heat Pump (Best Active Cooling Performance)

The RDHx loop feeds the **evaporator (source side)** of a brine/water-to-water DHW heat pump (e.g., Ochsner Europa Mini EWP) via a brazed plate heat exchanger (e.g., Nordic Tec Ba-27-30, 0.81 m²).

- **How it works:** The heat pump actively chills the RDHx supply water (down to **10 to 18 °C**, sub-dew-point capable) while lifting heat to **55 to 60 °C** DHW at high efficiency (COP typically 4.0 to 5.0+). Because the rack is in a 54 m³+ garage and the RDHx captures condensate, chilling below dew point also cools and dehumidifies the garage.
- **Watch-outs:** Still requires a 3-way diverting valve + thermal dump when the DHW tank reaches 55 °C, and a mixing valve if the heat pump caps evaporator inlet temperature at 20 to 25 °C.

### Topology 3: Hybrid / Air-Side Room Capture (Fallback)

If an air-source HPWH draws intake air from the same garage, it can harvest residual room heat while the RDHx loop dumps bulk server load outdoors.

## 3. Recommended Hydraulic Loop and Mandatory Thermal Dump

A single Armaflex-insulated closed primary loop (30% food-grade propylene glycol + aluminum-safe corrosion inhibitor) serves the RDHx door via a variable-speed ECM pump (Grundfos ALPHA1 L 25-40 or Wilo Yonos PICO 25/1-6). A motorized 3-way diverting valve (Afriso AZV 643) routes warm return coolant to the HPWH coil/plate HX when the DHW tank bottom is cooler than RDHx return by at least 3 K, and diverts to the **secondary thermal dump** whenever the DHW tank is hot.

```mermaid
flowchart LR
  RDHx["DIY RDHx Door (Sub-Dew-Point Capable + Demister & Gutters)"] --> Pump["ECM Circulation Pump"]
  Pump --> Valve["Motorized 3-Way Diverting Valve"]
  Valve -->|"DHW Tank Cool (T_return > T_tank + 3 K)"| HPWH["HPWH Coil or Double-Wall Plate HX"]
  Valve -->|"DHW Satisfied or Fail-Safe"| Dump["Thermal Dump (Outdoor Dry Cooler / Space Heat)"]
  HPWH --> Return["Insulated Return Header + Expansion Vessel + Air Separator"]
  Dump --> Return
  Return -->|"T_supply 10 to 22 C (Sub-Dew-Point OK)"| RDHx
```

## 4. Sub-Dew-Point Operation and Condensate Safety (Garage Environment)

Unlike an un-drained data center door that must strictly stay above dew point, this DIY RDHx is **explicitly engineered to operate below the garage dew point** (e.g., 10 to 16 °C supply during cold mains draws or active heat-pump chilling):

- **Droplet containment:** Per-module removable AISI 304 / PPI 20 demister meshes block mist carryover from exiting the cores into the puller fans or room.
- **Per-module drainage:** Sloped AISI 304 horizontal condensate gutters beneath every radiator feed a vertical 16 mm downcomer into the sealed bottom collector pan (16 mm gravity drain barb, or optional Sauermann Si-27 20 L/h condensate lift pump if no floor drain exists).
- **Sweat prevention:** All cold DN25 manifolds and EPDM hoses are jacketed in 13 to 19 mm closed-cell Armaflex/K-Flex insulation, and the top 12 V PSU / ESP32 bay sits above a sealed moisture barrier shelf.
- **Fail-safe & leak protection:** Spring-return or fail-safe 3-way valve defaults to the thermal dump on fault; bottom collector pan includes a high-water / leak sensor wired to an alert and pump cutoff, plus an expansion vessel (12 L), automatic air bleeds, and a 2.5 bar PRV.

## Related

- [RDHx concept](rdhx-concept.md)
- [Radiator and BOM estimate](../benchmarks/radiator-and-bom-estimate.md)
- [Feasibility questions](../considerations/feasibility-questions.md)
- [Condensate and garage research](../sources/2026-12-28-condensate-and-garage-environment-research.md)
