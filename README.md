# `lean-danish-law` 🇩🇰

**Core Lean 4 formal structural & cross-reference verification of the complete valid Danish statutory corpus — all 10,142 active laws, statutory consolidations, royal decrees, and ministerial executive orders (1665–2026).**

*By **Anders Houlberg** (Research Lead), with **Joan**, **Anton**, and **Gemini** — Published by **[Ainders](https://ainders.dk)**.*

[![Live Explorer](https://img.shields.io/badge/Interactive%20Explorer-Live%20on%20GitHub%20Pages-0f766e?style=for-the-badge)](https://joangorting.github.io/lean-danish-law/)
[![Lean 4](https://img.shields.io/badge/Lean%204-v4.33.1%20Core%20Only-1d4ed8?style=for-the-badge)](#lean-4-verification-architecture)
[![CI Verify](https://github.com/joangorting/lean-danish-law/actions/workflows/verify.yml/badge.svg)](https://github.com/joangorting/lean-danish-law/actions/workflows/verify.yml)
[![Status](https://img.shields.io/badge/Kernel%20Build-33%2C991%20Theorems%20PASSED-15803d?style=for-the-badge)](results/tier2/colab_receipt_tier2.json)

> **Interactive Explorer:** Browse all 32 ministries, 459 broken enabling-authority (*hjemmel*) citations, 7,229 kernel-verified structural faults, and direct links to [Retsinformation.dk](https://www.retsinformation.dk/) at **[joangorting.github.io/lean-danish-law](https://joangorting.github.io/lean-danish-law/)**.

---

## Verified Headline Numbers (Snapshot: 10 December 2026)

| Metric | Verified Result |
|---|---|
| Valid Danish legal instruments harvested | **10,142** (`842 LOVH`, `703 LBKH`, `21 DSKH`, `8,446 BEKH`, `130 ANDH` — `0` fetch errors, `100%` HTML fallback for all `2,530` pre-2008 docs) |
| Structural paragraphs (`§`) in sorted Lean 4 BSTs | **154,055** (`2,918` explicitly marked `(Ophævet)`) |
| Layer 1 official `<Meta>` `<Ref_Accn>` checked | **12,537** (`8,321` in valid national corpus, `4,216` outside/historical) |
| Layer 2 internal `§` / `stk.` references checked | **231,619** (`227,250` valid, **4,369** kernel-verified faults) |
| Layer 2 cross-instrument references checked | **68,452** (`68,589` extracted; `137` targets lack paragraph tables; `65,592` valid, **2,860** kernel-verified faults) |
| Broken `BEKH` `<Indledning>` enabling-authority (*hjemmel*) citations | **459** across **280** valid executive orders & **153** parent statutes (**80** pointing directly to `(Ophævet)` sections; **100%** precision in stratified sample) |
| Lean 4 modules verified | **16,514** `.lean` files (`10,142 D/`, `6,131 C/`, `32 Index/`, `124 Meta/`, `82 Batch/`, `Index`, `Basic`, `DkLaw`) |
| Lean 4 kernel theorems verified | **33,991** (`33,974` generated `by decide +kernel` + `17` formal metatheorems in `DkLaw/Basic.lean`; `4,458` generated theorems are over empty tables/lists) |
| Clean Lean 4 kernel build (`v4.33.1`) | **PASSED** in **2,797.84 s** (46m 38s, 8 vCPU Colab, `0` forbidden tokens, standard Lean axioms only `[propext, Classical.choice, Quot.sound]`, **9/9** tamper controls passed) |
| Independent clean-room TCB & zero-gap audit | **PASSED** (`0` discrepancies across all `16,517` tarball files, `154,055` paragraphs, and `7,229` faults — see [`results/tier2/01_kernel_tcb_audit.md`](results/tier2/01_kernel_tcb_audit.md)) |

---

## Selected Raw-XML-Verified Highlights

Every item below was independently verified verbatim against the raw Lex Dania XML harvested from Retsinformation.dk **and** cross-checked against subsequent amending acts/orders during our multi-model red-team audit (Gemini, Fable, and Astra):

1. **Active penal provisions with missing `§` symbols (`stk_out_of_range`, verified against subsequent amendments):**
   - **Knive og blankvåben m.v. (Justitsministeriet)** ([BEK nr 179 af 22/02/2018](https://www.retsinformation.dk/eli/lta/2018/179)): Penal provision `§ 21, stk. 3` (penalties up to 2 years' imprisonment via `stk. 1`) reads verbatim *"afgørelser truffet i medfør af **`§ 17, stk. 3 eller 20`**"*, whereas `§ 17` has only **4 subsections** (`stk. 1–4`) and `§ 20` is a separate section on permit revocation decisions (both subsequent amending orders `BEK 780/2018` and `BEK 1103/2018` touch only `§§ 1, 2, 15`).
   - **Kulturbankebekendtgørelsen** ([BEK nr 116 af 29/01/2021](https://www.retsinformation.dk/eli/lta/2021/116)): Penal provision `§ 13, stk. 1, nr. 1` reads verbatim *"`§ 10, stk. 1-2 og 11`"*, where `§ 10` has only **2 subsections** and `§ 11` is the substantive section on harvesting/maintenance (missing `§` before `11`; `0` subsequent amending orders).
2. **Official Lex Dania XML structural & encoding anomalies (Layer 1, 7,612 XML instruments with `<DokumentIndhold>`):**
   - **441 converter placeholder IDs across 39 active instruments:** XML `id` attributes literally carry `…Id_value_Could_Not_Be_Extracted_From_Explicatus` (e.g., *Kommissionsloven*, [LBK nr 332/2014](https://www.retsinformation.dk/eli/lta/2014/332)).
   - **Swallowed `<Paragraf>` and `<Stk>` headers:** e.g., `§ 29 h.` inside `§ 29 g, stk. 1` in [LBK nr 213/2013](https://www.retsinformation.dk/eli/lta/2013/213); `§ 20 a.` inside `§ 20, stk. 2` in [LBK nr 1252/2018](https://www.retsinformation.dk/eli/lta/2018/1252); and `Stk. 3.` embedded inside `stk. 2` of `§ 119` in **Årsregnskabsloven (2026)** ([LBK nr 402/2026](https://www.retsinformation.dk/eli/lta/2026/402)).
   - **875 of 7,612 XML instruments (11.5%)** contain invisible Unicode formatting characters (category `Cf`: `U+00AD`, `U+200D`, `U+200C`, `U+200B`, `U+FEFF` — `17,113` total occurrences, `14,188` inside words such as `adopti\u200donsloven`), hindering exact string matching on XML extracts.
3. **Important legal-versioning caveat (caught by independent red-team review):**
   - A structural mismatch in a consolidated act (`LBKH`) or executive order (`BEKH`) is **not** automatically a legal defect. For example, several 2026 financial consolidations (such as FAIF-loven `LBK 468/2026 § 190, stk. 2 → § 66 a, stk. 8 og 10`) reference subsections enacted by `LOV nr 712 af 20/06/2025` (ESAP) that enter into force in 2028/2030 and are intentionally omitted from the current consolidation per its introductory note. Similarly, executive orders citing `(Ophævet)` parent sections may remain in force under explicit transitional clauses (*"forbliver i kraft, indtil de ophæves eller afløses"*) or have updated preambles in subsequent amending orders (`BEKC`). Always verify legal status against Retsinformation.dk.

---

## Lean 4 Verification Architecture

Unlike flat linear-scan checks, `DkLaw/Basic.lean` implements **strictly sorted Binary Search Trees (`BST`)** and a **32-bucket sharded national index** in pure core Lean 4 (`v4.33.1`, zero Mathlib, zero `sorry`, zero `native_decide`):

- **Soundness & negative completeness (`17` metatheorems in `DkLaw/Basic.lean`):** Every `BST` is kernel-checked to be strictly sorted (`paras_sorted`, `bucket_sorted`), so `BST.find_some_mem` guarantees existence of valid targets and `BST.find_none_not_mem` guarantees **mathematical absence** of reported missing targets.
- **Proof boundary (what Lean 4 proves vs. does NOT prove):**
  - **Proved by Lean 4's kernel:** Given the parsed structural BSTs and extracted reference lists, every accepted citation resolves to an active paragraph/subsection, every reported fault is mathematically genuine against the parsed trees, and every Layer 1 `<Ref_Accn>` classification matches the 32-bucket corpus index.
  - **Not proved by Lean 4:** Legal interpretation, court precedent, preparatory works (*forarbejder*), un-consolidated amending acts (`LOVC`), or natural-language parser recall/precision. See Section 4 of [`results/tier2/tier2_forensic_report.md`](results/tier2/tier2_forensic_report.md) for our non-cherry-picked 75-sample stratified precision audit (ranging from **100.0%** on `tier2_bek_hjemmel` and **73.3%** on `tier1_external` down to **20.0%** on `tier2_bek_internal` due to implicit parent-law delegation lists).

---

## Repository Structure & Clean-Room Reproduction

All **16,514 generated `.lean` modules** are committed directly in `DkLaw/` so `git clone && lake build` works out of the box (and individual statutes such as the Danish Constitution [`DkLaw/D/A19530016930.lean`](DkLaw/D/A19530016930.lean) or FAIF-loven [`DkLaw/D/A20260046829.lean`](DkLaw/D/A20260046829.lean) can be read directly on GitHub). The frozen build archive is also attached to **[GitHub Release `v1.0.0`](https://github.com/joangorting/lean-danish-law/releases/tag/v1.0.0)** as `dklaw_src_tier2.tar.gz` (SHA-256 `62cbeb41eea619c76077b5fb3f0819f677e2d3474c4e81e85b776f7a061c4507`, matching the Colab verification receipt).

- `DkLaw/Basic.lean` — Core Lean 4 BST, checkers, and 17 kernel-checked metatheorems
- `DkLaw/D/` — All 10,142 Danish statutes, consolidations, royal decrees, and executive orders as sorted BSTs + internal reference theorems
- `DkLaw/C/` — 6,131 cross-instrument citation verification modules
- `DkLaw/Index/` & `DkLaw/Meta/` — 32-bucket sharded national corpus index & 124 Layer 1 `<Meta>` verification shards
- `tools/` — Deterministic harvest (`harvest.py`), Lex Dania XML parser (`parse_xml.py`), Lean 4 generator (`generate.py`), local & Colab verifiers (`verify.py`, `colab_verify.py`), and corpus analyzer (`analyze_corpus.py`)
- `tests/test_tamper.py` — Positive + 8 negative Lean 4 kernel tamper controls + Danish parser unit suite
- `results/tier2/` — Full forensic report (`tier2_forensic_report.md`), verification receipt (`colab_receipt_tier2.json`), Fable's clean-room TCB audit (`01_kernel_tcb_audit.md` + `01_strengthening_lemmas.lean`), `broken_hjemmel.csv`, `dangling_refs.csv`, `precision_sample.md`, `counts.json`
- `docs/` — Static zero-dependency Interactive Explorer (served via GitHub Pages)
- `REPRODUCE.md` — Complete step-by-step reproduction guide (both kernel build and fresh harvest from Retsinformation.dk)

### Quick Start: Verify Locally in Core Lean 4

```bash
git clone https://github.com/joangorting/lean-danish-law.git
cd lean-danish-law

# Fast check: build core metatheorems + Constitution + run 9/9 Lean 4 kernel tamper controls
lake build DkLaw.Basic DkLaw.D.A19530016930
python3 tests/test_tamper.py

# Full national corpus build (all 16,514 modules / 33,991 theorems; ~45 min on 8 cores):
lake build
```

---

## Legal Disclaimer

This repository is an independent research and formal-verification project by [Ainders](https://ainders.dk). It is **not** an official publication of Danish law. The sole authoritative source of valid Danish legislation is **[Retsinformation.dk](https://www.retsinformation.dk/)** (Civilstyrelsen). Danish laws and executive orders are exempt from copyright under § 9 of the Danish Copyright Act (*Ophavsretsloven*).
