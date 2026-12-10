# `lean-danish-law` — Tier 1 Formal Verification & Forensic Report

> **Historical archive & errata note (added 10 Dec 2026 for v1.0.1):** This report is preserved as the frozen Tier 1 snapshot (1,566 primary statutes) superseded by [`results/tier2/tier2_forensic_report.md`](../tier2/tier2_forensic_report.md). Three corrections apply to the text below: (1) **Atomskadeerstatningsloven `§ 31`** is present in the statute but encoded as `31.` without the `§` symbol in XML (an XML header anomaly, not a missing section); (2) in Category B item 6, `A20260046829` is **FAIF-loven** (*LBK nr 468/2026*), not *Lov om forsikringsformidling*; (3) JSON receipts with SHA-256 hashes are checksummed build receipts, not cryptographically signed documents; and raw structural hits may reflect staged entry into force or transitional clauses (see Tier 2 report).

**Snapshot date:** 10 December 2026  
**Scope:** Complete Tier 1 valid Danish primary legislation (`LOVH` 842 + `LBKH` 703 + `DSKH` 21 = **1,566 acts**, 1665–2026)  
**Verifier:** Core Lean 4 (`leanprover/lean4:v4.33.1`, zero Mathlib, zero `sorry`, zero `native_decide`, zero extra axioms)

---

## 1. Executive Summary & Kernel Verification Receipt

