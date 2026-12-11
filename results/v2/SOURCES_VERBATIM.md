# Verbatim Primary Statutory Sources — Track 3 (Phase C)

> **Authoritative source:** [Retsinformation.dk](https://www.retsinformation.dk/) (Civilstyrelsen) and [Skatteministeriet](https://skm.dk/) (for CPI-indexed annual *børne- og ungeydelse* rate tables). Every statutory citation, rate, threshold, and transitional note below was extracted directly from raw Lex Dania XML files (either in `data/xml_cache/` or fetched sequentially with polite delay into `results/v2/sources_cache/`). `sources_cache/` has a strict 1-to-1 correspondence with the registry below (22 files total; unused `eli_retsinfo_2026_9118.xml` removed in Phase C). This document is a research artifact, not an official promulgation of Danish law.

---

## 1. Source Registry & Cryptographic Inventory

| Role | Accession No. | Type | ELI URL | XML Location | SHA-256 (prefix) | Title |
|---|---|---|---|---|---|---|
| Base Act (Tax) | `A20210128429` | `LBKH` | `https://www.retsinformation.dk/eli/lta/2021/1284` | `data/xml_cache/A20210128429.xml` | `df8423c78d14f487` | Bekendtgørelse af lov om indkomstskat for personer m.v. (personskatteloven) |
| Tax Amendment (Personfradrag) | `A20230156430` | `LOVC` | `https://www.retsinformation.dk/eli/lta/2023/1564` | `sources_cache/eli_lta_2023_1564.xml` | `b2b0836b9ceb4e21` | Lov om ændring af personskatteloven, pensionsbeskatningsloven m.v. (Forhøjelse af personfradraget for personer under 18 år m.v.) |
| Tax Amendment (Bundskat) | `A20240010830` | `LOVC` | `https://www.retsinformation.dk/eli/lta/2024/108` | `sources_cache/eli_lta_2024_108.xml` | `605430e83153c965` | Lov om ændring af personskatteloven (Nedsættelse af bundskatten som følge af kommunale skattestigninger) |
| **Tax Reform (2026 Brackets)** | `A20240048230` | `LOVC` | `https://www.retsinformation.dk/eli/lta/2024/482` | `sources_cache/eli_lta_2024_482.xml` | `85b77bfe2bf570fb` | Lov om ændring af personskatteloven, ligningsloven og forskellige andre love (Udmøntning af dele af aftale om reform af personskat) |
| Tax Amendment (Aktieindkomst) | `A20240169130` | `LOVC` | `https://www.retsinformation.dk/eli/lta/2024/1691` | `sources_cache/eli_lta_2024_1691.xml` | `49fe7b69c5cec191` | Lov om ændring af selskabsskatteloven, aktiesparekontoloven, aktieavancebeskatningsloven, personskatteloven m.v. (Iværksætterpakken) |
| 2026 Withholding Decree | `B20250109405` | `BEKH` | `https://www.retsinformation.dk/eli/lta/2025/1094` | `sources_cache/eli_lta_2025_1094.xml` | `f0b85bd070ad7c27` | Bekendtgørelse om forskudsregistrering og beregning af indeholdelsesprocent for indkomståret 2026 |
| Base Act (Child Benefit) | `A20250060329` | `LBKH` | `https://www.retsinformation.dk/eli/lta/2025/603` | `data/xml_cache/A20250060329.xml` | `a3b18e33ecaf7559` | Bekendtgørelse af lov om en børne- og ungeydelse |
| Child Benefit Amendment (2026) | `A20250164230` | `LOVC` | `https://www.retsinformation.dk/eli/lta/2025/1642` | `sources_cache/eli_lta_2025_1642.xml` | `bfefad75fd02a24b` | Lov om ændring af lov om en børne- og ungeydelse, ligningsloven m.v. (Ændring af udbetalingsreglerne for børne- og ungeydelsen m.v.) |
| Base Act (Housing Benefit) | `A20250099529` | `LBKH` | `https://www.retsinformation.dk/eli/lta/2025/995` | `data/xml_cache/A20250099529.xml` | `29aed945c6c376bf` | Bekendtgørelse af lov om individuel boligstøtte |
| **2026 Housing Benefit Rates** | `C20260933660` | `VEJ` | `https://www.retsinformation.dk/eli/retsinfo/2026/9336` | `sources_cache/eli_retsinfo_2026_9336.xml` | `782bd6f7a4a6742a` | Vejledning om regulering pr. 1. januar 2026 af satser på Beskæftigelsesministeriets område (TABEL 1: Boligydelse, TABEL 2: Boligsikring) |
| 2026 Child Benefit Rates | SKM Table | HTML | `https://skm.dk/tal-og-metode/satser/satser-og-beloebsgraenser-i-lovgivningen/boerne-og-ungeydelsesloven` | `sources_cache/skm_boerneydelse_satser.html` | `69a993424bece08a` | Skatteministeriet: Satser og beløbsgrænser i lov om en børne- og ungeydelse (2026 & 2027) |
| 2025 Child Benefit History | SKM Table | HTML | `https://skm.dk/tal-og-metode/satser/skattehistorik/boerne-og-ungeydelse-en-historisk-oversigt` | `sources_cache/skm_boerneydelse_historik.html` | `481c2ab964d94c76` | Skatteministeriet: Børne- og ungeydelse — en historisk oversigt (incl. 2025 pre-mod-24 rates) |
| § 20 Indexation Chain (2014–2026) | `B20130104605`–`B20250105605` | `BEKH` | `/eli/lta/2013/1046` through `/eli/lta/2025/1056` | `sources_cache/eli_lta_*.xml` (13 files) | see § 5 below | 13 annual decrees: Bekendtgørelse om satsreguleringsprocenten, tilpasningsprocenten og satstilpasningsprocenten (finansårene 2014–2026) |

---

## 2. Personskatteloven (2026 Effective Law)

**Consolidation status:** No new `LBKH` consolidation of *personskatteloven* has been issued since `LBKH nr. 1284 af 14. juni 2021` (`A20210128429`). For income year **2026**, the operative text consists of `A20210128429` as amended by `A20230156430` (unified personfradrag), `A20240010830` (bundskat 12.01%), `A20240048230` (2026 personskat reform: mellemskat, topskat, toptopskat, skatteloft), and `A20240169130` (aktieindkomst).

### 2.1 Entry-into-Force & Staged Application (`A20240048230`, § 10)
Verbatim from `sources_cache/eli_lta_2024_482.xml`:
> **§ 10.** *Stk. 1.* Loven træder i kraft den 1. juni 2024, jf. dog stk. 2 og 3.
> *Stk. 2.* § 3, nr. 4 og 5, træder i kraft den 1. januar 2026.
> *Stk. 3.* § 3, nr. 1-3 og 6, træder i kraft den 1. januar 2027.
> *Stk. 4.* § 1, § 2, nr. 2 og 4, og §§ 4-6 har virkning fra og med indkomståret 2026.

*(Note: `LOVC /eli/lta/2026/1000` § 6 subsequently amended § 3, nr. 2 and § 10, stk. 3 & 6 of `2024/482`, which concern only `boafgiftsloven`, leaving § 1 [personskatteloven] and § 4 [børne- og ungeydelsesloven] untouched.)*

### 2.2 Verbatim Operative Sections (Effective Income Year 2026)

#### § 5 — State Income Tax Components (`A20240048230`, § 1, nr. 1)
> **§ 5.** Indkomstskatten til staten opgøres som summen af
> 1) bundskat efter § 6,
> 2) mellemskat efter § 7,
> 3) topskat efter § 7 a,
> 4) toptopskat efter § 8,
> 5) skat af aktieindkomst efter § 8 a,
> 6) skat af CFC-indkomst efter § 8 b og
> 7) skat svarende til kommunal indkomstskat efter § 8 c.

