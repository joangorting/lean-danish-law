# Reproducing `lean-danish-law` (`v1.0.1` + `v2.0.0`)

All **16,514 frozen `v1.0.1` Lean 4 modules** (`33,991` theorems: `33,974` generated `by decide +kernel` theorems + `17` hand-written metatheorems in `DkLaw/Basic.lean`; `4,458` generated theorems are over empty paragraph trees or empty reference lists) for the 10 December 2026 Retsinformation.dk catalogue snapshot are committed directly in `DkLaw/`. All **77 `v2.0.0` positive Lean 4 modules** (`723` theorems + `19` negative-control tamper modules) are committed directly in `DkTimeline/`, `DkRules/`, `StkRewrite/`, `RealmPartition/`, `DkHjemmel/`, and `DkDefinitions/`. No Mathlib download is required — every package uses core Lean 4 (`leanprover/lean4:v4.33.1`) only.

## 1. Prerequisites

- [elan](https://github.com/leanprover/elan) (installs `leanprover/lean4:v4.33.1` automatically from `lean-toolchain`)
- Python 3.11+ (zero external Python dependencies; standard library only)

## 2. Fast Local Verification — `v1.0.1` Core + `v2.0.0` Full Suite (~2–3 minutes)

```bash
git clone https://github.com/joangorting/lean-danish-law.git
cd lean-danish-law

# 2a. Frozen v1.0.1 fast check: core metatheorems + sample statutes + 9/9 Lean 4 kernel controls
lake build DkLaw.Basic DkLaw.D.A19530016930 DkLaw.D.A20260046829 DkLaw.Index.B_0
python3 tests/test_tamper.py

# 2b. Full v2.0.0 verification: all 6 Lean 4 packages (723 theorems, comment-aware source audit,
#     axiom checks, 19/19 exact `decide` tamper rejections) + Track 1–5/7–10 Python suites
#     (including 3,457/3,457 exact integer DkRules cross-checks, 164/164 DkHjemmel axiom checks,
#     and 100/100 DkDefinitions full row/col CSV checks)
python3 v2_tools/run_all_v2_tests.py --ci
```

If you also have the full harvested 10,142-instrument corpus (`data/parsed_tier2.json` and `data/xml_cache/`) and the 10 cached 2026–27 Folketinget bills locally, omit `--ci` to additionally run the full `10/10` live Folketinget bill regressions:

```bash
python3 v2_tools/run_all_v2_tests.py
```

Note: The GitHub Actions workflow (`.github/workflows/verify.yml`) runs both the fast `v1.0.1` sample build + full `16,514`-file source audit + `9/9` tamper controls AND `python3 v2_tools/run_all_v2_tests.py --ci`. It does **not** run the ~47-minute full `v1.0.1` `DkLaw` corpus build on every push.

## 3. Individual `v2.0.0` Lean 4 Workspace Builds & Axiom Audits

```bash
# Track 1: Staged-entry timeline & blast-radius formalization (34 theorems)
(cd DkTimeline && lake build)

# Track 3: Exact-integer 2026 tax & benefit rules (96 theorems + dkrules_eval binary + 3,457 cross-checks)
(cd DkRules && lake build && lake env lean DkRules/AxiomsCheck.lean)
python3 v2_tools/verify_rules.py

# Track 7: Formal stk.-renumbering rewrite algebra (331 theorems + 9/9 tamper controls)
(cd StkRewrite && lake build)

# Track 8: Exact 10,142-instrument DK/GL/FO realm partition (74 theorems + 5/5 tamper controls)
(cd RealmPartition && lake build)

# Wave 2 Track 9: Structural enabling-clause audit (176 theorems + 3/3 tamper controls)
(cd DkHjemmel && lake build)
python3 -O v2_tools/hjemmelskontrol/verify_track9_hjemmelskontrol.py --ci

# Wave 2 Track 10: National definitions atlas certificate (12 theorems + 2/2 tamper controls)
(cd DkDefinitions && lake build)
python3 -O v2_tools/definitionsatlas/verify_track10_definitionsatlas.py --ci
```

## 4. Full `v1.0.1` Corpus Kernel Build (~47 minutes on 8 cores)

To independently kernel-check **every** generated `v1.0.1` theorem across all `16,514` `.lean` files:

```bash
lake build
```

Reference clean-build receipt (`results/tier2/colab_receipt_tier2.json`):
- **Toolchain:** `leanprover/lean4:v4.33.1` (`commit 819816b2e0a3bf405af45ae5c7af2491d8f5bee6`)
- **Build time:** `2,797.84 s` (46m 38s on 8 vCPU Linux)
- **Frozen archive SHA-256 (`dklaw_src_tier2.tar.gz` in GitHub Release `v1.0.1`):** `62cbeb41eea619c76077b5fb3f0819f677e2d3474c4e81e85b776f7a061c4507` (all `16,514` `.lean` files in `DkLaw/` + `DkLaw.lean` remain byte-identical to the verified `v1.0.1` tarball)
- **Axioms:** `[propext, Classical.choice, Quot.sound]` (`0` banned axioms, `0` `sorry`, `0` `native_decide`)

## 5. Axiom Audit (`DkLaw` Sample)

```bash
lake env lean --stdin <<'EOF'
import DkLaw.Basic
import DkLaw.D.A19530016930
import DkLaw.Index.B_0
#print axioms DkLaw.BST.find_some_mem
#print axioms DkLaw.BST.find_none_not_mem
#print axioms DkLaw.checkOnePara_none_sound
#print axioms DkLaw.checkOnePara_missing_complete
#print axioms DkLaw.D.A19530016930.paras_sorted
#print axioms DkLaw.Index.B_0.bucket_sorted
#print axioms DkLaw.Index.B_0.bucket_partition
EOF
```

Expected: every checked theorem depends only on Lean's standard axioms (`propext`, `Classical.choice`, `Quot.sound`) or no axioms.

## 6. Fresh Harvest from Retsinformation.dk (Optional — Current Live State)

A fresh harvest queries live Retsinformation.dk and therefore reflects legislation as published on the day you run it (not the historical 10 December 2026 snapshot). Please respect Retsinformation.dk's rate limits (`tools/harvest.py` and `v2_tools/weekly_monitor.py` enforce polite sequential requests and bounded exponential backoff):

```bash
# Harvest catalogue, XML files, and pre-2008 HTML fallbacks into data/
python3 tools/harvest.py catalog
python3 tools/harvest.py fetch
python3 tools/harvest.py backfill-html

# Parse data/manifest.json into data/parsed_corpus.json, then regenerate Lean 4 sources
python3 tools/parse_xml.py
python3 tools/generate.py
```