All **1,566 valid primary Danish acts** published on [Retsinformation.dk](https://www.retsinformation.dk/) (`h=false`, `dt ∈ {10, 30, 40}`) were harvested with SHA-256 checksums, parsed deterministically (modern Lex Dania XML + automatic pre-2008 `documentHtml` fallback including *Danmarks Riges Grundlov*), translated into strictly sorted Lean 4 Binary Search Trees (`BST`), and **100 % kernel-verified via `decide +kernel`**.

| Metric | Verified Value |
|---|---|
| Valid primary Danish acts harvested | **1,566** (`842 LOVH`, `703 LBKH`, `21 DSKH`, `0` fetch errors) |
| Parse coverage | `1,001` XML + `430` pre-2008 HTML fallback + `32` official Retsinformation stubs + `103` ancient/non-`§` acts (incl. *Kongeloven* 1665 & *Danske Lov* 1683) |
| Structural paragraphs (`§`) in sorted BSTs | **51,608** (`2,899` explicitly `(Ophævet)`) |
| Layer 1 official `<Meta>` `<Ref_Accn>` checked | **1,640** (`121` in Tier 1 corpus, `1,519` historical/external) |
| Layer 2 internal `§` / `stk.` references checked | **107,148** (`105,834` valid, **1,314** kernel-verified faults) |
| Layer 2 cross-law external references checked | **17,481** (`16,698` valid, **783** kernel-verified faults) |
| Lean 4 modules compiled cleanly (`lake build`) | **2,446** `.lean` files (`1,566 D/`, `850 C/`, `14 Meta/`, `Batch/`, `Index`, `Basic`) |
| Lean 4 kernel theorems verified (`decide +kernel`) | **7,110** |
| Build time (Google Colab 8 vCPU / 50 GiB RAM) | **474.53 s** (`7m 55s`) |
| Source audit (`sorry`, `admit`, `native_decide`, `axiom`, `unsafe`) | **0 violations** across all 2,446 files |
| Axiom audit (`#print axioms`) | Standard Lean 4 axioms only (`[propext, Classical.choice, Quot.sound]`); **0 banned axioms** |
| Negative tamper controls (Lean 4 kernel rejection tests) | **6 / 6 PASSED** (1 positive baseline + 5 negative tamper rejections) |
| Verified tarball SHA-256 | `d4b5847ccee1e03cfc223c44d4c6eb653e4b2317e8bc2cc52c7299e3cbc6ca93` |

---

## 2. Formal Soundness Guarantee (`DkLaw/Basic.lean`)

Unlike external witness-position checkers (which can prove existence but cannot prevent a buggy generator from fabricating a missing target), `DkLaw/Basic.lean` proves inside the Lean 4 kernel itself:

- `BST.find_some_mem`: `t.find q = some v → t.mem q v` (**soundness**)
- `BST.mem_find_some`: `t.isSorted = true → t.mem q v → t.find q = some v` (**lookup completeness**)
- `BST.find_eq_some_iff_mem`: `t.isSorted = true → (t.find q = some v ↔ t.mem q v)` (**bidirectional equivalence**)
- `BST.find_none_not_mem`: `t.isSorted = true → t.find q = none → ∀ v, ¬ t.mem q v` (**negative completeness**)

Every law module `DkLaw/D/<accn>.lean` proves `law.paras.isSorted = true` and `checkIntParaRefs law intRefs = expectedIntFaults` via `decide +kernel`. Every cross-law module `DkLaw/C/<accn>.lean` imports only `D/` modules (guaranteeing zero import cycles even for mutually citing statutes) and proves `checkExtParaRefsTo D.<target>.law extRefs = expectedExtFaults` via `decide +kernel`.

**What Lean 4 proves:** Given the parsed structural tree and extracted citation list, every accepted reference targets an existing active paragraph/subsection, and every reported fault is mathematically guaranteed absent, repealed, or out of range in the parsed statute.  
**What Lean 4 does NOT prove:** Legal interpretation, case law, preparatory works (*forarbejder*), or that an existing target paragraph is substantively the one Parliament intended.

---

## 3. Forensic Taxonomy of Verified Findings (Spot-Checked Against Official XML)

Manual forensic verification against raw Retsinformation.dk XML reveals four distinct classes of real-world findings across current Danish legislation:

### Category A — True Internal Drafting & Consolidation Defects
Active operative provisions citing a missing paragraph, repealed paragraph, repealed subsection, or out-of-range subsection inside the **same** statute:

1. **Atomskadeerstatningsloven** ([`A20140099329`](https://www.retsinformation.dk/eli/lta/2014/993)) — **`§ 31` absent from law**, yet `§ 32`, `§ 33`, and `§ 35` all cite `§ 31` (*"dels af staten i medfør af § 31"*, *"Erstatning efter §§ 30 og 31"*). XML jumps directly from `§ 30.` to `§ 32.`.
2. **Elforsyningsloven (2026)** ([`A20260054429`](https://www.retsinformation.dk/eli/lta/2026/544)) — `§ 72 f, stk. 1` cites **`§ 6 c, stk. 7`**, while `§ 6 c` has only **2** subsections (`maxStk = 2`).
3. **Betalingsloven (2026)** ([`A20260046329`](https://www.retsinformation.dk/eli/lta/2026/463)) — `§ 54` cites **`§ 50, stk. 3`**, while `§ 50` has only **2** subsections (`maxStk = 2`).
4. **Graveloven** ([`A20190084529`](https://www.retsinformation.dk/eli/lta/2019/845)) — `§ 8 c, stk. 1` cites **`§ 8 a, stk. 1, 4 og 5`**, while `§ 8 a` has only **4** subsections (`maxStk = 4`).
5. **Fondsloven** ([`A20200202029`](https://www.retsinformation.dk/eli/lta/2020/2020)) — `§ 57, stk. 3` cites **`§ 12, stk. 2`**, while `§ 12` has only **1** subsection (`maxStk = 1`).
6. **Elafgiftsloven** ([`A20230128429`](https://www.retsinformation.dk/eli/lta/2023/1284)) — `§ 15, stk. 1` cites **`§ 19, stk. 3`**, exceeding `§ 19`'s actual subsection count.
7. **Udlændingeloven (2026)** ([`A20260095329`](https://www.retsinformation.dk/eli/lta/2026/953)) — `§ 48, stk. 2` cites **`§ 37 k`**, which is explicitly `(Ophævet)` in the same consolidation.
8. **Gammelførtidspensionloven (2026)** ([`A20260089729`](https://www.retsinformation.dk/eli/lta/2026/897)) — `§ 38, stk. 2` and `stk. 6` cite **`§ 45 f`**, which is explicitly `(Ophævet)`.
9. **Boligbyggeriloven** ([`A20110090329`](https://www.retsinformation.dk/eli/lta/2011/903)) — `§ 75, stk. 1` cites **`§ 67, stk. 1`** AND `§ 67, stk. 7` itself cites **`stk. 6`** (*"de i stk. 6 nævnte vedtægter"*), while `§ 67, stk. 1-6` are all explicitly `(Ophævet)`.
10. **Aktivloven (2026)** ([`A20260079329`](https://www.retsinformation.dk/eli/lta/2026/793)) — `§ 117 a` cites **`§ 87`**, which is absent from the law (jumps from `§ 86` to `§ 88`).

### Category B — Cross-Law Statutory Drift (Target Repealed or Shrunk Without Updating Citing Act)
Active 2026 consolidations citing provisions in *another* Danish act that have been repealed, moved, or renumbered:

1. **Udlændingeloven (2026)** ([`A20260095329`](https://www.retsinformation.dk/eli/lta/2026/953)) `§ 62 l, stk. 1` → **Serviceloven (2026)** ([`A20260064129`](https://www.retsinformation.dk/eli/lta/2026/641)) **`§ 66, stk. 1`** (*"et anbringelsessted, jf. § 66, stk. 1, i lov om social service"*) — `§ 66` was removed from Serviceloven following the *Barnets lov* reform, yet Udlændingeloven (2026) still cites it.
2. **Lægemiddelloven (2026)** ([`A20260096829`](https://www.retsinformation.dk/eli/lta/2026/968)) `§ 56, stk. 2` → **Sundhedsloven (2026)** ([`A20260089629`](https://www.retsinformation.dk/eli/lta/2026/896)) **`§ 157, stk. 1`** — explicitly `(Ophævet)`.
3. **Barnets lov (2026)** ([`A20260064229`](https://www.retsinformation.dk/eli/lta/2026/642)) `§ 13, stk. 6` → **Serviceloven (2026)** ([`A20260064129`](https://www.retsinformation.dk/eli/lta/2026/641)) **`§ 194, stk. 2`** — explicitly `(Ophævet)`.
4. **Hvidvaskloven (2026)** ([`A20260043329`](https://www.retsinformation.dk/eli/lta/2026/433)) `§ 56, stk. 3` → **Lov om finansiel virksomhed (2026)** ([`A20260043229`](https://www.retsinformation.dk/eli/lta/2026/432)) **`§ 222`** — explicitly `(Ophævet)`.
5. **Ungdomsskoleloven (2026)** ([`A20260044129`](https://www.retsinformation.dk/eli/lta/2026/441)) `§ 5, stk. 1` → **Færdselsloven (2026)** ([`A20260011829`](https://www.retsinformation.dk/eli/lta/2026/118)) **`§ 124 d, stk. 2 og 3`** — explicitly `(Ophævet)`.
6. **Lov om forsikringsformidling (2026)** ([`A20260046829`](https://www.retsinformation.dk/eli/lta/2026/468)) `§ 164, stk. 1` → **Markedsføringsloven (2024)** ([`A20240142029`](https://www.retsinformation.dk/eli/lta/2024/1420)) **`§ 22, stk. 2`** — `§ 22` has only **1** subsection (`maxStk = 1`, now covering business identifiers rather than pre-2017 procedural rules).
7. **Lov om fondsmæglerselskaber (2026)** ([`A20260046729`](https://www.retsinformation.dk/eli/lta/2026/467)) `§ 255, stk. 1` → **Lov om kapitalmarkeder (2026)** ([`A20260046429`](https://www.retsinformation.dk/eli/lta/2026/464)) **`§ 217, stk. 1-5 og 8`** — `§ 217` has only **1** subsection (`maxStk = 1`).
8. **Jordforureningsloven (2026)** ([`A20260096429`](https://www.retsinformation.dk/eli/lta/2026/964)) `§ 75, stk. 2` → **Vejloven (2024)** ([`A20240043529`](https://www.retsinformation.dk/eli/lta/2024/435)) **`§ 51, stk. 1 og 3-7`** — `§ 51` has only **3** subsections (`maxStk = 3`).
9. **Selskabsskatteloven (2026)** ([`A20260098429`](https://www.retsinformation.dk/eli/lta/2026/984)) `§ 35 o` → **Ejendomsavancebeskatningsloven** ([`A20190013229`](https://www.retsinformation.dk/eli/lta/2019/132)) **`§ 4, stk. 4-9`** — `§ 4` has only **8** subsections (`maxStk = 8`).

### Category C — Statutory Consolidation Lag (Unconsolidated `LOVC` Drift)
Our cross-law checker systematically exposes where a newer consolidation (`LBKH`) cites sections enacted by a recent amending act (`LOVC`) that have **not yet been consolidated** into the target law's official `LBKH`:

- **Straffeloven consolidation lag (2026):** Six separate 2026 consolidations (**Pensionsloven** `A20260097029`, **Gammelførtidspensionloven** `A20260089729`, **Aktivloven** `A20260079329`, `A20260097529`, `A20260080829`, `A20260080729`) cite **`Straffeloven § 241 a`** and **`§ 249, stk. 2`**, introduced by amending act `LOV nr 263 af 11/02/2026` (`/eli/lta/2026/263`). Because Straffeloven's latest official consolidation on Retsinformation.dk remains `A20250129429` (2025), those six acts currently point to absent/out-of-range targets in the published consolidated Straffelov.

### Category D — Official Retsinformation.dk Lex Dania XML Encoding Defects (Layer 1)
Direct structural audit of all 1,001 official Lex Dania XML primary acts uncovered:

- **384 of 1,001 XML acts** embed invisible Unicode characters (`\u00ad` soft hyphens and `\u200c`/`\u200d` zero-width joiners) inside words (e.g., `adopti\u200donsloven` in *Barnets lov* `A20260064229`; `<Explicatus>\u200c</Explicatus>` in *Tjenestemandsloven* `A20170051129`).
- **Swallowed `<Paragraf>` tags:** In `A20130021329`, `§ 29 h.` is accidentally encoded inside `§ 29 g.`'s `<Stk>` rather than as its own `<Paragraf>` element; in `A19200025830`, all sections `§ 2`–`§ 41` sit inside a single `<Paragraf>` with `<Explicatus>Vi Christian den Tiende,</Explicatus>`.
- **Malformed `<Explicatus>` headers:** `Byggeloven` (`A20160117829`) has `'§ 31 D,'` (trailing comma); `Erhvervslejeloven` (`A20220144629`) has `<Stk><Explicatus>»Stk. 4.</Explicatus>`; `VFV-loven` (`A20170103829`) has duplicate bare `'§'` headers with no number.

---

## 4. Reproducibility & Clean-Room Artifacts

- Frozen Tier 1 catalog & SHA-256: `data/catalog_tier1.json`, `data/catalog_tier1.sha256`
- Frozen Tier 1 manifest (all 1,566 XML + HTML fallback SHA-256 hashes): `data/manifest_tier1.json`
- Frozen Tier 1 parsed corpus: `data/parsed_tier1.json`
- Full fault tables & counts: `results/tier1/counts.json`, `results/tier1/dangling_refs.csv`, `results/tier1/spot_checks.md`
- Signed Lean 4 kernel verification receipt: `results/tier1/colab_receipt_tier1.json`
- Negative tamper & parser unit test suite: `tests/test_tamper.py`
