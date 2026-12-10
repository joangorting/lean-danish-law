# `lean-danish-law` 🇩🇰

> **Dansk resumé:** Et åbent, ikke-kommercielt forskningsprojekt fra [Ainders](https://ainders.dk), som i core Lean 4 (`v4.33.1`) maskinelt kontrollerer struktur og krydshenvisninger i de 10.142 katalogposter i fem gældende hoveddokumenttyper på Retsinformation.dk (pr. 10. december 2026; 154.055 paragraffer). Projektet er udført med AI-assistenter, er **ikke** en officiel udgave af dansk lovgivning, og strukturelle træffere i råtabellerne er **ikke** i sig selv juridiske fejl (trinvis ikrafttræden, overgangsregler og løse ændringsforskrifter indgår ikke i de automatiske råtal). Den bindende kundgørelse sker i Lovtidende (jf. lovtidendelovens § 3), og det statslige retsinformationssystem er [Retsinformation.dk](https://www.retsinformation.dk/).

**Core Lean 4 formal structural & cross-reference verification of 10,142 catalogued in-force Danish legal instruments (`LOVH`, `LBKH`, `DSKH`, `BEKH`, `ANDH`, snapshot 10 December 2026).**

*By **Anders Houlberg** (Research Lead), with AI research assistants **Joan** (`claude-fable-5-2`), **Anton** (`gpt-6.1-sol`), and **Gemini** (`gemini-4-neon-high`) — Published by **[Ainders](https://ainders.dk)**.*

[![Live Explorer](https://img.shields.io/badge/Interactive%20Explorer-Live%20on%20GitHub%20Pages-0f766e?style=for-the-badge)](https://joangorting.github.io/lean-danish-law/)
[![Lean 4](https://img.shields.io/badge/Lean%204-v4.33.1%20Core%20Only-1d4ed8?style=for-the-badge)](#lean-4-verification-architecture)
[![CI Sample Verify](https://github.com/joangorting/lean-danish-law/actions/workflows/verify.yml/badge.svg)](https://github.com/joangorting/lean-danish-law/actions/workflows/verify.yml)
[![Full Build](https://img.shields.io/badge/Full%20Build%20Receipt-33%2C991%20Theorems%20PASSED-15803d?style=for-the-badge)](results/tier2/colab_receipt_tier2.json)

> **Interactive Explorer:** Browse structural cross-reference candidates, ressort summaries, and direct links to [Retsinformation.dk](https://www.retsinformation.dk/) at **[joangorting.github.io/lean-danish-law](https://joangorting.github.io/lean-danish-law/)**.

---

## Verified Headline Numbers (Snapshot: 10 December 2026)

| Metric | Verified Result |
|---|---|
| Catalogued in-force Danish instruments harvested (`h=false`, 5 doc types) | **10,142** (`842 LOVH`, `703 LBKH`, `21 DSKH`, `8,446 BEKH`, `130 ANDH`; excludes separate amending acts `LOVC`/`BEKC`) |
| Document parse coverage | `7,612` Lex Dania XML with `<DokumentIndhold>` (`7,372` with `§` tables + `240` non-`§` XML); `2,530` fetched pre-2008 HTML fallbacks (`1,568` HTML-parsed, `722` non-`§`/unparsed HTML, `240` official text-free stubs) → `1,202` empty `§` trees total |
| Structural paragraphs (`§`) in sorted Lean 4 BSTs | **154,055** (`2,918` explicitly marked `(Ophævet)`) |
| Layer 1 official `<Meta>` `<Ref_Accn>` checked | **12,537** (`8,321` in scanned 10,142-doc set, `4,216` outside/historical) |
| Layer 2 internal `§` / `stk.` references checked | **231,619** (`227,250` resolved, **4,369** raw structural mismatches) |
| Layer 2 cross-instrument references checked | **68,452** (`68,589` extracted; `137` targets lack paragraph tables; `65,592` resolved, **2,860** raw structural mismatches) |
| Unresolved `BEKH` `<Indledning>` preamble citation rows (modern XML, non-range) | **459** rows across **280** executive orders & **153** parent statutes (includes consolidation lag, staged entry, transitional clauses, and later `BEKC` amendments — **not** 459 legal errors; 15/15 structurally confirmed in random sample, 95% CI `78.2–100%`) |
| Lean 4 modules verified | **16,514** `.lean` files (`10,142 D/`, `6,131 C/`, `32 Index/`, `124 Meta/`, `82 Batch/`, `Index`, `Basic`, `DkLaw`) |
| Lean 4 kernel theorems verified | **33,991** (`33,974` generated `by decide +kernel` + `17` hand-written metatheorems in `DkLaw/Basic.lean`; `4,458` generated theorems are over empty tables/lists) |
| Full clean Lean 4 kernel build (`v4.33.1`) | **PASSED** in **2,797.84 s** (46m 38s on 8-vCPU Colab, `0` forbidden tokens, standard Lean axioms only `[propext, Classical.choice, Quot.sound]`, **9/9** kernel controls passed: `1` positive + `8` negative) |
| Separate TCB & data-transfer audit (10 Dec 2026) | `0` data-transfer discrepancies on the frozen tarball (`results/tier2/01_kernel_tcb_audit.md`, which also documents gate caveats now hardened in CI) |

---

## Selected Amendment-Verified & Layer-1 XML Highlights

Unlike raw corpus counts, the specific highlights below were checked verbatim against raw Lex Dania XML **and** verified against registered subsequent amending acts/orders on Retsinformation.dk:

1. **Active penal provisions with missing `§` symbols (checked against subsequent amending orders):**
   - **Bekendtgørelse om knive og blankvåben m.v. (Justitsministeriet)** ([BEK nr 179 af 22/02/2018](https://www.retsinformation.dk/eli/lta/2018/179)): Penal provision `§ 21, stk. 3` (penalties up to 2 years' imprisonment via `stk. 1`) reads verbatim *"afgørelser truffet i medfør af **`§ 17, stk. 3 eller 20`**"*, whereas `§ 17` has only **4 subsections** (`stk. 1–4`) and `§ 20` is a separate section governing permit expiry/revocation decisions. Both registered amending orders (`BEK nr 780/2018` and `BEK nr 1103/2018`) modify only `§§ 1, 2, 15`.
   - **Bekendtgørelse om kulturbankeproduktion af muslinger og østers (Miljøministeriet)** ([BEK nr 116 af 29/01/2021](https://www.retsinformation.dk/eli/lta/2021/116)): Fine provision `§ 13, stk. 1, nr. 1` reads verbatim *"`§ 10, stk. 1-2 og 11`"*, whereas `§ 10` has only **2 subsections** and `§ 11` is the substantive section on harvesting/maintenance (missing `§` before `11`; `0` registered amending orders).
2. **Official Lex Dania XML structural & encoding observations (Layer 1, 7,612 XML instruments with `<DokumentIndhold>`):**
   - **441 converter placeholder IDs across 39 active instruments:** XML `id` attributes literally carry `…Id_value_Could_Not_Be_Extracted_From_Explicatus` (e.g., *Kommissionsloven*, [LBK nr 332/2014](https://www.retsinformation.dk/eli/lta/2014/332)).
   - **Swallowed `<Paragraf>` and `<Stk>` headers:** e.g., `§ 29 h.` inside `§ 29 g, stk. 1` in [LBK nr 213/2013](https://www.retsinformation.dk/eli/lta/2013/213); `§ 20 a.` inside `§ 20, stk. 2` in [LBK nr 1252/2018](https://www.retsinformation.dk/eli/lta/2018/1252); and `Stk. 3.` embedded inside `stk. 2` of `§ 119` in **Årsregnskabsloven (2026)** ([LBK nr 402/2026](https://www.retsinformation.dk/eli/lta/2026/402)).
   - **875 of 7,612 XML instruments (11.5%)** contain invisible Unicode formatting characters (category `Cf`: `U+00AD`, `U+200D`, `U+200C`, `U+200B`, `U+FEFF` — `17,113` total occurrences, `14,188` inside words such as `adopti\u200donsloven`), which affects exact string matching on XML extracts.
3. **Legal-versioning scope (staged entry into force & transitional clauses):**
   - A structural mismatch in a consolidated act (`LBKH`) or executive order (`BEKH`) is **not** automatically a legal defect. Several 2026 financial consolidations (e.g., FAIF-loven `LBK 468/2026 § 190, stk. 2 → § 66 a, stk. 8 og 10`) reference subsections enacted by `LOV nr 712 af 20/06/2025` (ESAP) with staged 2028/2030 entry into force (omitted from the current consolidation per its introductory note). Likewise, executive orders citing `(Ophævet)` parent sections may remain in force under explicit transitional clauses (*"forbliver i kraft, indtil de ophæves eller afløses"*) or have updated preambles in subsequent amending orders (`BEKC`). Always verify legal status on Retsinformation.dk.

---

## Lean 4 Verification Architecture & Proof Boundary

`DkLaw/Basic.lean` implements **strictly sorted Binary Search Trees (`BST`)** and a **32-bucket sharded index** in core Lean 4 (`v4.33.1`, zero Mathlib, zero `sorry`, zero `native_decide`):

- **Proved inside Lean 4's kernel:**
  - `17` hand-written metatheorems in `DkLaw/Basic.lean` establishing BST lookup soundness (`BST.find_some_mem`), completeness (`BST.find_eq_some_iff_mem`), negative absence (`BST.find_none_not_mem`), single-reference checker soundness/completeness (`checkOnePara_*`), empty-fault list soundness, and bucket disjointness (`BST.bucket_disjoint_not_mem`).
  - `33,974` generated `by decide +kernel` equalities verifying strict BST ordering (`paras_sorted`, `bucket_sorted`), bucket membership (`bucket_partition`), and exact checker outputs on every generated chunk.
- **Verified externally (generator invariants, audited in `results/tier2/01_kernel_tcb_audit.md`):**
  - Exact 1:1 data transfer from `parsed_tier2.json` to Lean literals, matching `targetAccn` in `C/` chunks, well-formed `ParaInfo` metadata (`maxStk >= 1` for active paragraphs), and global 32-bucket composition (proposed Lean strengthening lemmas are in `results/tier2/01_strengthening_lemmas.lean`).
- **Not proved by Lean 4:**
  - Legal interpretation, court precedent, preparatory works (*forarbejder*), staged entry-into-force notes, transitional clauses, amending acts (`LOVC`/`BEKC`), or parser recall/precision on ambiguous natural-language prose. See Section 4 of [`results/tier2/tier2_forensic_report.md`](results/tier2/tier2_forensic_report.md) for our stratified 75-sample precision audit.

---

## Repository Structure & Quick Start

All **16,514 `.lean` modules** are committed directly in `DkLaw/` (e.g., Danish Constitution [`DkLaw/D/A19530016930.lean`](DkLaw/D/A19530016930.lean), Knive og blankvåben [`DkLaw/D/B20180017905.lean`](DkLaw/D/B20180017905.lean)). See [`REPRODUCE.md`](REPRODUCE.md) for full instructions.

```bash
git clone https://github.com/joangorting/lean-danish-law.git
cd lean-danish-law

# Fast local check (~1–2 min): core metatheorems + sample statutes + 9/9 Lean 4 kernel controls
lake build DkLaw.Basic DkLaw.D.A19530016930 DkLaw.D.A20260046829 DkLaw.Index.B_0
python3 tests/test_tamper.py

# Full national corpus build (all 16,514 modules / 33,991 theorems; ~47 min on 8 cores):
lake build
```

Note: The GitHub Actions CI badge reflects the fast sample build + full 16,514-file source audit + 9/9 kernel controls; the full 46m 38s build receipt is in [`results/tier2/colab_receipt_tier2.json`](results/tier2/colab_receipt_tier2.json).

---

## Legal Disclaimer

This repository is an independent, non-commercial research project published by [Ainders](https://ainders.dk). It is **not** an official publication of Danish law. The binding promulgation of Danish statutes and executive orders is **Lovtidende** (pursuant to § 3 of *Lovtidendeloven*), and the official state legal information system is **[Retsinformation.dk](https://www.retsinformation.dk/)** (Civilstyrelsen). Danish laws and executive orders are exempt from copyright under § 9 of the Danish Copyright Act (*Ophavsretsloven*).
