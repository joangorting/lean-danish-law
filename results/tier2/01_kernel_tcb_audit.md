# 01 — Kernel & TCB audit of `lean-danish-law` (Tier 2, 10,142 documents)

**Auditor:** Fable (clean-room, read-only on everything outside `fable_work/`) · **Date:** 10 December 2026
**Audited state:** local `DkLaw/` tree = byte-identical to `data/dklaw_src_tier2.tar.gz`
(SHA-256 `62cbeb41eea619c76077b5fb3f0819f677e2d3474c4e81e85b776f7a061c4507`, 16,517 files compared, 0 differences) — the tarball the Colab Tier 2 build is verifying.

**Evidence produced by this audit (all re-runnable):**

| Artefact | What it is |
|---|---|
| `fable_work/_scratch/s1/s1_zero_gap.py` → `zero_gap_report.json` | Re-parses every generated `.lean` file and compares 1:1 with `data/parsed_tier2.json` and the result CSVs. **0 issues.** |
| `fable_work/extra_tamper_tests.py` → `_scratch/tamper_ws/extra_tamper_report.json` | 12 kernel rejections with paired controls, 7 confirmed gaps, 4 strengthening checks, 7 gate checks. All expectations hold; protected files untouched. |
| `fable_work/01_strengthening_lemmas.lean` | 6 proposed theorems, machine-checked in scratch on Lean 4.33.1, standard axioms only. |

## 1. Bottom line

1. **No error was found in the verified result.** Every paragraph table, reference list, expected-fault list, index bucket and Meta shard in the generated Lean sources matches the parsed corpus and the published CSVs exactly; an independent re-implementation of `checkOnePara` reproduces all 7,229 faults.
2. **The 17 hand-written theorems in `DkLaw/Basic.lean` are correct as stated**, but three statements the write-up relies on are *not yet theorems* (§5).
3. **The verification gate has one real hole**: `set_option debug.skipKernelTC true` makes Lean accept a false `decide +kernel` theorem, and neither the forbidden-token scan nor `#print axioms` notices (§4, C1). The frozen sources do **not** use it (verified), so the Tier 2 result is unaffected — but the gate as written would not have caught it.
4. **The Colab receipt over-states two things by construction** (hard-coded tamper result, build time after a retry) and the retry loop has a bug (§4, C2–C4).

## 2. What the kernel actually proves — and the trusted computing base

For each generated theorem, the Lean 4 kernel evaluates a closed Boolean/list computation (`decide +kernel`) and accepts only if it reduces to the stated value.

| Proven by the kernel | Count (Tier 2) |
|---|---|
| `paras_sorted`: a law's paragraph BST is strictly sorted | 10,142 |
| `int_refs_verified[_i]`: `checkIntParaRefs law refs = expected` | 10,904 (3,256 of them over an empty list) |
| `ext_verified_T_i`: `checkExtParaRefsTo T.law refs = expected` | 12,616 |
| `bucket_sorted`, `bucket_partition` (32 index shards) | 64 |
| `meta_refs_bucket_ok`, `meta_refs_verified` (124 Meta shards) | 248 |
| **Generated theorems** | **33,974** (+17 in `Basic.lean` = 33,991, the number the Colab source audit prints) |

All 33,974 proofs are literally `by decide +kernel`. Axiom footprint per the Tier 1 receipt and the local scratch build: `propext`, `Classical.choice`, `Quot.sound` — i.e. "no axioms beyond Lean's three standard ones", not "axiom-free". The papers should use the former wording.

**Trusted (not proven by Lean):**

| Layer | Component | Why it is trusted | Mitigation that exists |
|---|---|---|---|
| T1 | Lean 4.33.1 kernel + toolchain binary (fetched by `elan`, unpinned installer script, no binary hash check) | soundness of the logic | same commit `819816b2…` on Colab and locally |
| T2 | Statement integrity: that the generated theorem *text* says what we mean | the kernel proves whatever is stated | `s1_zero_gap.py` whitelists every line shape and theorem shape: 0 unmatched lines, 0 unexpected declarations, only `set_option maxHeartbeats` (169×) |
| T3 | `tools/generate.py` data transfer JSON → Lean literals | a wrong literal is still "proven" | zero-gap audit: 154,055 paragraphs, 231,619 internal refs, 68,452 external refs, 12,537 Meta refs all equal |
| T4 | `tools/parse_xml.py` (structure + citation extraction, "Layer 2") | **largest trust item**; decides what a reference *is* | precision samples, Stage 2/5 raw-XML verification; not a kernel matter |
| T5 | Harvest + manifest SHA-256 (`data/manifest_tier2.json`) | fidelity to Retsinformation at harvest time | hashes; Retsinformation remains the only authoritative source |
| T6 | Receipt plumbing (`tools/colab_verify.py`) | binds a build to a tarball | tarball SHA in receipt; **nothing binds the tarball to `parsed_tier2.json`** except this audit |

