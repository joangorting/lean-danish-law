# Changelog

All notable changes to `lean-danish-law` are documented in this file.

> **Immutability Guarantee:** All frozen `v1.0.1` verification artifacts (`DkLaw/`, `DkLaw.lean`, `results/tier1/`, `results/tier2/`, and the 10 December 2026 `10,142`-instrument corpus receipts) remain **byte-identical** in `v2.0.0`. Every `v2.0.0` addition lives in additive directories (`DkTimeline/`, `DkRules/`, `StkRewrite/`, `RealmPartition/`, `DkHjemmel/`, `DkDefinitions/`, `v2_tools/`, `results/v2/`).

---

## [2.0.0] — 2026-12-11

### Added — Core Lean 4 Libraries (`v4.33.1`, Zero Mathlib, Zero `sorry`, Zero `native_decide`)

All 6 approved `v2.0.0` Lean 4 workspaces total **77 positive `.lean` files and 723 kernel-checked theorems** (plus **19 negative-control tamper modules** verified to fail with the exact Lean kernel `decide` refutation), using standard Lean axioms only (`[propext, Classical.choice, Quot.sound]` or axiom-free):

- **`DkTimeline/` (Track 1 — 4 files, 34 theorems):** Time-indexed statutory dependency and blast-radius formalization (`LawTimeline`, paragraph-to-subsection subsumption `SecId.subsumes`, `DK`/`GL`/`FO` territorial separation, repeal-guarded blast radius, and a curated witness encoding of the `30` staged-entry `LOV nr. 712/2025` ESAP penal citations resolving `30 → 29 → 25 → 0` through `2030-01-10`). ESAP items are editor-documented staged-entry sequencing artifacts that are legally inert until commencement.
- **`DkRules/` (Track 3 — 8 files, 96 theorems + `dkrules_eval` executable):** Exact-integer (zero-float) formalization of *Personskatteloven* (2026 reform), *Børne- og ungeydelsesloven* (2025/2026), *Boligstøtteloven* (2003 statutory base & 2026 *satsvejledning* `VEJ nr 9336/2026`), and `§ 20` indexation (`13` ministerial decrees 2014–2026 → `R_2026 = 137.3`). Verified with **`3,457 / 3,457`** exact integer cross-checks (`v2_tools/verify_rules.py`) against primary XML sources in `results/v2/sources_cache/`.
- **`StkRewrite/` (Track 7 — 30 files, 331 theorems + 9/9 tamper controls):** Formal *stk.*-renumbering rewrite algebra (`AddressState`, `RewriteOp`, injectivity, disjointness, and positive subsection guards `stk ≥ 1`) across all structural amendment sections in the 10-bill 2026–27 Folketinget snapshot (*som fremsat*, 10 December 2026). Surfaces the silent no-op replacement in `L 106 § 4, nr. 54`.
- **`RealmPartition/` (Track 8 — 3 files, 74 theorems + 5/5 tamper controls):** Kernel-verified balanced-BST partition of all `10,142` catalogued instruments into pairwise-disjoint metropolitan Denmark (`9,217 DK`), Greenland (`537 GL`), and Faroe Islands (`388 FO`) subsets (`dkTree ⊔ glTree ⊔ foTree = corpusTree`), exported as canonical `results/v2/realm_partition_map.json`.
- **`DkHjemmel/` (Wave 2 Track 9 — 30 files, 176 theorems + 3/3 tamper controls):** Hardened structural enabling-clause (`hjemmel`) verification with closed inductive `ParaStatus` (`active | repealed`) and strict `targetAccn` enforcement in `checkExtParaRefsTo`. Kernel-proves all `68` cleaned structural enabling mismatches across `62` penal `BEKH`s and `28` target `LBKH`s (`164/164` generated theorems axiom-audited; `14` strict penal-scrutiny [`7` unamended], `27` unamended, `41` caveated with uninspected `<Meta>` `change_*` links, `20` explicitly flagged via `is_nonpenal_admin_stk_shift = true`).
- **`DkDefinitions/` (Wave 2 Track 10 — 2 files, 12 theorems + 2/2 tamper controls):** Core Lean 4 certificate byte-synced with `results/v2/definitions_hand_check_25.json` certifying table arithmetic, DK-only realm, distinctness, exact integer Jaccard `≤ 15/100`, and Fast Falsifier threshold `≥ 5` (`22/25` real divergent, `21` high-freq `≥ 5` active DK docs, `12` strict overlapping boundary).

### Added — Portable Python Verification & Analysis Tools (`v2_tools/`)

Zero external dependencies (Python 3 standard library only), portable repository-relative paths, and unified test runner (`v2_tools/run_all_v2_tests.py`):