#### § 6 — Bundskat (`A20210128429` § 6, stk. 1 & 3 + `A20240010830` § 1, nr. 1)
> **§ 6.** Skatten efter § 5, nr. 1, beregnes med den procent, der anføres i stk. 2, af den personlige indkomst med tillæg af positiv nettokapitalindkomst.
> *Stk. 2.* For indkomståret 2024 og efterfølgende indkomstår udgør procenten 12,01. For personer, der ikke har pligt til at betale indkomstskat efter § 8 c eller kommunal indkomstskat efter lov om kommunal indkomstskat og statens afregning af grundskyld og dækningsafgift til kommunerne, udgør procenten for indkomståret 2024 og efterfølgende indkomstår 4,01.

*(Entry-into-force note: `A20240010830` § 2, stk. 2: "Loven har virkning fra og med indkomståret 2024." Verified against Retsinformation that no 2025/2026 amending act modified § 6, stk. 2.)*

#### § 7 — Mellemskat (`A20240048230`, § 1, nr. 2–4)
> **§ 7.** Skatten efter § 5, nr. 2, udgør 7,5 pct. af den personlige indkomst med tillæg af positiv nettokapitalindkomst, der overstiger et grundbeløb på 40.000 kr. (2010-niveau), i det omfang det samlede beløb overstiger bundfradraget anført i stk. 2.
> *Stk. 2.* Bundfradraget udgør 467.000 kr. (2010-niveau). Bundfradraget reguleres efter § 20.
> *Stk. 3.* For personer, der ikke er omfattet af stk. 7, beregnes skat med 7,5 pct. af vedkommendes personlige indkomst, i det omfang den personlige indkomst overstiger bundfradraget anført i stk. 2.

