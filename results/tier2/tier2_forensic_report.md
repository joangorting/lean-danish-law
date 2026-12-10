# `lean-danish-law` — Full National Corpus (Tier 1 + Tier 2) Formal Verification & Forensic Report

**Snapshot date:** 10 December 2026  
**Scope:** Complete valid Danish substantive legislation (`LOVH` 842 + `LBKH` 703 + `DSKH` 21 + `BEKH` 8,446 + `ANDH` 130 = **10,142 legal instruments**, 1665–2026)  
**Verifier:** Core Lean 4 (`leanprover/lean4:v4.33.1`, zero Mathlib, zero `sorry`, zero `native_decide`, no axioms beyond Lean's standard `[propext, Classical.choice, Quot.sound]`)  
**Parser:** Deterministic syntactic Parser v7.1 (blind to target paragraph tables)

---

## 1. Executive Summary & Kernel Verification Receipt

All **10,142 valid Danish primary statutes, statutory consolidations, royal decrees, and ministerial executive orders** published on [Retsinformation.dk](https://www.retsinformation.dk/) (`h=false`, `dt ∈ {10, 30, 40, 60, 100}`) were harvested with SHA-256 checksums (`0` fetch errors, `100 %` HTML fallback coverage for all `2,530` pre-2008 metadata-only documents), parsed deterministically, translated into strictly sorted Lean 4 Binary Search Trees (`BST`) and a 32-bucket sharded national index, and kernel-verified via `decide +kernel`.

| Metric | Verified Value |
|---|---|
| Valid Danish legal instruments harvested | **10,142** (`842 LOVH`, `703 LBKH`, `21 DSKH`, `8,446 BEKH`, `130 ANDH`, `0` fetch errors) |
| Manifest SHA-256 integrity | **12,672 / 12,672** (`10,142` XML + `2,530` HTML fallbacks, `0` mismatches) |
| Parse coverage | `7,612` Lex Dania XML + `1,568` pre-2008 HTML fallback + `240` official Retsinformation stubs + `722` non-`§`/historical HTML acts |
| Structural paragraphs (`§`) in sorted BSTs | **154,055** (`2,918` explicitly `(Ophævet)`) |
| Layer 1 official `<Meta>` `<Ref_Accn>` checked | **12,537** (`8,321` in valid national corpus, `4,216` historical/external) |
| Layer 2 internal `§` / `stk.` references checked | **231,619** (`227,250` valid, **4,369** kernel-verified faults) |
| Layer 2 cross-instrument external references checked | **68,452** (`68,589` extracted; `137` skipped where target has no parsed paragraph table; `65,592` valid, **2,860** kernel-verified faults; includes `16,172` kernel-checked / `16,236` extracted `BEKH` `<Indledning>` enabling-authority checks) |
| High-confidence modern XML non-range faults | **5,889** (incl. **459** broken `BEKH` enabling-authority *hjemmel* references across **280** executive orders and **153** parent statutes) |
| Lean 4 modules generated | **16,514** `.lean` files (`10,142 D/`, `6,131 C/`, `32 Index/`, `124 Meta/`, `82 Batch/`, `Index`, `Basic`, `DkLaw`) |
| Lean 4 kernel theorems verified (`decide +kernel` + metatheorems) | **33,991** (`33,974` generated `decide +kernel` + `17` formal metatheorems in `DkLaw/Basic.lean`; `4,458` generated theorems are over empty tables/lists) |
| Source audit (`sorry`, `admit`, `native_decide`, `axiom`, `unsafe`, `implemented_by`) | **0 violations** across all 16,514 `.lean` files (standard Lean axioms only: `[propext, Classical.choice, Quot.sound]`) |
| Negative tamper controls (Lean 4 kernel rejection tests) | **9 / 9 PASSED** (`1` positive baseline + `8` negative tamper rejections) |
| Colab clean `lake build` & axiom audit | **PASSED** (`2,797.84 s` on 8-vCPU Colab, tarball SHA-256 `62cbeb41eea619c76077b5fb3f0819f677e2d3474c4e81e85b776f7a061c4507`, receipt in `results/tier2/colab_receipt_tier2.json`) |

---

## 2. Formal Soundness & Completeness Guarantees (`DkLaw/Basic.lean`)

`DkLaw/Basic.lean` proves **17 formal metatheorems directly inside Lean 4's kernel** (using only core Lean 4 and no axioms beyond Lean's three standard ones `[propext, Classical.choice, Quot.sound]`, zero Mathlib):

1. **Sorted BST Equivalence (`BST` layer):**
   - `BST.find_some_mem` (soundness)
   - `BST.mem_find_some` & `BST.find_eq_some_iff_mem` (lookup completeness & equivalence)
   - `BST.find_none_not_mem` (negative completeness — proves missing targets are mathematically absent)
2. **End-to-End Checker Soundness & Negative Completeness (`checkOnePara` / list checkers):**
   - `checkOnePara_none_sound`: returning `none` guarantees `ParaRefValid` (target `§` exists in the BST, is not `"repealed"`, and any cited `stk.` is neither repealed nor greater than `maxStk`).
   - `checkOnePara_missing_complete`: reporting `"missing_para"` on a sorted BST guarantees `∀ info, ¬ paras.mem targetPara info`.
   - `checkOnePara_repealed_sound`, `checkOnePara_repealed_stk_sound`, `checkOnePara_stk_oob_sound`: every reported fault corresponds to an exact structural defect in the BST.
   - `checkIntParaRefs_nil_sound`, `checkExtParaRefsTo_nil_sound`, `checkMetaRefs_nil_sound`, `checkMetaRefs_missing_complete`: list-level end-to-end lifting.
3. **Sharded 32-Bucket National Index Partitioning (Scalability Proof):**
   - Partitioning 10,142 accession numbers across 32 disjoint buckets (`DkLaw/Index/B_0.lean` .. `B_31.lean`) via `accnBucket` reduces single-BST kernel verification from >180 s (timeout) to ~1.5 s per bucket in parallel.
   - `BST.mem_bucket_of_allInBucket` and `BST.bucket_disjoint_not_mem` prove that because every bucket passes `bucket.allInBucket b = true` (`decide +kernel`), absence from sorted bucket `b` mathematically implies absence from **all 32 buckets** of the national index.

**Proof boundary (what Lean 4 proves vs. does NOT prove):**
- **Proved:** Given the parsed structural BSTs and extracted citation lists, every accepted reference resolves to an active paragraph/subsection, every reported fault is mathematically genuine against the parsed trees, and every Layer 1 `<Ref_Accn>` classification is exact against the 32-bucket national corpus index.
- **Not proved:** Legal interpretation, court precedent, preparatory works (*forarbejder*), un-consolidated amending acts (`LOVC`) not yet incorporated into an `LBKH`, or parser recall/precision on ambiguous natural-language prose.

---

## 3. Corpus Breakdown by Document Type & Ministry (`ressort`)

### 3.1 By Legal Instrument Type

| Document Type | Docs | Paragraphs (`§`) | Internal Refs | Internal Faults | External Refs | External Faults | Broken *Hjemmel* (XML, non-range) | Layer 1 `<Meta>` Refs |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `LOVH` (Primary Acts) | 842 | 10,415 | 15,093 | 236 | 2,498 | 176 | — | 531 |
| `LBKH` (Consolidations) | 703 | 40,952 | 91,647 | 797 | 15,128 | 584 | — | 1,105 |
| `DSKH` (Historical Statutes) | 21 | 241 | 118 | 17 | 18 | 0 | — | 4 |
| `BEKH` (Executive Orders) | 8,446 | 102,017 | 124,542 | 3,299 | 50,866 | 2,100 | **459** | 10,779 |
| `ANDH` (Royal Decrees) | 130 | 430 | 219 | 20 | 79 | 0 | 0 | 118 |
| **Total** | **10,142** | **154,055** | **231,619** | **4,369** | **68,452** | **2,860** | **459** | **12,537** |

### 3.2 Top 10 Ministries (`ressort`) by Modern XML Non-Range Faults

| Ministry (`ressort`) | Docs (Primary / Orders) | Refs Checked | XML Non-Range Faults | Broken `BEKH` *Hjemmel* |
|---|---:|---:|---:|---:|
| Erhvervsministeriet | 1,506 (174 / 1,332) | 52,897 | 1,198 | 58 |
| Beskæftigelses- og Ligestillingsministeriet | 695 (115 / 580) | 25,447 | 759 | 38 |
| Justitsministeriet | 903 (183 / 720) | 30,411 | 665 | 45 |
| By-, Land- og Transportministeriet | 832 (99 / 733) | 17,984 | 400 | 52 |
| Social- og Boligministeriet | 416 (48 / 368) | 13,822 | 390 | 9 |
| Økonomi- og Indenrigsministeriet | 258 (39 / 219) | 8,376 | 351 | 22 |
| Sundheds- og Kirkeministeriet | 740 (77 / 663) | 16,828 | 348 | 49 |
| Skatte- og Vækstministeriet | 547 (206 / 341) | 26,432 | 310 | 20 |
| Klima-, Energi- og Forsyningsministeriet | 401 (52 / 349) | 18,538 | 287 | 52 |
| Udlændinge- og Integrationsministeriet | 255 (115 / 140) | 9,358 | 194 | 21 |

---

## 4. Honest Non-Cherry-Picked Precision Audit (75 Stratified Random Samples, `seed=42`)

To quantify parser precision honestly without cherry-picking, `tools/analyze_corpus.py` drew a deterministic stratified random sample (`seed=42`, `n=15` per stratum, `75` total) across all five modern-XML non-range fault strata (`results/tier2/precision_sample.md`), and every sample was manually audited against the verbatim text and target BST:

| Stratum | Population | Sampled | Structurally Confirmed (Pre-Versioning Filter) | Parser Edge-Cases | Observed Structural Rate | Dominant Cause of Parser Edge-Cases |
|---|---:|---:|---:|---:|---:|---|
| `tier2_bek_hjemmel` (`BEKH` `<Indledning>`) | 459 | 15 | **15** | 0 | **100.0 %** | None observed in sample (mix of repealed *hjemmel*, removed *hjemmel*, and `LOVC` consolidation lag) |
| `tier1_external` (Primary → Primary) | 649 | 15 | **11** | 4 | **73.3 %** | Multi-law single sentences; numbered lists after external chapter mention |
| `tier2_bek_external_body` (`BEKH` body → External) | 1,416 | 15 | **10** | 5 | **66.7 %** | Multi-law `jf.` clauses (e.g., *Overgangsloven* + *Kommunestyrelsesloven*); Faroe/Greenland short-name homonymy (`B20230090705`) |
| `tier1_internal` (Primary → Self) | 753 | 15 | **9** | 6 | **60.0 %** | Unresolved pre-1970 acts; `i§` missing space in official XML (`A20260080829`); mixed self+external `jf.` clauses |
| `tier2_bek_internal` (`BEKH` → Self) | 2,612 | 15 | **3** | 12 | **20.0 %** | Delegation orders (`BEKH`) enumerating parent-act sections without repeating the parent act's name in each bullet |

**Methodological takeaway:** While Lean 4's kernel guarantees 100 % mathematical correctness on the parsed inputs across all 10,142 instruments, raw structural mismatch counts in `tier2_bek_internal` must **not** be quoted naively as legislative error counts due to implicit parent-law delegation lists. Conversely, `tier2_bek_hjemmel` (15/15 structurally confirmed in sample, 95% CI `78.2–100%` — before legal-versioning filters for transitional clauses and amending orders), `tier1_external` (`73.3%`), and `tier2_bek_external_body` (`66.7%`) identify structured candidates requiring legal-versioning review rather than raw legal error counts.

---

## 5. Selected Structural & Raw-XML Highlights (Tier 2 + Tier 1)

Items in Category A (1–2) and Category D below were verified verbatim against raw Lex Dania XML and checked against registered subsequent amending orders; items marked *(unfiltered against all transitional clauses/amendments)* represent raw structural hits requiring individual legal-versioning review:

### Category A — Active Penal Provisions with Missing `§` Symbols & Staged-Entry Distinctions
1. **Bekendtgørelse om knive og blankvåben m.v. (Justitsministeriet)** ([`B20180017905`](https://www.retsinformation.dk/eli/lta/2018/179), *BEK nr 179 af 22/02/2018*) — Penal provision `§ 21, stk. 3` (penalties up to 2 years' imprisonment via `stk. 1`) reads verbatim *"afgørelser truffet i medfør af **`§ 17, stk. 3 eller 20`**"*, whereas `§ 17` has only **4 subsections** (`Stk. 1`–`Stk. 4`) and `§ 20` is a separate section governing permit expiry/revocation decisions. Both registered amending orders (`BEK nr 780/2018` and `BEK nr 1103/2018`) modify only `§§ 1, 2, 15` and leave `§ 21, stk. 3` unchanged.
2. **Kulturbankebekendtgørelsen (Miljøministeriet)** ([`B20210011605`](https://www.retsinformation.dk/eli/lta/2021/116), *BEK nr 116 af 29/01/2021*) — Penal provision `§ 13, stk. 1, nr. 1` verbatim criminalizes *"overtræder ... `§ 10, stk. 1-2 og 11`"*, whereas `§ 10` has only **2 subsections** (`Stk. 1`–`Stk. 2`; missing `§` before `11` turns a reference to `§ 11` into non-existent `§ 10, stk. 11`; `0` registered amending orders).
3. **Staged entry-into-force & omitted transitional provisions (not legislative typos):** Structural `stk_out_of_range` hits in consolidated acts (`LBKH`) also surface enacted provisions not yet in force — notably **FAIF-loven (2026)** ([`A20260046829`](https://www.retsinformation.dk/eli/lta/2026/468), `§ 190, stk. 2 → § 66 a, stk. 8 og 10`), **Firmapensionskasseloven (2026)** (`§ 57 a, stk. 9 og 10`), and **Investeringsforeningsloven (2026)** (`§ 102, stk. 6`), where the cited subsections are enacted by `LOV nr 712 af 20/06/2025` (ESAP) with staged 2028/2030 entry into force (as disclosed in each consolidation's introductory note) — as well as historical transitional provisions omitted from consolidations (`(Udelades)`).
4. **Other structural Tier 1–2 hits (not explained by staged entry, historical cause not traced):** **Elforsyningsloven (2026)** `§ 72 f, stk. 1 → § 6 c, stk. 7` (`maxStk=2`; checked against `LOV 1677/2024`, which does not touch `§ 6 c`); **Betalingsloven (2026)** `§ 54 → § 50, stk. 3` (`maxStk=2`; checked against `LOV 711/2025`, which does not touch `§ 50`); **Boligbyggeriloven** `§ 67, stk. 7 & 10 → stk. 1-9` (explicitly `(Ophævet)`). *(Note: **Atomskadeerstatningsloven** `§ 31` is not missing from the act — it is an XML header markup anomaly where `<Explicatus>` reads `31.` without the `§` symbol.)*

### Category B — Valid Executive Orders (`BEKH`) Citing `(Ophævet)` Parent Sections in `<Indledning>`
Across Denmark's 8,446 valid executive orders, **80** XML non-range enabling-authority citations in original `<Indledning>` text point to a section marked **`(Ophævet)`** in the current parent consolidation. *(Important legal caveat: an order whose original enabling section is later repealed may lawfully remain in force under an explicit transitional clause — e.g., `LOV nr 1760/2025 § 8, stk. 3` for Sundhedsloven `§ 157` — or have had its preamble replaced by a subsequent amending order `BEKC`, e.g., `BEK nr 2436/2021` for `BEK 1269/2020`. Items 3–7 below have not been individually audited against all transitional clauses/amendments and are raw structural candidates, not findings of invalidity.)*

1. **Selskabsloven `§§ 210–212` (`(Ophævet)` in `A20250033129`):** `BEK nr 534 af 28/05/2024` ([`B20240053405`](https://www.retsinformation.dk/eli/lta/2024/534)) cites `§ 211, stk. 2` as its sole enabling authority.
2. **SE-loven `§ 8` (`(Ophævet)` in `A20190073529`) & Retsplejeloven `§ 124` (`A20250129829`):** `BEK nr 1427 af 11/12/2007` (*Advokatselskaber*, [`B20070142705`](https://www.retsinformation.dk/eli/lta/2007/1427)) cites `SE-loven § 8, stk. 6` and `Retsplejeloven § 124, stk. 8 og 10` (currently `maxStk = 3`).
3. **Udlændingeloven `§ 43 a` (`(Ophævet)` in `A20260095329`, Oct 2026):** **56** cross-instrument structural hits, including **8** `BEKH` `<Indledning>` citations.
4. **ATP-loven `§§ 17 f-17 j` (`(Ophævet)` in `A20260097629`, Nov 2026):** **37** cross-instrument structural hits across still-valid orders.
5. **Pensionsloven `§ 32 l` (`(Ophævet)` in `A20260097029`, Nov 2026):** `BEK nr 845 af 14/06/2022` ([`B20220084505`](https://www.retsinformation.dk/eli/lta/2022/845)) cites `§ 32 l, stk. 7` in `<Indledning>`.
6. **Retssikkerhedsloven `§ 88` (`(Ophævet)` in `A20260068029`, Aug 2026):** `BEK nr 580 af 09/05/2022` ([`B20220058005`](https://www.retsinformation.dk/eli/lta/2022/580)) cites `§ 88, stk. 2` in `<Indledning>`.
7. **Lov om kommunal udligning `§ 23 a` (`(Ophævet)` in `A20210006329`):** **9** valid executive orders cite `§ 23 a` in `<Indledning>` (**32** total cross-instrument structural hits).

### Category C — National Statutory Consolidation Lag (`LOVC` → `LBKH` Drift)
Comparing valid 2025–2026 executive orders against published `LBKH` consolidations systematically reveals where new parliamentary amendments (`LOVC`) have already spawned active executive orders before the parent statute's `LBKH` is updated:
- **Elforsyningsloven:** `BEK nr 892 af 09/10/2026` ([`B20260089205`](https://www.retsinformation.dk/eli/lta/2026/892)) relies on `§ 24, stk. 4 og 5` (enacted by `LOV nr 866 af 07/10/2026`), absent from `LBK nr 544/2026` (`maxStk=3`).
- **Sundhedsloven / Praksisklagenævnet:** `BEK nr 997/2026` and `BEK nr 998/2026` (13 Nov 2026) invoke `§ 233 b` and `§ 233 d` (enacted by `LOV nr 1764 af 29/12/2025`), absent from `LBK nr 896 af 05/10/2026`.
- **Selskabsloven & Konkursloven:** `BEK nr 993 af 11/11/2026` invokes `Selskabsloven § 8 d, stk. 10-12` and `Konkursloven § 6 a, stk. 8-10` (enacted by `LOV nr 1765 af 29/12/2025`), not yet consolidated in the current `LBKH`s.
- **Straffeloven (`§ 241 a`, `§ 249, stk. 2`):** Six 2026 primary consolidations still outpace `LBK nr 1294/2025`.

### Category D — Official Retsinformation.dk Lex Dania XML Structural & Encoding Anomalies (Layer 1)
Direct structural audit of all **7,612** modern Lex Dania XML documents with `<DokumentIndhold>` uncovered:
- **441 converter placeholder IDs across 39 active instruments:** XML `id` attributes literally carry `…Id_value_Could_Not_Be_Extracted_From_Explicatus` (e.g., *Kommissionsloven*, `LBK nr 332/2014`).
- **Swallowed `<Paragraf>` and `<Stk>` labels:** e.g., `A20130021329` (`LBK nr 213/2013`) embeds `§ 29 h.` inside `§ 29 g, stk. 1`; `A20180125229` (`LBK nr 1252/2018`) embeds `§ 20 a.` inside `§ 20, stk. 2`; and **30** instruments (**34** candidates after excluding quoted statutes) encode `Stk. N.` as plain text inside the preceding `<Stk>` (including **Årsregnskabsloven 2026**, `LBK nr 402/2026`, `§ 119`).
- **875 of 7,612 XML instruments (11.5%)** contain invisible Unicode formatting characters (category `Cf`: `17,113` total occurrences, `14,188` inside words — `490` docs with `U+00AD`, `375` with `U+200D`, `239` with `U+200C`, `14` with `U+200B`, `1` with `U+FEFF`).
- **2** unconditional duplicate paragraph keys (`BEK nr 228/2024` and `BEK nr 1134/2012`) and **19** instruments (**26** instances) with irregular `<Explicatus>` headers.

---

## 6. Reproducibility & Clean-Room Artifacts

- Frozen Tier 2 catalog & manifest: `data/catalog_tier2.json`, `data/manifest_tier2.json`, `data/manifest_tier2.sha256`
- Frozen Tier 2 parsed corpus (Parser v7.1): `data/parsed_tier2.json`
- Full fault tables, broken *hjemmel* table & precision audit: `results/tier2/counts.json`, `results/tier2/corpus_analysis.json`, `results/tier2/dangling_refs.csv`, `results/tier2/broken_hjemmel.csv`, `results/tier2/spot_checks.md`, `results/tier2/precision_sample.md`
- Tier 1 archive preserved intact: `results/tier1/`
- Clean-room kernel & TCB audit (Fable 5.2, 10 Dec 2026): `results/tier2/01_kernel_tcb_audit.md` (zero discrepancies across all 16,517 tarball files, 154,055 paragraphs, and 7,229 faults)
- Verification receipt: `results/tier2/colab_receipt_tier2.json` (`PASSED`, `2,797.84 s`, `tarball_sha256=62cbeb41eea619c76077b5fb3f0819f677e2d3474c4e81e85b776f7a061c4507`)
- Negative tamper & parser unit test suite: `tests/test_tamper.py` (`9/9` kernel controls + comprehensive Danish legal parser unit suite)