- **Track 1 (`v2_tools/blast_radius.py`, `extract_staged_entries.py`, `harvest_recent_amendments.py`):** Millisecond reverse-dependency blast-radius engine with `<Ikraft>` savings-clause shielding (keeping citing-side transitional keywords strictly as manual review flags rather than automatic exclusions) and dual-mode staged-entry catalog (`160` `LBKH`s: `118` omitted + `45` pre-incorporated, `3` overlap; explicitly separating commencement dates `ikrafttræden` from effect dates `virkning` such as `A20230128429`'s `2031-01-01`).
- **Track 2 (`v2_tools/lsf_linter.py`, `test_lsf_linter.py`, `fetch_bills.py`):** Pre-promulgation Folketinget `LSF` bill linter tested against 10 live 2026–27 bills (*som fremsat*, snapshot 10 December 2026), identifying verbatim-verified apparent drafting inconsistencies in 6 of 10 bills (`L 102`, `L 106`, `L 89`, `L 103`, `L 83`, `L 110`) with no false positives found under manual XML re-verification (self-adjudicated labels). Includes strict Danish paragraph-header grammar (`§ 12 aa.`, `§§ 1 æ-1 å`, rejecting malformed headers without silent truncation) and full `10/10` live-bill regression assertions.
- **Track 4 & Track 8 (`v2_tools/build_graph.py`, `zombie_audit.py`, `v2_tools/realm_partition/`):** Deterministic (seed-invariant across `PYTHONHASHSEED`) citation graph builder, formal realm decontamination reconciling `2,706` cross-jurisdiction citations (`2,839 − 219 + 86 = 2,706`; `2,638` homonymy collisions + `68` explicit cross-realm references; *Straffeloven* weighted citations `−19.20%`, `3,339 → 2,698`), and `20` cleanup candidates for ministerial review backed by `40` self-expired executive orders still listed as `Status=Valid` (`9` regional cultural trials + `31` *frikommune* orders).
- **Track 5 (`v2_tools/parser_v8.py`, `weekly_monitor.py`, `test_monitor.py`, `archive_to_drive.sh`):** Syntactic Parser `v8.3` (`−40.3%` modern non-range faults, `5,889 → 3,515`; transparently documenting the `20.0%` `tier2_bek_internal` precision ceiling, 95% CI `7.0–45.2%`), hardened incremental `A1–A8` XML & citation monitor (disk SHA-256 verification, metadata/HTML-fallback cache invalidation, strict missing-file errors, accurate `target_removed` probing, and bounded exponential backoff on HTTP 429/5xx), and immutable-staging Google Drive archival script with remote tag collision protection.
- **Wave 2 Track 9 (`v2_tools/hjemmelskontrol/`):** Canonical Track 8 realm-aligned penal `BEKH` enabling-clause auditor (`track9_hjemmel.py`), dedicated parser & range-expansion unit-test suite (`test_track9_hjemmel.py`), and strictly read-only, assertion-free verifier (`verify_track9_hjemmelskontrol.py`, safe under `python3 -O`) performing full Lean-to-JSON/BST sync, `164/164` theorem axiom audit, `3/3` exact `decide` tamper checks, and independent raw-XML 20-case spot-checking (`0/20` parser errors, `0/20` skew errors).
- **Wave 2 Track 10 (`v2_tools/definitionsatlas/`):** National statutory definitions extractor (`track10_definitions.py`) aligned 100% to Track 8 (`9,217 DK / 537 GL / 388 FO`) with active-first cross-version deduplication (`300` superseded-edition defs deduplicated across `685` docs → `0` multi-version active-DK inflation groups; `15,134` defs / `10,088` active DK substantive / `281` divergent terms), plus assertion-free verifier (`verify_track10_definitionsatlas.py`) validating `100/100` rows × all columns of both CSVs, `50/50` verbatim raw-XML quotes, byte-synced `DkDefinitions`, and `2/2` tamper rejections.

### Changed — Explorer, Documentation & CI

- **GitHub Actions CI (`.github/workflows/verify.yml`):** Extended to build and audit all 6 `v2.0.0` Lean 4 workspaces, run all `19` new Lean 4 kernel tamper controls, and execute `v2_tools/run_all_v2_tests.py --ci` alongside the untouched `v1.0.1` `DkLaw` suite.
- **GitHub Pages Live Explorer (`docs/`):** Added six additive `v2.0` explorer views (2026 Tax & Benefit Rules, Folketinget `LSF` Bill Linter, Realm & Self-Expired Orders, Staged-Entry & Blast Radius, Enabling Audit `DkHjemmel`, and Definitions Atlas `DkDefinitions`) with zero inline CSS/JS and zero horizontal overflow at 390 px mobile viewport, while keeping all `v1.0.1` tabs intact.
- **Documentation (`README.md`, `CITATION.cff`, `REPRODUCE.md`):** Documented unified `v2.0.0` capabilities, proof boundaries, Lovtidende § 3 legal disclaimer, and 3-model Gate 2 + Wave 2 audit provenance.

### Explicitly Excluded (Negative Results / Held Back by 3-Model Gate)

- **Track 6 (`DkInterval` — Effective-Interval Temporal Verifier):** Explicitly **excluded** from `v2.0.0` following audit confirmation of inverted future-repeal semantics, missing finite repeal bounds, truncated provision lists, and high false-positive non-ESAP penal rates. Retained only as an honest negative research result outside the release.
- **Wave 2 Track 11 (`track11_klagefrist_kartografi` — Appeal Deadline Cartography):** Rated `HOLD_BACK` by Codex/Astra and Gemini 4 Neon High during the Wave 2 3-model audit (future-effective document contamination/eviction, territorial misclassification vs. Track 8, negated safeguard regressions, and 63.3% joint field accuracy in non-`klage` strata) and **strictly excluded** from `v2.0.0` pending full remediation.

---

## [1.0.1] — 2026-12-10

- Frozen baseline release: Core Lean 4 (`v4.33.1`) structural and cross-reference verification of all `10,142` catalogued in-force Danish instruments (`154,055` paragraphs, `16,514` `.lean` files, `33,991` kernel-checked theorems, `9/9` kernel controls, full clean build receipt in `results/tier2/colab_receipt_tier2.json`).
- Legal disclaimer aligned to Lovtidende (§ 3 of *Lovtidendeloven*) and Retsinformation.dk.