*(Base 2010-niveau: `467.000 kr.` personal threshold, `40.000 kr.` capital-income base allowance. Rate: `7,5 pct.` = `75/1000`.)*

#### § 7 a — Topskat (`A20240048230`, § 1, nr. 5)
> **§ 7 a.** Skatten efter § 5, nr. 3, udgør 7,5 pct. af den personlige indkomst, i det omfang den personlige indkomst overstiger bundfradraget i stk. 2.
> *Stk. 2.* Bundfradraget udgør 566.500 kr. (2010-niveau). Bundfradraget reguleres efter § 20.

*(Notice: applies strictly to `den personlige indkomst`, NOT positive net capital income. Rate: `7,5 pct.` = `75/1000`.)*

#### § 8 — Toptopskat (`A20240048230`, § 1, nr. 6)
> **§ 8.** Skatten efter § 5, nr. 4, udgør 5 pct. af den personlige indkomst, i det omfang den personlige indkomst overstiger bundfradraget i stk. 2.
> *Stk. 2.* Bundfradraget udgør 1.888.300 kr. (2010-niveau). Bundfradraget reguleres efter § 20.

*(Notice: applies strictly to `den personlige indkomst`, NOT positive net capital income. Rate: `5 pct.` = `50/1000`.)*

#### § 10 — Personfradrag & Spousal Transfer (`A20210128429` § 10 + `A20230156430`, § 1, nr. 2)
> **§ 10.** For her i landet fuldt skattepligtige personer udgør personfradragets grundbeløb 39.350 kr. (2010-niveau).
> *Stk. 2.* *(Former stk. 3, renumbered by `A20230156430` § 1, nr. 2)* I det omfang en gift person, der er samlevende med ægtefællen ved indkomstårets udløb, ikke kan udnytte skatteværdien af personfradragene, benyttes den ikke udnyttede del af skatteværdien til nedsættelse efter § 9 af den anden ægtefælles skatter.

*(Repealed the former `stk. 2` lower allowance of 31.500 kr. for persons under 18 and renumbered former `stk. 3–7` to `stk. 2–6`; regulated by `§ 20` per `stk. 6`.)*

#### § 19 — Det skrå skatteloft (`A20240048230`, § 1, nr. 15)
> **§ 19.** Hvis summen af skatteprocenterne efter §§ 6 og 7 tillagt den skattepligtiges kommunale indkomstskatteprocent henholdsvis skatteprocenten efter § 8 c overstiger 44,57 pct., beregnes et nedslag i statsskatten, svarende til at skatteprocenten ved beregningen af skatten efter § 7, stk. 3 og 7, blev nedsat med de overskydende procenter.
> *Stk. 2.* Hvis summen af skatteprocenterne efter §§ 6 og 7 tillagt den skattepligtiges kommunale indkomstskatteprocent henholdsvis skatteprocenten efter § 8 c overstiger 42,0 pct., beregnes et nedslag i statsskatten, svarende til at skatteprocenten ved beregningen af skatten efter § 7, stk. 4 og 8-11, blev nedsat med de overskydende procenter.

