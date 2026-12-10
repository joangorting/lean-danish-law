# Reproducing `lean-danish-law`

All **16,514 Lean 4 modules** (`33,991` theorems) for the 10 December 2026 Danish statutory corpus snapshot are committed directly in `DkLaw/`. No Mathlib download is required — the entire project uses core Lean 4 (`leanprover/lean4:v4.33.1`) only.

## 1. Prerequisites

- [elan](https://github.com/leanprover/elan) (automatically installs `leanprover/lean4:v4.33.1` from `lean-toolchain`)
- Python 3.11+ (for unit tests, tamper controls, and optional fresh harvest from Retsinformation.dk)

## 2. Fast Verification (~1–2 minutes)

Verify the core BST soundness & negative completeness metatheorems, build individual Danish statutes, audit all 16,514 Lean files for forbidden constructs, and run all 9 Lean 4 kernel tamper controls:

```bash
git clone https://github.com/joangorting/lean-danish-law.git
cd lean-danish-law

# Build core metatheorems + Danish Constitution (Grundloven, A19530016930) + FAIF-loven (A20260046829)
lake build DkLaw.Basic DkLaw.D.A19530016930 DkLaw.D.A20260046829

# Run parser unit tests + 9/9 Lean 4 kernel tamper controls (1 positive + 8 negative)
python3 tests/test_tamper.py
```

## 3. Full National Corpus Kernel Build (~45 minutes on 8 cores)

```bash
lake build
```

This kernel-checks all **16,514 `.lean` files** (`10,142 D/`, `6,131 C/`, `32 Index/`, `124 Meta/`, `82 Batch/`, `Index`, `Basic`, `DkLaw`) and all **33,991 theorems** using `by decide +kernel`.

Reference clean-build receipt (`results/tier2/colab_receipt_tier2.json`):
- **Toolchain:** `leanprover/lean4:v4.33.1` (`commit 819816b2e0a3bf405af45ae5c7af2491d8f5bee6`)
- **Build time:** `2,797.84 s` (46m 38s on 8 vCPU Linux)
- **Tarball SHA-256 (`dklaw_src_tier2.tar.gz` in Release `v1.0.0`):** `62cbeb41eea619c76077b5fb3f0819f677e2d3474c4e81e85b776f7a061c4507`
- **Axioms:** `[propext, Classical.choice, Quot.sound]` (`0` banned axioms, `0` `sorry`, `0` `native_decide`)

## 4. Axiom Audit

```bash
lake env lean --stdin <<'EOF'
import DkLaw.Basic
import DkLaw.D.A19530016930
#print axioms DkLaw.BST.find_some_mem
#print axioms DkLaw.BST.find_none_not_mem
#print axioms DkLaw.checkOnePara_none_sound
#print axioms DkLaw.checkOnePara_missing_complete
#print axioms DkLaw.D.A19530016930.paras_sorted
EOF
```

Expected: every theorem depends only on standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## 5. Fresh Harvest from Retsinformation.dk (Optional)

> Please respect Retsinformation.dk's rate limits: `tools/harvest.py` enforces polite sequential requests with a clear `User-Agent` and exponential backoff.

```bash
python3 tools/harvest.py --tier 2
python3 tools/parse_xml.py --manifest data/manifest_tier2.json --out data/parsed_tier2.json
python3 tools/generate.py --parsed data/parsed_tier2.json
python3 tools/analyze_corpus.py --parsed data/parsed_tier2.json --dangling results/tier2/dangling_refs.csv --out-dir results/tier2
```
