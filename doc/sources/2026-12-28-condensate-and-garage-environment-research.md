# Source: Sub-Dew-Point Condensate, Demister Mesh, and Garage Sizing Research (28 Dec 2026)

Immutable capture of Polish component pricing for droplet-eliminator meshes, closed-cell elastomeric pipe insulation, and condensate lift pumps, plus exact psychrometric condensate calculations for a single-car garage (3 x 6 x 3 m = 54 m³) gathered on 28 Dec 2026. Exchange rate: 1 EUR = 4.30 PLN.

## Droplet-Eliminator / Demister Media (Poland, Gross PLN)

- **Woven AISI 304 stainless steel wire mesh (0.5 mm / 500 um aperture):** **93.00 PLN/m² gross** (46.50 PLN per 0.5 m² / 37.80 PLN net) at [siatkitkane.com.pl](https://siatkitkane.com.pl/siatka-tkana-nierdzewna-aisi-304-oczko-05mm-500-mikronow.html). 1.0 m² covers all 4 radiator modules on both 600 mm (0.71 m²) and 800 mm (0.86 m²) doors.
- **Reticulated PU/PP open-cell demister / filter foam PPI 20 (15 mm thick, 97% open pores, washable):** **190.28 PLN gross** per 2,000 x 1,250 mm sheet (2.5 m², ~76 PLN/m²) at [pureventfilters.eu](https://pureventfilters.eu/pl/wlokniny-maty-filtracyjne/2242-mata-gabka-filtracyjna-pianka-filtracyjna-ppi20-grubosc-15mm.html).
- **HVAC carryover physics:** Standard chilled-water cooling coils remain below droplet carryover threshold up to ~2.5 to 3.0 m/s face velocity. Our 42U RDHx operates at **0.17 to 1.00 m/s** across 2 to 10 kW, keeping natural entrainment low and demister pressure drop modest (~2 to 8 Pa at 0.2 to 1.0 m/s).

## Pipe Insulation and Optional Condensate Lift Pump (Poland, Gross PLN)

- **Closed-cell elastomeric pipe insulation (K-Flex ST / Armaflex ACE, 13 to 19 mm wall for 35 mm / DN25 pipe):** ~20 to 32 PLN/m gross in Poland (Allegro / Polish HVAC wholesalers, Dec 2026); ~6 m of tubing plus elastomeric seam tape totals ~160 to 200 PLN gross for both vertical manifolds and branch hoses.
- **Optional condensate lift pump (Sauermann Si-27, 20 L/h):** **319.00 PLN gross** (259.35 PLN net) at [klima-sklep.pl](https://klima-sklep.pl/pompki-skroplin/25634-pompka-skroplin-sauermann-si-27.html), needed only if the garage lacks a floor drain or gravity discharge line.

## Psychrometric Condensate Rate (Single-Car Garage: 3 x 6 x 3 m = 54 m³)

Calculated using Magnus-Tetens saturation vapor pressure at 101.325 kPa assuming sub-dew-point coil surface at 10 °C:

| Garage ambient condition | Dew point | Moisture delta (dW to 10 °C sat.) | Steady condensate @ 1.0 ACH (54 m³/h infiltration) | Steady condensate @ 2.0 ACH (108 m³/h infiltration) | Transient initial pulldown peak (5 kW, 1,000 m³/h) |
| --- | --- | --- | --- | --- | --- |
| Mild garage (20 °C, 60% RH) | 12.0 °C | 1.10 g/kg | 0.07 L/h | 0.14 L/h | 0.6 L/h |
| Warm summer (25 °C, 65% RH) | 18.0 °C | 5.26 g/kg | 0.34 L/h | 0.67 L/h | 3.1 L/h |
| Humid summer (30 °C, 75% RH) | 25.1 °C | 12.52 g/kg | 0.80 L/h | 1.60 L/h | 7.4 L/h |
| Extreme humid (30 °C, 80% RH) | 26.2 °C | 13.91 g/kg | 0.89 L/h | 1.77 L/h | 8.2 L/h |

In an enclosed 54 m³ garage, sub-dew-point operation rapidly dehumidifies and chills the entire room air volume; steady-state condensate is governed by outdoor air infiltration (~0.1 to 1.8 L/h), well within the capacity of a 16 mm gravity drain or a 20 L/h lift pump.

## Related

- [RDHx concept](../architecture/rdhx-concept.md)
- [HPWH integration](../architecture/hpwh-integration.md)
- [Radiator and BOM estimate](../benchmarks/radiator-and-bom-estimate.md)