*(Crucial structural observation confirmed by `B20250109405` § 6, stk. 1, nr. 2–4: § 19 caps **only** `bundskat (§ 6) + mellemskat (§ 7) + kommuneskat` at `44,57 pct.` for personal income and `42,0 pct.` for capital income, reducing the mellemskat rate. Neither `topskat (§ 7 a, 7,5%)` nor `toptopskat (§ 8, 5,0%)` is capped by § 19, giving effective statutory ceilings on personal income [excl. kirkeskat & AM-bidrag] of `44,57%` in the mellemskat bracket, `52,07%` in the topskat bracket, and `57,07%` in the toptopskat bracket.)*

#### § 20 — Reguleringstal & Indexation (`A20210128429`, § 20)
> **§ 20.** Ved regulering af beløb efter denne bestemmelse anvendes et årligt beregnet reguleringstal. Reguleringstallet beregnes som det foregående års reguleringstal forhøjet med 2,0 pct. tillagt eller fratrukket den af finansministeren bekendtgjorte tilpasningsprocent for det pågældende finansår efter lov om en satsreguleringsprocent. Reguleringstallet beregnes med én decimal.
> *Stk. 2.* Ved regulering efter stk. 1 forhøjes eller nedsættes beløbene med samme procent som den, hvormed årets reguleringstal afviger fra 100. De således regulerede beløb afrundes opad til nærmeste kronebeløb, der kan deles med 100.
> *Stk. 3.* Reguleringstallet udgør 100,0 for indkomstårene 2009-2013.

---

## 3. Lov om en børne- og ungeydelse (`A20250060329` + `A20250164230`)

**Consolidation status:** `LBKH nr. 603 af 12. maj 2025` (`A20250060329`, published 03/06/2025) incorporates the 2026 mellemskat cross-reference amendment from `A20240048230` § 4, with an explicit staged entry-into-force footnote. Subsequently amended effective **1 January 2026** by `LOVC nr. 1642 af 16. december 2025` (`A20250164230`, published 17/12/2025).

### 3.1 Verbatim Statutory Sections

#### § 1 — Age Brackets, Statutory Base Rates (2011-niveau), and CPI Indexation (`A20250060329` § 1 + `A20250164230` § 1, nr. 1)
> **§ 1.** For børn under 15 år udbetales en skattefri børneydelse. Børneydelsen udgør 16.992 kr. årligt (2011-niveau) for børn indtil det fyldte 3. år, 13.452 kr. årligt (2011-niveau) for børn fra og med det fyldte 3. år og indtil det fyldte 7. år og 10.584 kr. årligt (2011-niveau) for børn fra og med det fyldte 7. år og indtil det fyldte 15. år.
> *Stk. 2.* For børn mellem 15 og 17 år udbetales en skattefri ungeydelse. Ungeydelsen udgør 10.584 kr. årligt (2011-niveau).
> *Stk. 3.* De i stk. 1 og 2 nævnte beløb reguleres årligt efter udviklingen i det af Danmarks Statistik offentliggjorte forbrugerprisindeks i forhold til indekset for 2009. Reguleringen foretages på grundlag af forbrugerprisindeksets årsgennemsnit i året 2 år forud for det kalenderår, i hvilket ydelsen udbetales. Beløbene forhøjes eller nedsættes med samme procent som den, hvormed forbrugerprisindekset er ændret i forhold til niveauet i 2009. Ved reguleringen for kalenderåret 2012 nedsættes den beregnede ændringsprocent efter 3. pkt. med 1,9 procentenheder. I 2013 og efterfølgende kalenderår nedsættes den beregnede ændringsprocent efter 3. pkt. med 3,9 procentenheder. Den procentvise ændring beregnes med en decimal. De beløb, der fremkommer efter procentreguleringen, afrundes til nærmeste kronebeløb, der kan deles med **[12 -> ændret til 24 fra 1. januar 2026 jf. lov nr. 1642 af 16. december 2025, § 1, nr. 1 og § 10, stk. 1]**.