`check_one_py` in the generator is **not** in the TCB for fault lists: Lean recomputes them. The fault *CSV* is tied to the Lean lists by the zero-gap audit (multisets equal, 0 rows only-in-CSV, 0 only-in-Lean).

## 3. Generator invariants — all verified on the frozen tree

| Invariant | Result |
|---|---|
| Every module on disk reachable from root `DkLaw.lean` (so `lake build` really checks it) | 16,514 / 16,514; 0 orphans, 0 phantom imports |
| BST keys strictly sorted; code-point order = UTF-8 byte order for all key pairs | 0 violations, 0 order mismatches |
| `law.accn` string = module name; namespace = file name | 0 mismatches |
| Paragraph tables Lean = parsed JSON | 0 of 10,142 documents differ |
| Internal / external ref lists Lean = parsed JSON, in order, chunked at 120 | 0 documents differ |
| Theorem index = def index (no crossed names such as `intRefs_3` vs `expectedIntFaults_4`) | 0 |
| Each `C/` chunk is checked against the law named in its refs' `targetAccn` | 0 mismatches (this is *only* a generator property — see G02) |
| Index: 10,142 keys = documents, each in the bucket `accnBucket` assigns, docType equal | 0 missing / extra / misplaced |
| Meta shards: ref multiset = parsed; outside-corpus multiset = CSV (4,216) | equal |
| Paragraph metadata well-formed: status ∈ {active, repealed}; repealed ⇒ `maxStk = 0`; active ⇒ `maxStk ≥ 1` and `repealedStks ⊆ 1..maxStk` | 151,137 active + 2,918 repealed, 0 violations |
| String literals needing escapes beyond `\\ \" \n` | 0 |

## 4. Verified bugs and gaps

Severity: **H** = could let a wrong result through the gate; **M** = receipt or claim says more than was done; **L** = hygiene. "Exposure" = whether the frozen Tier 2 artefacts are affected.

| # | Sev | Finding | Evidence | Exposure today |
|---|---|---|---|---|
| C1 | H | `set_option debug.skipKernelTC true in theorem … := by decide +kernel` is accepted for a **false** statement; `#print axioms` shows only the standard three; the regex gate in `tools/verify.py` / `colab_verify.py` does not list it | `extra_tamper_tests.py` G01, P04 | None: only `maxHeartbeats` options occur in generated files, none in `Basic.lean` |
| C2 | M | `colab_verify.py` retry loop: `for attempt in range(1, 8)` but `if attempt == 3: raise` → 3 attempts, not 7; dead loop bound | `tools/colab_verify.py:268-282` | Behavioural only |
| C3 | M | After a retry with identical SHA the remote script *resumes* the Lake workspace, yet logs "full clean `lake build`" and records only the last attempt's duration as `lake_build_seconds` | `colab_verify.py:82-96, 131-160` | The Tier 2 log so far shows a single attempt; check the final log for "Resuming existing Lake workspace" before quoting a build time |
| C4 | M | Receipt field `tamper_controls` is a hard-coded string ("9/9 PASSED …"), not derived from the run; Tier 1's says "6/6". It is true only because a failing test aborts the script first | `colab_verify.py:240` | Cosmetic but should not be called evidence |
| C5 | M | Negative controls in `tests/test_tamper.py` pass on **any** non-zero exit (typo, missing import, timeout would also "pass"); only the positive baseline guards the environment | `tests/test_tamper.py:73…173` | Re-tested here with error-message match + repaired twin: all 12 genuine |
| C6 | M | 137 external references are silently dropped by the generator because the target document has no paragraph table (136 `stub_no_text`, 1 `xml`); `counts.json` reports 68,452 "checked" without mentioning the 137 | `generate.py:231-233`; zero-gap report | Must be disclosed: 68,589 extracted, 68,452 checked |
| C7 | M | 4,458 theorems are vacuous: 1,202 `paras_sorted` over an empty tree (722 `html_unparsed`, 240 `stub_no_text`, 240 `xml` without §) and 3,256 `checkIntParaRefs law [] = []` | zero-gap report | Theorem count 33,974 is correct but 13 % carry no content |
| C8 | M | `checkExtParaRefsTo` ignores `r.targetAccn`; refs naming law X verify against law Y | G02 | None (generator invariant holds, 0 mismatches) |
| C9 | L | Axiom audit is a blacklist on a sample (5 `D`, 5 `C`, 1 `Meta`); `private axiom` / `@[attr] axiom` evade `^\s*axiom\b` | P02, P03 | None: 0 unexpected declaration lines |
| C10 | L | `strip_lean_comments` runs before string masking: a title containing `/-` or `--` would blank out code from the audit | P05, P06 | None: 0 string literals contain `/-` or `--` (5 contain only the closer `-/`, e.g. "EU-/EØS") |
| C11 | L | `checkOnePara`: `maxStk = 0` on an active paragraph accepts any `stk.`; any status other than exactly `"repealed"` is active; `targetPara = ""` is skipped | G03–G05 | None: 0 such paragraphs / refs |
| C12 | L | Docstring says chunks of 150, constant is 120; `verify.py` docstring says 5 negative controls, there are 8; receipt comment says "signed", nothing is signed; `title[:200]` truncates 409 titles (display only) | source | — |
| C13 | L | Range references (`isRange`: 18,264 internal, 3,136 external) verify only the endpoints the parser emits | zero-gap report | Disclosure item |

