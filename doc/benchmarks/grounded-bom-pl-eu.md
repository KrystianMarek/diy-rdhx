# Grounded Poland & EU Bill of Materials (42U DIY RDHx)

Reproducible, supplier-grounded Bill of Materials for the **42U DIY Rear-Door Heat Exchanger (RDHx)** with complete automotive radiator + brushless PWM fan modules, per-module droplet-eliminator mesh cassettes, sloped horizontal AISI 304 condensate gutters, and closed-cell Armaflex/Kaiflex manifold insulation.

- **Audit date:** 2026-12-28
- **Pricing basis:** Polish / EU retail prices in **PLN gross (incl. 23% VAT)**; EUR converted at **1 EUR = 4.30 PLN**.
- **CAD alignment:** Quantities and dimensions match [`cad/params.scad`](../../cad/params.scad) (`42u_600` default and `42u_800` wide preset) and the 13 CNC flat patterns in [`cad/dxf/`](../../cad/README.md).
- **Exclusions:** Residential HPWH / CWU unit (~7,500 to 12,000 PLN), optional outdoor dry cooler (~1,000 to 2,500 PLN), and optional isolating brazed plate heat exchanger (verified reference included below).

## Pricing-Basis Legend

| Tag | Meaning |
| --- | --- |
| `Verified offer` | Live Polish/EU supplier product page fetched and verified HTTP 200 OK on 2026-12-28 with listed price and SKU. |
| `Used market target` | Rotating used OEM automotive parts (Allegro, Ovoko, Omoto) where individual listings turn over daily. |
| `Quote-based target` | Custom CNC fiber-laser cutting + press-brake bending from the 13 DXFs in `cad/dxf/`, anchored to live 2026 Polish shop rate cards. |
| `Market target` | Standard local hardware/plumbing consumables (fittings, wire, fasteners) priced from typical Polish wholesale baskets. |

## 1. Executive Cost Summary (PLN Gross / EUR)

| Configuration | Budget DIY (gravity drain) | Recommended DIY (gravity drain) | Budget DIY (+ Sauermann Si-27 pump) | Recommended DIY (+ Sauermann Si-27 pump) |
| --- | --- | --- | --- | --- |
| **42U x 600 mm (default, 4x 430x415 mm cores)** | **5,845.18 PLN** (~1,359 EUR) | **7,916.75 PLN** (~1,841 EUR) | **6,164.18 PLN** (~1,434 EUR) | **8,235.75 PLN** (~1,915 EUR) |
| **42U x 800 mm (wide, 4x 602x369 mm cores)** | **6,069.18 PLN** (~1,411 EUR) | **8,202.75 PLN** (~1,908 EUR) | **6,388.18 PLN** (~1,486 EUR) | **8,521.75 PLN** (~1,982 EUR) |

### Subsystem Breakdown (42U x 600 mm, Gravity Drain)

| Subsystem | Budget DIY (PLN) | Recommended DIY (PLN) |
| --- | --- | --- |
| 1. Automotive radiator cores & brushless PWM fan modules | 804.00 | 1,104.00 |
| 2. 12 V power & ESP32 PWM control | 453.72 | 705.13 |
| 3. Sub-dew-point condensate & demister media (excl. optional pump) | 253.43 | 273.65 |
| 4. Cold-side closed-cell pipe insulation | 137.35 | 177.35 |
| 5. Hydronics & closed propylene glycol loop | 2,266.90 | 2,798.24 |
| 6. Mechanical frame, hardware & Polish CNC laser/bending | 1,929.78 | 2,858.38 |
| **Total (42U x 600 mm, gravity drain)** | **5,845.18 PLN** | **7,916.75 PLN** |
| Optional: Sauermann Si-27 condensate lift pump (if no floor drain) | +319.00 | +319.00 |

## 2. Critical Sourcing Catch: VW Polo 9N / Fabia 6Y Fans vs. Brushless PWM

During live SKU verification, two important compatibility catches emerged for the default `42u_600` preset:

1. **Core size verification:** Some Polo/Golf catalog listings (such as `NRF 53425`) are 647 x 440 mm cores that do **not** fit a 600 mm wide rack. The verified compact 430 x 415 x 23 mm core with 32 mm ports is **Valeo 732863** (166.00 PLN gross), with drop-in budget alternatives **NRF 53021A** (129.00 PLN) and **Van Wezel 76002005** (94.00 PLN) on the same `e-autoparts.pl` listing.
2. **Brushed vs. brushless PWM fans:** Factory VW Polo 9N / Skoda Fabia 6Y radiator fans (`6Q0 959 455`) are **3-pin brushed 2-speed resistor fans**, not 4-pin brushless PWM modules. Brushed fans wear out in ~3,000 to 5,000 hours of continuous 24/7 duty. Therefore, even on `42u_600`, pair the compact 430 x 415 mm cores with **4-pin OEM brushless PWM fans** (VW/Skoda `1K0 959 455` / `6R0 959 455` family, 320 to 360 mm) mounted to the laser-cut module baffle rather than buying used Polo 9N brushed fans. Bench-test one fan module with an ESP32 (10 to 100 Hz PWM) before purchasing all four.

## 3. Itemised BOM by Subsystem

### Subsystem 1: Automotive Radiator Cores & Brushless PWM Fan Modules

#### Option A: 42U x 600 mm Preset (Default, 4 Modules, 0.71 m² Total Core Area)