*(Note: `A20250164230` § 1, nr. 1 changes the rounding modulus in § 1, stk. 3, 7. pkt. from `12` to `24` effective 1 January 2026. Because `24 = lcm(4*2, 12*2)`, every regulated annual amount from 2026 onward divides cleanly without remainder into both 4 quarters × 2 equal-split parents [§ 4, stk. 1 + § 5, stk. 3] and 12 months × 2 equal-split parents [§ 4, stk. 1 + § 5, stk. 4]! Note also the one-off 2023 statutory supplement of 660 kr. in § 1, stk. 3, 9. pkt. applies only to 2023.)*

#### § 1 a — Individual Income Phase-Out (`A20250060329`, § 1 a)
> **§ 1 a.** *(Note 1 i LBKH: § 1 a, stk. 1 og 2, har først virkning fra og med indkomståret 2026, for så vidt angår grundlaget for mellemskat, jf. § 10, stk. 4 i lov nr. 482 af 22. maj 2025 [editorial typo in LBKH; actual enactment date is 22. maj 2024, `A20240048230`].)* Den samlede børne- og ungeydelse, jf. § 1, som en person modtager i et kalenderår, nedsættes med et beløb svarende til 2 pct. af et indtægtsgrundlag, der svarer til grundlaget for mellemskat efter personskattelovens § 7, stk. 1 og 3, i det omfang grundlaget for mellemskat hos modtageren af ydelsen i det pågældende indkomstår overstiger et bundfradrag på 700.000 kr. (2010-niveau), jf. dog stk. 4.
> *Stk. 3.* Bundfradraget i stk. 1 reguleres efter personskattelovens § 20.
> *Stk. 4.* I indtægtsgrundlaget efter stk. 1 fradrages et beløb svarende til størrelsen på ydelsesmodtagerens samlede indbetalinger til aldersforsikring efter pensionsbeskatningslovens § 10 A, aldersopsparing efter pensionsbeskatningslovens § 12 A og supplerende engangssum efter pensionsbeskatningslovens § 29 A som opgjort efter stk. 5. Beløbet omregnes til et bruttobeløb ved at dividere med 0,6.

#### § 4, stk. 1 & § 5, stk. 3–4 — Split & Payment Cadence (`A20250060329`)
> **§ 4.** For forældremyndighedsindehavere med fælles forældremyndighed over barnet udbetales børne- og ungeydelsen med halvdelen til hver af forældremyndighedsindehaverne, jf. dog stk. 10. Den halve ydelse rundes opad til nærmeste hele kronebeløb.
> **§ 5, stk. 3.** Børneydelsen udbetales kvartalsvis den seneste hverdag, dog undtaget lørdag, forud for den 21. i kvartalets første måned. ...
> **§ 5, stk. 4.** Ungeydelsen udbetales månedsvis den seneste hverdag, dog undtaget lørdag, forud for den 21. i måneden. ...
> **§ 10.** Børne- og ungeydelsen indgår ikke ved beregning af ydelser efter den sociale lovgivning eller efter lovgivningen om uddannelsesstøtte.

*(Transitional clause note: § 4, stk. 10 grandfathers pre-Nov 2021 non-cohabiting parents into full single-parent disbursement unless altered under stk. 2–3.)*

### 3.2 Official CPI-Indexed Rates for 2025 & 2026 (`skm.dk`)
Verified directly from `sources_cache/skm_boerneydelse_historik.html` and `sources_cache/skm_boerneydelse_satser.html`:

| Age Bracket | Payment Cadence | 2011 Base (`A20250060329`) | **2025** (pre-mod-24) | **2026** (post-`2025/1642` mod-24) |
|---|---|---:|---:|---:|
| 0–2 år (`børneydelse`) | Quarterly (`§ 5, stk. 3`) | 16.992 kr. | 21.168 kr. (`5.292/qtr`) | **21.480 kr.** (`5.370/qtr`, `24 ∣ 21480`) |
| 3–6 år (`børneydelse`) | Quarterly (`§ 5, stk. 3`) | 13.452 kr. (`3.363/qtr`, odd!) | 16.764 kr. (`4.191/qtr`, odd!) | **16.992 kr.** (`4.248/qtr`, `24 ∣ 16992`) |
| 7–14 år (`børneydelse`) | Quarterly (`§ 5, stk. 3`) | 10.584 kr. | 13.188 kr. (`3.297/qtr`, odd!) | **13.368 kr.** (`3.342/qtr`, `24 ∣ 13368`) |
| 15–17 år (`ungeydelse`) | **Monthly (`§ 5, stk. 4`)** | 10.584 kr. | **13.188 kr.** (`1.099/mo`, **odd!**) | **13.368 kr.** (`1.114/mo`, `24 ∣ 13368`) |