## 5. Recommended Lean strengthening (already machine-checked in scratch)

`fable_work/01_strengthening_lemmas.lean` compiles against an unmodified copy of `Basic.lean`.

| Lemma | Closes |
|---|---|
| `checkIntParaRefs_eq_filterMap`, `mem_checkIntParaRefs_iff` | `Basic.lean` only proves list-level soundness when the fault list is `[]`. In the 1,343 internal and 1,032 external chunks that contain a fault, the validity of the **50,543 + 10,657 accepted references** follows from the definition but is not a stated theorem. These lemmas state it (the external analogue is a mechanical copy). |
| `extRefsTargetOk` + `_sound` | C8. Emit one extra theorem per `C/` chunk: `extRefsTargetOk DkLaw.D.T.law extRefs_T_i = true`. |
| `ParaInfo.wf`, `BST.allVals`, `checkOnePara_none_stk_le` | C11. Emit `law.paras.allVals ParaInfo.wf = true` per law (holds for all 154,055 paragraphs today); an accepted `stk. N` is then within `1..maxStk` with no escape clause. |
| `sharded_absent`, `checkMetaRefs_outside_global` | The "outside corpus" claim for 4,216 Meta refs needs absence from **all 32** buckets. `Basic.lean` has the per-pair lemma `bucket_disjoint_not_mem` but no generated module ever composes it. One root-level instantiation over `B_0 … B_31` makes the claim a theorem. |

Not yet written, recommended: a per-law theorem `B_k.bucket.find law.accn = some law.docType` (nothing in Lean currently ties the index to the `D/` modules; equality holds per the zero-gap audit).

## 6. Recommended gate changes (no change to results)

1. Replace the forbidden-token blacklist by the **line-shape whitelist** already implemented in `s1_zero_gap.py`; fail on any unmatched line or any `set_option` other than `maxHeartbeats` (C1, C9, C10, G06).
2. Run `#print axioms` over **all** generated theorems against a whitelist of exactly `propext`, `Classical.choice`, `Quot.sound`, and replay the built `.olean` files with an independent checker if available (a `leanchecker` binary ships with the toolchain; not evaluated here).
3. Fix the retry loop; record every attempt and the cumulative wall time; derive `tamper_controls` from the run; add `sha256(parsed_tier2.json)` and the manifest hash to the receipt (C2–C4, T6).
4. In negative controls, assert on the kernel's "proved that the proposition … is false" message and pair each with a passing twin (C5).
5. Report "68,589 extracted / 68,452 checked / 137 unverifiable (target has no text)" and "33,974 theorems, 4,458 vacuous" wherever the totals appear (C6, C7).

## 7. Not audited here

Correctness of the citation parser (Stage 2/5), fidelity of the harvest to live Retsinformation, and the Colab Tier 2 receipt itself (still building when this was written).
