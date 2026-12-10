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

Every item below was verified verbatim against the raw Lex Dania XML harvested from Retsinformation.dk:

1. **Active penal provisions citing non-existent subsections (`stk_out_of_range`):**
   - **FAIF-loven (2026)** ([LBK nr 468 af 26/04/2026](https://www.retsinformation.dk/eli/lta/2026/468)): Penal provision `§ 190, stk. 2` criminalizes violation of **`§ 66 a, stk. 8 og 10`**, whereas `§ 66 a` in the exact same act has only **7 subsections** (`Stk. 1`–`Stk. 7`).
   - **Svovlafgiftsloven (2025)** ([LBK nr 362 af 03/04/2025](https://www.retsinformation.dk/eli/lta/2025/362)): Penal provision `§ 29, stk. 1` criminalizes violation of **`§ 31, stk. 3 og 5`**, whereas `§ 31` has only **2 subsections**.
   - **Kulturbankebekendtgørelsen** ([BEK nr 116 af 29/01/2021](https://www.retsinformation.dk/eli/lta/2021/116)): Penal provision `§ 13, stk. 1` cites `§ 10, stk. 1-2 og 11`, where `§ 10` has only **2 subsections** (a missing `§` turns `§ 11` into non-existent `§ 10, stk. 11`).
   - **Elforsyningsloven (2026)** `§ 72 f, stk. 1 → § 6 c, stk. 7` (`maxStk = 2`); **Betalingsloven (2026)** `§ 54 → § 50, stk. 3` (`maxStk = 2`).
2. **80 valid executive orders (`BEKH`) whose statutory enabling authority (*hjemmel*) is marked `(Ophævet)` in the current parent statute:**
   - **Udlændingeloven `§ 43 a`** (`(Ophævet)` in `LBK nr 953/2026`): 56 cross-instrument faults across valid instruments, including 8 `BEKH` enabling clauses.
   - **Færdselsloven `§§ 68 a–68 c`** (`(Ophævet)` in `LBK nr 118/2026`): 8 still-valid executive orders cite `§ 68 a` as enabling authority.
   - **Sundhedsloven `§ 157` / `§ 157 a`** (`(Ophævet)` in `LBK nr 896/2026`): 5 still-valid executive orders invoke `§ 157` in `<Indledning>`.
3. **National consolidation lag (`LOVC → LBKH` drift):** Active 2026 executive orders (e.g., under Elforsyningsloven, Sundhedsloven, Selskabsloven, Konkursloven) already rely on subsections enacted by 2025–2026 amending acts (`LOVC`) not yet incorporated into the parent `LBKH`.
4. **Official Lex Dania XML data-quality defects (Layer 1):** **875 of 7,612** modern XML documents (**11.5%**) contain invisible Unicode control characters (`U+00AD`, `U+200D`, `U+200C`, `U+200B`, `U+FEFF`) inside text/tags, plus swallowed `<Paragraf>` headers (`§ 20 a` inside `§ 20, stk. 2` in `LBK nr 1252/2018`).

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