---

## 4. Lov om individuel boligstøtte (`A20250099529`)

**Consolidation status:** `LBKH nr. 995 af 27. juni 2025` (`A20250099529`, published 08/07/2025). All statutory base amounts in the text are stated in **2003-niveau** (`§ 72, stk. 4`) and annually adjusted under `§ 72, stk. 2` — notably using **two different indexation rules**: satsregulering (`2% + tilpasningsprocent`) for *boligydelse* (pensioners, § 21) vs. Danmarks Statistik CPI (`forbrugerprisindeks` t−2) for *boligsikring* (non-pensioner tenants, § 22).

### 4.1 Verbatim Core Formula Provisions (`A20250099529`)

- **§ 8, stk. 1 & 6 (Husstandsindkomst):** Sum of each adult household member's `personlig indkomst + positiv kapitalindkomst` (before § 7 allowances) + share income above 5.000 kr. + `formuetillæg` (§ 8 a: 0% up to 587.500 kr., 10% between 587.500 kr. and 1.175.100 kr., 20% above 1.175.100 kr., 2003-niveau). Children's income/wealth is excluded (§ 8, stk. 4).
- **§ 12, stk. 2 (Arealgrænse):**
  > Ved opgørelsen medregnes for en person boligudgiften pr. m² bruttoetageareal for 65 m². For hver af de øvrige personer i husstanden medregnes m²-udgiften for 20 m².
- **§ 14, stk. 1 (Maksimal årlig boligudgift, 2003-niveau):**
  > Den årlige boligudgift, hvoraf boligstøtten beregnes, kan ikke overstige 62.600 kr., jf. § 72, stk. 1, nr. 6. Er der børn i husstanden, forhøjes beløbet således: 1 barn 5 pct., 2 børn 10 pct., 3 børn 15 pct., 4 eller flere børn 20 pct.
- **§ 21 (Boligydelse — pensionister, 2003-niveau):**
  > Boligydelse beregnes som forskellen mellem på den ene side 75 pct. af den årlige boligudgift, jf. kapitel 2 og 3, med et tillæg på 4.700 kr., jf. § 72, stk. 1, nr. 8, og på den anden side 22,5 pct. af husstandsindkomsten efter § 8 over en indkomstgrænse på 111.600 kr., jf. § 72, stk. 1, nr. 9. Er der mere end ét barn i husstanden, forøges indkomstgrænsen efter 1. pkt. med 29.400 kr., jf. § 72, stk. 1, nr. 10, for hvert barn ud over ét barn op til og med fire børn.
  > *Stk. 2.* Uanset stk. 1 skal boligydelsesmodtageren dog af sin boligudgift, jf. kapitel 2 og 3, mindst selv betale et beløb svarende til 11 pct. af sin husstandsindkomst, jf. § 8, dog mindst 11.800 kr., jf. § 72, stk. 1, nr. 11.
- **§ 22 (Boligsikring — lejere uden folkepension, 2003-niveau):**
  > Boligsikring beregnes som forskellen mellem på den ene side 60 pct. af den årlige boligudgift, jf. kapitel 2 og 3, og på den anden side 18 pct. af husstandsindkomsten efter § 8 over en indkomstgrænse på 111.600 kr., jf. § 72, stk. 1, nr. 12. Er der mere end ét barn i husstanden, forøges indkomstgrænsen efter 1. pkt. med 29.400 kr., jf. § 72, stk. 1, nr. 13, for hvert barn ud over ét barn op til og med fire børn. For husstande med to voksne husstandsmedlemmer, hvor begge er under 30 år, forøges indkomstgrænsen efter 1. pkt. med beløbet som nævnt i 2. pkt. for hvert barn i husstanden til og med tre børn.
  > *Stk. 2.* Uanset stk. 1 skal boligsikringsmodtageren dog af sin boligudgift, jf. kapitel 2 og 3, mindst selv betale 18.800 kr., jf. § 72, stk. 1, nr. 14.
  > *Stk. 3.* For husstande uden børn kan boligsikringen ikke overstige 15 pct. af boligudgiften, jf. kapitel 2 og 3.
