# Reproducing `lean-danish-law`

All **16,514 Lean 4 modules** (`33,991` theorems: `33,974` generated `by decide +kernel` theorems + `17` hand-written metatheorems in `DkLaw/Basic.lean`; `4,458` generated theorems are over empty paragraph trees or empty reference lists) for the 10 December 2026 Retsinformation.dk catalogue snapshot are committed directly in `DkLaw/`. No Mathlib download is required — the project uses core Lean 4 (`leanprover/lean4:v4.33.1`) only.

## 1. Prerequisites

- [elan](https://github.com/leanprover/elan) (installs `leanprover/lean4:v4.33.1` automatically from `lean-toolchain`)
- Python 3.11+ (for unit tests, tamper controls, and optional fresh harvesting)

## 2. Fast Local Verification (~1–2 minutes)

Checkout the pinned release tag (`v1.0.1`), build core metatheorems + sample statutes, and run the unit tests and Lean 4 kernel tamper controls:

```bash
git clone https://github.com/joangorting/lean-danish-law.git
cd lean-danish-law
git checkout v1.0.1

# Build core metatheorems + Danish Constitution (A19530016930) + FAIF-loven (A20260046829) + Index bucket 0
lake build DkLaw.Basic DkLaw.D.A19530016930 DkLaw.D.A20260046829 DkLaw.Index.B_0

# Run parser unit tests + 9/9 Lean 4 kernel controls (1 positive baseline + 8 negative tamper rejections)
python3 tests/test_tamper.py
```

Note: The GitHub Actions workflow (`.github/workflows/verify.yml`) runs this fast sample build, a full source audit across all `16,514` `.lean` files (`0` forbidden constructs), an axiom check on the built sample modules, and `tests/test_tamper.py`. It does **not** run the ~47-minute full corpus build on every push.

## 3. Full Corpus Kernel Build (~47 minutes on 8 cores)

To independently kernel-check **every** generated theorem across all `16,514` `.lean` files:

```bash
lake build
```

Reference clean-build receipt (`results/tier2/colab_receipt_tier2.json`):
- **Toolchain:** `leanprover/lean4:v4.33.1` (`commit 819816b2e0a3bf405af45ae5c7af2491d8f5bee6`)
- **Build time:** `2,797.84 s` (46m 38s on 8 vCPU Linux)
- **Frozen archive SHA-256 (`dklaw_src_tier2.tar.gz` in GitHub Release):** `62cbeb41eea619c76077b5fb3f0819f677e2d3474c4e81e85b776f7a061c4507` (note: `tests/test_tamper.py` on `main` updated its default `ELAN_HOME` fallback to `~/.elan` after the initial tarball freeze; all `16,514` `.lean` files are byte-identical to the verified tarball)
- **Axioms:** `[propext, Classical.choice, Quot.sound]` (`0` banned axioms, `0` `sorry`, `0` `native_decide`)

## 4. Axiom Audit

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

Expected: every checked theorem depends only on Lean's standard axioms (`propext`, `Classical.choice`, `Quot.sound`).

## 5. Fresh Harvest from Retsinformation.dk (Optional — Current Live State)

A fresh harvest queries live Retsinformation.dk and therefore reflects legislation as published on the day you run it (not the historical 10 December 2026 snapshot). Please respect Retsinformation.dk's rate limits (`tools/harvest.py` enforces polite sequential requests and backoff):

```bash
# Harvest catalogue, XML files, and pre-2008 HTML fallbacks into data/
python3 tools/harvest.py catalog
python3 tools/harvest.py fetch
python3 tools/harvest.py backfill-html

# Parse data/manifest.json into data/parsed_corpus.json, then regenerate Lean 4 sources
python3 tools/parse_xml.py
python3 tools/generate.py
```
