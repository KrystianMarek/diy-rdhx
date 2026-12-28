# Source: Automotive Fan Module and 42U Packaging Research (28 Dec 2026)

Immutable capture of component specifications, PWM control parameters, and Poland/EU pricing for complete automotive radiator + factory shroud/fan modules and 12 V DC power supplies gathered on 28 Dec 2026. Exchange rate used for indicative conversions: 1 EUR = 4.30 PLN.

## Brushed vs. Brushless PWM Automotive Cooling Fans (24/7 Duty)

- **Brushed automotive radiator fans:** Rely on mechanical carbon brushes sliding on a commutator. Typical service life is ~3,000 hours (up to 5,000 to 10,000 hours max), which equates to only 4 to 7 months of continuous 24/7 server duty. Also draw high startup inrush current and run louder at fixed 1- or 2-speed resistor steps. Sources: [Hemmings cooling fan guide](https://www.hemmings.com/stories/whats-in-a-radiator-cooling-fan/), [OffroadXtreme / SPAL USA](https://www.offroadxtreme.com/news/why-a-modern-spal-brushless-fan-outlasts-standard-electric-units/).
- **Brushless PWM automotive fan modules (BLDC):** Eliminate mechanical brushes and integrate an onboard soft-start PWM driver. Rated up to **40,000 hours** (~4.5 years continuous 24/7 operation), ramp smoothly without inrush spikes, and follow the fan affinity laws so running at 20 to 35% speed draws only a small fraction of rated 150 to 400 W full-load power (~10 to 30 W per module). Source: [OffroadXtreme / SPAL USA](https://www.offroadxtreme.com/news/why-a-modern-spal-brushless-fan-outlasts-standard-electric-units/).

## OEM PWM Control Interface (ESP32 / Arduino Compatible)

- **VW / Skoda / Audi 2004+ electronically controlled cooling fans (e.g., OEM 1K0 959 455 / shroud 1K0 121 207):** 4-pin interface: (1) Terminal 30 +12 V battery power, (2) Key ON +12 V enable, (3) PWM control signal from ECM, (4) Ground. Speed scales with PWM duty cycle (e.g., 25% key-on idle, 50% low speed, 75% high speed). Fail-safe behavior: if Key ON is powered and the PWM signal is lost, the fan defaults to running constantly. Source: [Vehicle Service Pros / Mitchell 1 VW Cooling Fan Bulletin](https://www.vehicleservicepros.com/tsbs/article/53093936/fixing-volkswagen-cooling-fans).
- **Low-frequency automotive PWM standard (Mercedes / BMW / VAG / Ford):** Typical OEM fan controllers accept a low-frequency 10 Hz to 100 Hz PWM signal (0 to 90% duty cycle) at 5 V or 12 V logic, directly drivable by an ESP32/Arduino via a simple open-collector transistor/MOSFET stage. Source: [Arduino Forum 10 Hz PWM automotive fan controller](https://forum.arduino.cc/t/10hz-pwm-automotive-fan/903882).

## Complete Fan + Shroud Module Pricing in Poland (Gross PLN)

| Candidate | Part reference | Condition | Price (PL, gross) | Source |
| --- | --- | --- | --- | --- |
| Ford Focus Mk2 fan + shroud + module | OEM 3M5H-8C607-RJ / 1530980 | Used (certified dismantler) | 75.95 PLN | [GlobalParts.com.pl](https://globalparts.com.pl/wentylatory-i-obudowy-wentylatorow/3M5H-8C607-RJ/ford-focus-mk2-wentylator-chlodnicy-z-obudowa-3m5h-8c607-rj) |
| Skoda Octavia II / VW Golf V electric fan + shroud | OEM 1K0121207AS / 1K0959455 | Used (EU/PL dismantler) | 105.40 PLN | [Ovoko.pl](https://ovoko.pl/czesci-samochodowe/rdj31758-1k0121207as) |
| Hyundai i30 / Kia Cee'd fan + shroud | NRF 470004 | New aftermarket | 433.00 PLN | [e-autoparts.pl](https://e-autoparts.pl/nrf-470004-wentylator-chlodnicy-z-obudowa--p-4057976.html) |
| VW Golf VII 400 W fan + shroud (445 mm, 7-blade) | Aftermarket (Zarge) | New aftermarket | 685.11 PLN (557.00 PLN net) | [NordaParts.pl](https://nordaparts.pl/wentylator-chlodnicy-golf-vii-12-z-obud--837,60055,1tyc) |

## Compact Radiator Dimensions for 42U x 600 mm Racks

- **Skoda Fabia (6Y) / VW Polo (9N) aluminum radiator:** Core **430 x 415 x 23 mm** (0.178 m² core face area). With plastic end tanks (~37.5 mm each side), overall width is ~505 mm, fitting cleanly inside a 600 mm wide 42U door frame with ~47 mm side clearance per side and rearward-facing hose spigots. Stacking 4 modules vertically requires ~1,756 mm height, fitting inside a 2,000 mm 42U rolling cabinet with bottom drip tray and top 12 V electronics bay. Source: [Samochodowi.com](https://samochodowi.com/produkt/skoda-fabia-99-07-vw-polo-9n-01-09-chlodnica-wody/).

## Industrial 12 V DC Power Supplies (Poland, Gross PLN)

- **Mean Well LRS-350-12** (350 W, 12 V DC, 29 A): ~195 to 290 PLN gross in Poland (sufficient for 4 modules running at typical 15 to 40% homelab PWM duty, ~40 to 140 W total). Source: Allegro / Polish electronics distributors (Dec 2026).
- **Mean Well RSP-500-12** (500.4 W, 12 V DC, 41.7 A, active PFC, remote on/off): **409.59 PLN gross** (333.00 PLN net) at [zasilacze-meanwell.pl](https://www.zasilacze-meanwell.pl/1127-rsp-500-12-zasilacz-impulsowy-500w-12v-417a.html) (provides ample headroom for 3 to 4 brushless PWM modules even during high-load thermal transients).

## Related

- [Market and component research (baseline)](2026-12-28-market-and-component-research.md)
- [Radiator and BOM estimate](../benchmarks/radiator-and-bom-estimate.md)
- [RDHx concept](../architecture/rdhx-concept.md)