- **§ 22, stk. 3 (Childless 15% cap & statutory exemptions):**
  > For husstande uden børn kan boligsikringen ikke overstige 15 pct. af boligudgiften, jf. kapitel 2 og 3. Dette gælder dog ikke, hvis 1) et husstandsmedlem modtager førtidspension eller seniorpension, 2) et husstandsmedlem er stærkt bevægelseshæmmet og boligen er egnet herfor, 3) et husstandsmedlem modtager døgnhjælp efter § 96 i lov om social service eller 4) betingelserne i § 14, stk. 6, er opfyldt.
- **§ 23, stk. 1 (Maksimal årlig boligstøtte, 2003-niveau):**
  > Den årlige boligstøtte kan ikke være større end 33.036 kr., jf. § 72, stk. 1, nr. 15. Hvis der i husstanden er 4 eller flere børn, forhøjes maksimumsbeløbet dog med 25 pct.
- **§ 24 (Afrunding):**
  > Boligstøtten beregnes til et årligt kronebeløb, der er deleligt med 12.
  *(Administrative practice under Vejledning om individuel boligstøtte & § 72, stk. 3 rounds to the **nearest** multiple of 12 kr.)*
- **§ 33, stk. 1 (Bagatelgrænse — STATUTORY BENEFIT CLIFF!):**
  > Der kan ikke udbetales boligsikring og boligydelse i form af tilskud, hvis det beregnede tilskudsbeløb er mindre end 2.424 kr., jf. § 72, stk. 1, nr. 18.
- **§ 72, stk. 2 & 4:** `De regulerede beløb er opgjort i 2003-niveau.` Under `§ 72, stk. 2`, *boligydelse* (`nr. 1–11, 15–19`) is indexed by *satsregulering*, whereas *boligsikring* (`nr. 1–8, 12–19`) is indexed by Danmarks Statistik CPI (`t−2`).

### 4.2 Official 2026 Regulated Boligstøtte Parameters (`C20260933660`, `VEJ nr. 9336 af 24/03/2026`)
Extracted directly from `sources_cache/eli_retsinfo_2026_9336.xml` (TABEL 1 & TABEL 2) and automatically verified in `verify_rules.py`:

| Parameter | Provision | 2003 Base (`A20250099529`) | **2026 Boligydelse** (TABEL 1, satsreg.) | **2026 Boligsikring** (TABEL 2, CPI) |
|---|---|---:|---:|---:|
| Max annual rent (`maxRentBaseKr`) | § 14, stk. 1 | 62.600 kr. | **113.000 kr.** | **95.500 kr.** |
| Rent supplement (`supplementKr`) | § 21, stk. 1 | 4.700 kr. | **8.500 kr.** | — |
| Income threshold (`incGrBaseKr`) | § 21, stk. 1 / § 22, stk. 1 | 111.600 kr. | **201.400 kr.** | **170.300 kr.** |
| Child increment (`childStepKr`) | § 21, stk. 1 / § 22, stk. 1 | 29.400 kr. | **53.100 kr.** | **44.900 kr.** |
| Min own payment (`minOwnPayKr`) | § 21, stk. 2 / § 22, stk. 2 | 11.800 / 18.800 kr. | **21.300 kr.** | **28.700 kr.** |
| Max annual benefit (`maxBenefitBaseKr`) | § 23, stk. 1 | 33.036 kr. | **59.628 kr.** | **50.412 kr.** |
| Min payout cliff (`minPayoutKr`) | §§ 33 og 34 | 2.424 kr. | **4.380 kr.** | **3.696 kr.** |

---

## 5. Exact First-Principles Derivation of 2026 `§ 20` Reguleringstal & Thresholds