| Item & Exact Spec | Qty | Budget DIY (PLN) | Recommended DIY (PLN) | Basis | Verified PL/EU Supplier Offer |
| --- | --- | --- | --- | --- | --- |
| Compact aluminum radiator core, 430 x 415 x 23 mm, Ø32 mm ports (Recommended: **Valeo 732863** @ 166.00 PLN; Budget: **Van Wezel 76002005** @ 94.00 PLN, alt **NRF 53021A** @ 129.00 PLN) | 4 | 376.00 | 664.00 | `Verified offer` | [e-autoparts.pl: Valeo 732863 (Warsaw pickup)](https://e-autoparts.pl/valeo-732863-chlodnica-uklad-chlodzenia-silnika-p-89720.html) |
| 4-pin PWM puller fan module (`1K0 959 455` family; Budget: **YSPARTS EC0006** @ 107.00 PLN; Recommended: bench-tested used OEM Bosch/Siemens `1K0 959 455` @ ~110.00 PLN) | 4 | 428.00 | 440.00 | `Verified offer` / `Used market target` | [e-autoparts.pl: YSPARTS EC0006 (1K0 959 455)](https://e-autoparts.pl/ysparts-ec0006-wentylator-chlodnicy-vw-golf-v-touran-03-p-2817718.html) |
| **Subsystem 1 Subtotal (42U x 600 mm)** | | **804.00** | **1,104.00** | | |

#### Option B: 42U x 800 mm Preset (Wide, 4 Modules, 0.86 m² Core Area; Alt: 3x Golf V)

| Item & Exact Spec | Qty | Budget DIY (PLN) | Recommended DIY (PLN) | Basis | Verified PL/EU Supplier Offer |
| --- | --- | --- | --- | --- | --- |
| Wide aluminum radiator core, 602 x 369 x 23 mm (Recommended: **Nissens 63028A** Opel Astra H @ 175.00 PLN; Budget: used OEM cores @ ~100.00 PLN) | 4 | 400.00 | 700.00 | `Used market target` / `Verified offer` | [e-autoparts.pl: Nissens 63028A (Warsaw pickup)](https://e-autoparts.pl/nissens-63028a-chlodnica-uklad-chlodzenia-silnika-p-110741.html) |
| *Alternative `42u_800_golf` (3-module stack):* **Nissens 65279A** VW Golf V / Octavia II (650 x 452 x 34 mm) @ 266.00 PLN x 3 = 798.00 PLN | (3) | *(alt)* | *(798.00)* | `Verified offer` | [2407.pl: Nissens 65279A](https://2407.pl/nissens-brand/chlodnica-silnika-65279a-20523731/) |
| 4-pin OEM brushless PWM fan + shroud (`1K0 959 455` / `1K0 121 207`; Budget: **YSPARTS EC0006** @ 107.00 PLN; Recommended: used OEM Bosch/Siemens @ ~110.00 PLN) | 4 | 428.00 | 440.00 | `Verified offer` / `Used market target` | [e-autoparts.pl: YSPARTS EC0006](https://e-autoparts.pl/ysparts-ec0006-wentylator-chlodnicy-vw-golf-v-touran-03-p-2817718.html) |
| **Subsystem 1 Subtotal (42U x 800 mm)** | | **828.00** | **1,140.00** | | |

### Subsystem 2: 12 V Power & ESP32 PWM Control

| Item & Exact Spec | Qty | Budget DIY (PLN) | Recommended DIY (PLN) | Basis | Verified PL/EU Supplier Offer |
| --- | --- | --- | --- | --- | --- |
| 12 V DC PSU (Budget: **Mean Well LRS-350-12** 350 W / 29 A @ 230.00 PLN; Recommended: **Mean Well RSP-500-12** 500 W / 41.7 A with active PFC @ 451.41 PLN) | 1 | 230.00 | 451.41 | `Verified offer` | [zadar.pl: LRS-350-12](https://zadar.pl/zasilacz-impulsowy-mean-well-lrs-350-12) · [zasilacze-meanwell.pl: RSP-500-12](https://www.zasilacze-meanwell.pl/1127-rsp-500-12-zasilacz-impulsowy-500w-12v-417a.html) |
| Wi-Fi/BLE microcontroller: **ESP32-DevKitC-32E** | 1 | 71.99 | 71.99 | `Verified offer` | [kamami.pl: ESP32-DevKitC-32E](https://kamami.pl/esp8266/1193810-zestaw-rozwojowy-wifi-80211-bgn-24-ghz-esp32-devkitc-32e-5906623490202.html) |
| 4-channel PWM level-shifter / driver: **4-ch IRF540 MOSFET Module** (3.3 to 5 V logic input) | 1 | 14.18 | 14.18 | `Verified offer` | [kamami.pl: 4-ch IRF540 MOSFET Module](https://kamami.pl/moduly-z-wyjsciami-mocy/233503-modul-mocy-z-czterema-tranzystorami-mosfet-irf540-5906623473106.html) |
| Waterproof temperature probes (supply, return, ambient): **DS18B20 Waterproof Probe** @ 25.85 PLN | 3 | 77.55 | 77.55 | `Verified offer` | [kamami.pl: DS18B20 Waterproof Probe](https://kamami.pl/czujniki-temperatury/564818-wodoodporny-czujnik-temperatury-ds18b20-5906623456093.html) |
| 12 V blade fuse block, 12 AWG silicone/automotive cable, WAGO 221 connectors, cable glands | 1 lot | 60.00 | 90.00 | `Market target` | Polish electrical wholesale (TME / local) |
| **Subsystem 2 Subtotal** | | **453.72** | **705.13** | | |

### Subsystem 3: Sub-Dew-Point Condensate & Droplet-Eliminator Kit

Note: The laser-cut and bent **1.5 mm AISI 304 stainless steel sloped gutters (4x) and demister retaining frames (4x)** are bundled into the single Polish CNC fabrication package in Subsystem 6 below.

| Item & Exact Spec | Qty | Budget DIY (PLN) | Recommended DIY (PLN) | Basis | Verified PL/EU Supplier Offer |
| --- | --- | --- | --- | --- | --- |
| Droplet-eliminator media (Budget: **15 mm Reticulated PPI 20 Foam** 2000 x 1250 mm sheet = 2.5 m² @ 190.28 PLN; Recommended: **AISI 304 Woven Mesh 0.50 mm** 1.5 m² @ 127.00 PLN/m² = 190.50 PLN) | 1 lot | 190.28 | 190.50 | `Verified offer` | [pureventfilters.eu: PPI 20 15mm Foam](https://pureventfilters.eu/pl/wlokniny-maty-filtracyjne/2242-mata-gabka-filtracyjna-pianka-filtracyjna-ppi20-grubosc-15mm.html) · [siatkitkane.com.pl: AISI 304 0.50 mm Mesh](https://siatkitkane.com.pl/siatka-tkana-nierdzewna-aisi-304-oczko-050mm-500-mikronow.html) |
| Flexible 16 mm condensate drain tubing: **Bonomini 16 mm (`7892PP18C0`)** @ 5.63 PLN/m | 5 m | 28.15 | 28.15 | `Verified offer` | [coolstore.pl: Bonomini 16 mm Condensate Hose](https://www.coolstore.pl/product-pol-6084-BONOMINI-Waz-do-odplywu-skroplin-16mm-7892PP18C0.html) |
| 16 mm brass rear drain bulkhead barb, 16 mm PVC vertical downcomer tees/elbows, stainless clamps | 1 lot | 35.00 | 55.00 | `Market target` | Local Polish plumbing wholesale |
| **Subsystem 3 Subtotal (gravity drain)** | | **253.43** | **273.65** | | |
| *Optional:* Condensate lift pump (if garage lacks floor drain): **Sauermann Si-27** (20 L/h, 20 dBA) | 0 or 1 | +319.00 | +319.00 | `Verified offer` | [klima-sklep.pl: Sauermann Si-27](https://klima-sklep.pl/pompki-skroplin/25634-pompka-skroplin-sauermann-si-27.html) |

### Subsystem 4: Cold-Side Closed-Cell Pipe Insulation

| Item & Exact Spec | Qty | Budget DIY (PLN) | Recommended DIY (PLN) | Basis | Verified PL/EU Supplier Offer |
| --- | --- | --- | --- | --- | --- |
| Closed-cell elastomeric insulation for DN25 (33.7 mm OD) vertical headers: **Kaiflex ST s2 35/13 mm** @ 9.47 PLN per 2 m stick | 5 sticks (10 m) | 47.35 | 47.35 | `Verified offer` | [instalator24.pl: Kaiflex ST s2 35/13 mm](https://instalator24.pl/pl/products/otulina-kauczukowa-35-13-kaiflex-st-s2-11726.html) |
| Self-adhesive closed-cell elastomeric tape (15 m roll), contact adhesive, and 19 mm branch hose sleeves | 1 lot | 90.00 | 130.00 | `Market target` | Polish HVAC wholesale (Armaflex / K-Flex ST) |
| **Subsystem 4 Subtotal** | | **137.35** | **177.35** | | |

### Subsystem 5: Hydronics & Closed Propylene Glycol Loop

| Item & Exact Spec | Qty | Budget DIY (PLN) | Recommended DIY (PLN) | Basis | Verified PL/EU Supplier Offer |
| --- | --- | --- | --- | --- | --- |
| ECM variable-speed circulation pump (DN25, 180 mm, 3 m³/h, 6.1 m head): **Wilo Atmos PICO 25/1-6 180 mm** | 1 | 560.14 | 560.14 | `Verified offer` | [sklepinstalacyjny24.pl: Wilo Atmos PICO 25/1-6](https://sklepinstalacyjny24.pl/pompy-obiegowe/6192-elektroniczna-pompa-obiegowa-wilo-atmos-pico-25-1-6-180mm-230v.html) |
| Motorized 3-way diverting valve (DHW vs. thermal dump, DN25, G1", Kvs 8): **Afriso AZV 643 DN25** | 1 | 435.00 | 435.00 | `Verified offer` | [doroz.pl: Afriso AZV 643 DN25](https://doroz.pl/zawor-strefowy-3-drogowy-afriso-azv-643-dn25-kvs8) |
| Diaphragm expansion vessel (12 L, 4 bar, R 3/4"): **Reflex N 12** | 1 | 205.46 | 205.46 | `Verified offer` | [sklepinstalacyjny24.pl: Reflex N 12](https://sklepinstalacyjny24.pl/naczynia-wzbiorcze-cwu/5833-reflex-n-12-naczynie-wzbiorcze-c-o-12l-4-bar-r-3-4.html) |
| Closed-loop safety group (3 bar PRV, gauge, auto air vent, vessel quick-coupling): **Afriso BSS 3 bar** | 1 | 225.00 | 225.00 | `Verified offer` | [doroz.pl: Afriso BSS 3 bar Safety Group](https://doroz.pl/pl/products/maszynownia/bojlery-i-zbiorniki/grupy-bezpieczenstwa/afriso-grupa-bezpieczenstwa-do-naczynia-co-3-bar-z-szybkozlaczem-6089) |
| Food-grade inhibited propylene glycol (20 L, PZH certified; Budget: **Gliquid ECO-line -35 °C** @ 179.00 PLN; Recommended: **Boryszew Ergolid EKO -20 °C 37%** @ 440.34 PLN gross / 358.00 PLN net) | 20 L | 179.00 | 440.34 | `Verified offer` | [glikolsklep.pl: Gliquid ECO-line 20L](https://glikolsklep.pl/glikol-propylenowy/plyn-glikol-propylenowy-15c-20l-eko/) · [chlodnictwo-sklep.pl: Ergolid EKO 20L](https://www.chlodnictwo-sklep.pl/pl/plyny-na-bazie-glikolu-propylenowego-eko/72-glikol-propylenowy-ergolid-eko-20-37-20-litrow.html) |
| Radiator branch coolant hose (32 mm ID, +120 °C, 20 bar): **Semperit EPDM DN32x6** @ 94.10 PLN/m | 3 m | 282.30 | 282.30 | `Verified offer` | [sklep.hydron.com.pl: Semperit EPDM DN32](https://sklep.hydron.com.pl/waz-do-powietrza-i-wody-epdm-dn32-semperit) |
| DN25 manifold headers, tees, union ball valves, brass bleed/drain valves, stainless hose clamps & QDCs | 1 lot | 380.00 | 650.00 | `Market target` | Local Polish plumbing wholesale |
| **Subsystem 5 Subtotal** | | **2,266.90** | **2,798.24** | | |
| *Optional (not in baseline):* Isolating 30-plate BPHE (65 kW, 0.81 m², 1 1/4"): **Nordic Tec Ba-27-30** | 0 or 1 | *(+674.99)* | *(+674.99)* | `Verified offer` | [nordic-sklep.pl: Nordic Tec Ba-27-30](https://nordic-sklep.pl/seria-ba-27-1-14/84-wymiennik-ciepla-ba-27-30-54-30-65kw.html) |

### Subsystem 6: Mechanical Frame, Hardware & Polish CNC Sheet-Metal Fabrication

| Item & Exact Spec | Qty | Budget DIY (PLN) | Recommended DIY (PLN) | Basis | Verified PL/EU Supplier Offer |
| --- | --- | --- | --- | --- | --- |
| CNC fiber-laser cutting + press-brake bending for all 13 DXFs in `cad/dxf/` (1.5/2.0 mm DC01/S235 frame & baffles, 3.0 mm caster base, 1.5 mm AISI 304 gutters & demister frames; Recommended includes powder coat on carbon steel) | 1 set (`42u_600`) | 1,550.00 | 2,150.00 | `Quote-based target` | [cutitfast.pl](https://cutitfast.pl/ciecie-laserem-cennik) · [marketstal.com](https://marketstal.com/) · [metalltechnik.me](https://metalltechnik.me/giecie-i-ciecie-blachy/) |
| *Wide preset delta (`42u_800`):* +15% sheet & bending area | *(delta)* | *(+200.00)* | *(+250.00)* | `Quote-based target` | Same 3 Polish CNC shops |
| Lockable heavy-duty swivel PU casters (4x 70 kg = 280 kg total; Recommended: **Elesa+Ganter RE.C6-060-SBF** @ 72.15 PLN; Budget: standard 50 mm 60 kg lockable casters @ ~30.00 PLN) | 4 | 120.00 | 288.60 | `Market target` / `Verified offer` | [ebmia.pl: Elesa+Ganter RE.C6-060-SBF](https://www.ebmia.pl/kola-do-zastosowan-ogolnych-obudowa-z-blachy-stalowej-rec6-sbf-obudowa-skretna-z-plyta-montazowa-z-blokada/142992-kolko-obrotowe-fi-60mm-poliuretanowe-z-hamulcem-z-plyta-montazowa-nosnosc-70-kg-rec6-060-sbf.html) |
| Adjustable toggle latches for rear-post clamping (Budget: zinc-plated @ ~25 PLN; Recommended: stainless @ ~45 PLN; verified marine/industrial stainless refs: Boatshop 3067 @ 95.01 PLN, Elesa+Ganter GN 851 @ 231.42 PLN) | 6 | 150.00 | 270.00 | `Market target` | Ref: [boatshop.pl: 3067](https://boatshop.pl/zamkniecia/3067-zamek-podlogowy-regulowany-nierdzewny.html) · [ebmia.pl: GN 851](https://www.ebmia.pl/zapiecia-gn-851-ni-stal-nierdzewna/211058-zapiecie-gn-851-160-t2-ni-stal-nierdzewna.html) |
| Self-adhesive closed-cell EPDM D-profile perimeter seal (10 x 12 mm) @ 6.63 PLN/m | 6 m | 39.78 | 39.78 | `Verified offer` | [samoprzylepne.net: EPDM D-profile 10x12 mm](https://samoprzylepne.net/uszczelka-samoprzylepna-epdm-profil-D-biala-10-x-12-mm) |
| M6/M8 stainless fasteners, M6 rivet nuts, neutral sanitary silicone sealant | 1 lot | 70.00 | 110.00 | `Market target` | Local Polish fastener supplier |
| **Subsystem 6 Subtotal (42U x 600 mm)** | | **1,929.78** | **2,858.38** | | |
| **Subsystem 6 Subtotal (42U x 800 mm)** | | **2,129.78** | **3,108.38** | | |

## 4. Verified Polish CNC Laser-Cutting & Bending Shops

All 13 flat patterns in `cad/dxf/` are grouped into three zero-overlap material zones (1.5/2.0 mm DC01/S235 steel, 3.0 mm steel caster base, and 1.5 mm AISI 304 stainless gutters + demister frames):

1. **[Cut It Fast](https://cutitfast.pl/ciecie-laserem-cennik):** Instant online DXF uploader with published 2026-12-26 rate card (1.5 mm black steel 170 PLN/m² + 3.44 PLN/m cut gross; 2.0 mm 185 PLN/m² + 4.18 PLN/m; 3.0 mm 211 PLN/m² + 6.15 PLN/m; 2.0 mm stainless 339 PLN/m² + 12.92 PLN/m; 49 PLN net minimum order).
2. **[Marketstal](https://marketstal.com/):** 6 kW fiber laser (3,000 x 1,500 mm bed) + 3,000 mm CNC press brake + MIG/TIG welding; 24-hour DXF quotes, 350 PLN net minimum, nationwide courier shipping in Poland.
3. **[Metall Technik](https://metalltechnik.me/giecie-i-ciecie-blachy/):** Sheet-metal laser cutting and press-brake bending reference (4 to 15 PLN net per bend depending on length and thickness).

## 5. Reproducibility & Pre-Order Checklist

1. Measure the exact 42U rack width (600 mm vs 800 mm), rear opening height, and rear aisle clearance (door depth is 275 mm).
2. Order **1x radiator core + 1x 4-pin OEM brushless PWM fan (`1K0 959 455`) + ESP32 + Mean Well PSU** first to verify PWM speed control (10 to 100 Hz) and mounting-ear coordinates before locking `cad/params.scad`.
3. Regenerate DXFs with `./cad/build.sh` and upload all 13 files in `cad/dxf/` to Cut It Fast and Marketstal for binding quotes.
4. Check whether the garage has a gravity floor drain; if not, include the **Sauermann Si-27** lift pump (+319.00 PLN gross).