Starting from `personskattelovens § 20, stk. 3` (`reguleringstal_2013 = 100,0`) and applying `§ 20, stk. 1` (`R_t = round_1dec(R_{t-1} * (100 + 2.0 + tilpasningsprocent_t) / 100)`) across all 13 official ministerial decrees (`B20130104605`–`B20250105605`):

| Year | Decree ELI | Accession No. | SHA-256 (prefix) | Tilpasningspct. | Growth (`2.0 + tp`) | Exact Raw Value | Rounded `R_t` (`§ 20, stk. 1`) |
|---|---|---|---|---|---|---|---|
| 2013 | `A20210128429` § 20, stk. 3 | `A20210128429` | `df8423c78d14f487` | — | — | 100.0 | **100.0** |
| 2014 | `/eli/lta/2013/1046` | `B20130104605` | `c83c6f0433b144c8` | −0.2% | +1.8% | 101.8000 | **101.8** |
| 2015 | `/eli/lta/2014/942` | `B20140094205` | `ff71ae5b124a33b0` | −0.5% | +1.5% | 103.3270 | **103.3** |
| 2016 | `/eli/lta/2015/988` | `B20150098805` | `7cdbe37493bea00a` | −0.6% | +1.4% | 104.7462 | **104.7** |
| 2017 | `/eli/lta/2016/1135` | `B20160113505` | `e5be336ace33ede1` | +0.2% | +2.2% | 107.0034 | **107.0** |
| 2018 | `/eli/lta/2017/1015` | `B20170101505` | `31c5fe156d1fd957` | +0.2% | +2.2% | 109.3540 | **109.4** |
| 2019 | `/eli/lta/2018/1058` | `B20180105805` | `bf754dd2159fd7e1` | +0.2% | +2.2% | 111.8068 | **111.8** |
| 2020 | `/eli/lta/2019/855` | `B20190085505` | `6794e82027b5c294` | +0.2% | +2.2% | 114.2596 | **114.3** |
| 2021 | `/eli/lta/2020/1210` | `B20200121005` | `eb0c6eee4d59db89` | +0.3% | +2.3% | 116.9289 | **116.9** |
| 2022 | `/eli/lta/2021/1713` | `B20210171305` | `9295f603f9e997a1` | −0.8% | +1.2% | 118.3028 | **118.3** |
| 2023 | `/eli/lta/2022/1204` | `B20220120405` | `502c297104a4bfbb` | +1.0% | +3.0% | 121.8490 | **121.8** |
| 2024 | `/eli/lta/2023/1101` | `B20230110105` | `1225b462d08b0382` | +1.5% | +3.5% | 126.0630 | **126.1** |
| 2025 | `/eli/lta/2024/983` | `B20240098305` | `6da564dbef365be1` | +1.9% | +3.9% | 131.0179 | **131.0** |
| **2026** | `/eli/lta/2025/1056` | `B20250105605` | `a606968726c585a4` | **+2.8%** | **+4.8%** | **137.2880** | **137.3** |

Applying `§ 20, stk. 2` (`ceil_100(base * 1373 / 1000)` — exact integer arithmetic, zero floats) yields the exact 2026 thresholds:

| Statutory Parameter | Provision | Base (2010-niveau) | Exact 2026 `§ 20` Value (`R = 137.3`) |
|---|---|---:|---:|
| Personfradrag (all ages) | Personskatteloven § 10, stk. 1 | 39.350 kr. | **54.100 kr.** |
| Kapitalindkomst grundbeløb | Personskatteloven § 7, stk. 1 | 40.000 kr. | **55.000 kr.** |
| Mellemskat bundfradrag | Personskatteloven § 7, stk. 2 | 467.000 kr. | **641.200 kr.** |
| Topskat bundfradrag | Personskatteloven § 7 a, stk. 2 | 566.500 kr. | **777.900 kr.** |
| Børne- og ungeydelse aftrapningsgrænse | Børneydelsesloven § 1 a, stk. 1 & 3 | 700.000 kr. | **961.100 kr.** |
| Toptopskat bundfradrag | Personskatteloven § 8, stk. 2 | 1.888.300 kr. | **2.592.700 kr.** |
| Aktieindkomst progressionsgrænse (2026) | Personskatteloven § 8 a, stk. 1–2 | 57.800 kr. | **79.400 kr.** |
