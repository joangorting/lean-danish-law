#!/usr/bin/env python3
"""
Generate core Lean 4 verification modules (`DkLaw/D/`, `DkLaw/C/`, `DkLaw/Index.lean`,
`DkLaw/Meta/`, `DkLaw.lean`) and machine-readable fault reports (`results/`) from
`data/parsed_corpus.json`.

Strict guarantees:
  - Core Lean 4 only (zero Mathlib, zero `native_decide`, zero `sorry`, zero extra axioms).
  - Every law's paragraph BST is proven strictly sorted (`isSorted = true`) by `decide +kernel`.
  - Every internal and external paragraph/stk reference list is proven equal to its exact
    fault list by `decide +kernel` (chunked at 150 refs per theorem for fast kernel reduction).
  - Every Layer 1 `<Meta>` `<Ref_Accn>` entry is checked against the kernel-verified sorted
    `validIndex` BST by `decide +kernel`.
"""
from __future__ import annotations

import argparse
import csv
import json
import shutil
from collections import Counter, defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DATA_DIR = ROOT / "data"
DKLAW_DIR = ROOT / "DkLaw"
RESULTS_DIR = ROOT / "results"
PARSED_PATH = DATA_DIR / "parsed_corpus.json"

CHUNK_SIZE = 120


def lean_str(s: str) -> str:
    """Escape a Python string into a valid Lean 4 string literal."""
    s = s.replace("\\", "\\\\").replace('"', '\\"').replace("\n", "\\n").replace("\r", "").replace("\t", " ")
    return f'"{s}"'


def lean_nat_list(nums: list[int]) -> str:
    return "[" + ", ".join(str(n) for n in nums) + "]"


def lean_para_info(info: dict) -> str:
    rep = info.get("repealedStks", [])
    if rep:
        return f'⟨{lean_str(info["status"])}, {info["maxStk"]}, {lean_nat_list(rep)}⟩'
    return f'⟨{lean_str(info["status"])}, {info["maxStk"]}, []⟩'


def emit_bst(items: list[tuple[str, str]]) -> str:
    """Emit a balanced BST from strictly sorted (key, value_expr) pairs."""
    if not items:
        return ".leaf"
    mid = len(items) // 2
    k, v = items[mid]
    left = emit_bst(items[:mid])
    right = emit_bst(items[mid + 1 :])
    return f"(.node {left} {lean_str(k)} {v} {right})"


def check_one_py(paras: dict[str, dict], site: str, prefix: str, target_para: str, target_stk: int) -> dict | None:
    """Mirror of DkLaw.checkOnePara (verified independently by Lean 4's kernel)."""
    info = paras.get(target_para)
    if info is None:
        return {"site": site, "target": f"{prefix}§ {target_para}", "reason": "missing_para"}
    if info["status"] == "repealed":
        return {"site": site, "target": f"{prefix}§ {target_para}", "reason": "repealed_para"}
    if target_stk > 0 and target_stk in info.get("repealedStks", []):
        return {
            "site": site,
            "target": f"{prefix}§ {target_para}, stk. {target_stk}",
            "reason": "repealed_stk",
        }
    if target_stk > 0 and info["maxStk"] > 0 and target_stk > info["maxStk"]:
        return {
            "site": site,
            "target": f"{prefix}§ {target_para}, stk. {target_stk}",
            "reason": "stk_out_of_range",
        }
    return None


def lean_fault(f: dict) -> str:
    return f'⟨{lean_str(f["site"])}, {lean_str(f["target"])}, {lean_str(f["reason"])}⟩'


def safe_mod_id(accn: str) -> str:
    # Accession numbers like A20240167430 are already valid Lean identifiers
    return "".join(ch if ch.isalnum() or ch == "_" else "_" for ch in accn)


def accn_bucket(s: str) -> int:
    """Mirror of DkLaw.accnBucket in DkLaw/Basic.lean (verified by Lean 4 kernel)."""
    acc = 0
    for b in s.encode("utf-8"):
        acc = (acc * 5 + b) % 32
    return acc % 32


def generate_all(parsed_path: Path = PARSED_PATH, limit: int | None = None, clean: bool = True) -> dict:
    data = json.loads(parsed_path.read_text(encoding="utf-8"))
    docs = data["documents"]
    if limit:
        docs = docs[:limit]

    docs_by_accn = {d["accn"]: d for d in docs}

    d_dir = DKLAW_DIR / "D"
    c_dir = DKLAW_DIR / "C"
    i_dir = DKLAW_DIR / "Index"
    m_dir = DKLAW_DIR / "Meta"
    b_dir = DKLAW_DIR / "Batch"

    if clean:
        for sub in (d_dir, c_dir, i_dir, m_dir, b_dir):
            if sub.exists():
                shutil.rmtree(sub)
    for sub in (d_dir, c_dir, i_dir, m_dir, b_dir, RESULTS_DIR):
        sub.mkdir(parents=True, exist_ok=True)

    d_modules: list[str] = []
    c_modules: list[str] = []
    i_modules: list[str] = []
    m_modules: list[str] = []

    all_fault_rows: list[dict] = []
    int_fault_counter = Counter()
    ext_fault_counter = Counter()
    total_int_checked = 0
    total_ext_checked = 0
    total_theorems = 0

    print(f"[generate] Emitting Lean 4 modules for {len(docs)} documents...")

    # ------------------------------------------------------------------
    # 1. Per-law D/ modules (Law structure + BST sortedness + internal refs)
    # ------------------------------------------------------------------
    for doc in docs:
        accn = doc["accn"]
        mod_id = safe_mod_id(accn)
        paras = doc["paras"]
        # Strictly sort by Unicode codepoint order (matches Lean 4 String.lt!)
        sorted_paras = sorted(paras.items(), key=lambda kv: kv[0])
        bst_expr = emit_bst([(k, lean_para_info(v)) for k, v in sorted_paras])

        int_refs = doc["intRefs"]
        total_int_checked += len(int_refs)

        lines = [
            "import DkLaw.Basic",
            "",
            f"namespace DkLaw.D.{mod_id}",
            "open DkLaw",
            "",
        ]
        # Bump heartbeats only for mega-statutes (>400 paragraphs) so isSorted never times out
        if len(sorted_paras) > 400:
            lines.append("set_option maxHeartbeats 2000000")
            lines.append("")

        lines.extend([
            "def law : Law :=",
            f"  ⟨{lean_str(accn)}, {lean_str(doc['eli'])}, {lean_str(doc['docType'])},",
            f"   {lean_str(doc['title'][:200])}, {lean_str(doc['popularTitle'][:120])},",
            f"   {bst_expr}⟩",
            "",
            "theorem paras_sorted : law.paras.isSorted = true := by decide +kernel",
            "",
        ])
        total_theorems += 1

        # Emit internal reference checks in chunks
        if not int_refs:
            lines.append("def intRefs : List IntParaRef := []")
            lines.append("theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel")
            total_theorems += 1
        else:
            for ci in range(0, len(int_refs), CHUNK_SIZE):
                chunk = int_refs[ci : ci + CHUNK_SIZE]
                idx = ci // CHUNK_SIZE
                ref_exprs = [
                    f'⟨{lean_str(r["site"])}, {lean_str(r["targetPara"])}, {r["targetStk"]}⟩'
                    for r in chunk
                ]
                faults = []
                for r in chunk:
                    f = check_one_py(paras, r["site"], "", r["targetPara"], r["targetStk"])
                    if f is not None:
                        faults.append(f)
                        int_fault_counter[f["reason"]] += 1
                        all_fault_rows.append({
                            "layer": "Layer2_Internal",
                            "reason": f["reason"],
                            "source_accn": accn,
                            "source_eli": doc["eli"],
                            "source_docType": doc["docType"],
                            "source_title": doc["popularTitle"] or doc["shortName"],
                            "source_parseMode": doc["parseMode"],
                            "site": r["site"],
                            "target_accn": accn,
                            "target_eli": doc["eli"],
                            "target_title": doc["popularTitle"] or doc["shortName"],
                            "target_para": r["targetPara"],
                            "target_stk": r["targetStk"],
                            "is_range": r.get("isRange", False),
                            "snippet": r.get("snippet", ""),
                        })
                fault_exprs = [lean_fault(f) for f in faults]
                lines.append(f"def intRefs_{idx} : List IntParaRef := [{', '.join(ref_exprs)}]")
                lines.append(f"def expectedIntFaults_{idx} : List ParaFault := [{', '.join(fault_exprs)}]")
                lines.append(
                    f"theorem int_refs_verified_{idx} : checkIntParaRefs law intRefs_{idx} = expectedIntFaults_{idx} := by decide +kernel"
                )
                lines.append("")
                total_theorems += 1

        lines.append(f"end DkLaw.D.{mod_id}")
        lines.append("")
        (d_dir / f"{mod_id}.lean").write_text("\n".join(lines), encoding="utf-8")
        d_modules.append(f"DkLaw.D.{mod_id}")

    # ------------------------------------------------------------------
    # 2. Per-law C/ modules (External cross-law references)
    # ------------------------------------------------------------------
    for doc in docs:
        accn = doc["accn"]
        mod_id = safe_mod_id(accn)
        by_target: dict[str, list[dict]] = defaultdict(list)
        for r in doc["extRefs"]:
            t_accn = r["targetAccn"]
            t_doc = docs_by_accn.get(t_accn)
            if t_doc is None or not t_doc["paras"]:
                continue
            by_target[t_accn].append(r)

        if not by_target:
            continue

        sorted_targets = sorted(by_target.keys())
        lines = ["import DkLaw.Basic"]
        for t_accn in sorted_targets:
            lines.append(f"import DkLaw.D.{safe_mod_id(t_accn)}")
        lines.extend([
            "",
            f"namespace DkLaw.C.{mod_id}",
            "open DkLaw",
            "",
        ])

        for t_accn in sorted_targets:
            t_mod = safe_mod_id(t_accn)
            t_doc = docs_by_accn[t_accn]
            refs = by_target[t_accn]
            total_ext_checked += len(refs)

            for ci in range(0, len(refs), CHUNK_SIZE):
                chunk = refs[ci : ci + CHUNK_SIZE]
                idx = ci // CHUNK_SIZE
                ref_exprs = [
                    f'⟨{lean_str(r["site"])}, {lean_str(t_accn)}, {lean_str(r["targetPara"])}, {r["targetStk"]}⟩'
                    for r in chunk
                ]
                faults = []
                for r in chunk:
                    f = check_one_py(t_doc["paras"], r["site"], f"{t_accn} ", r["targetPara"], r["targetStk"])
                    if f is not None:
                        faults.append(f)
                        ext_fault_counter[f["reason"]] += 1
                        all_fault_rows.append({
                            "layer": "Layer2_External",
                            "reason": f["reason"],
                            "source_accn": accn,
                            "source_eli": doc["eli"],
                            "source_docType": doc["docType"],
                            "source_title": doc["popularTitle"] or doc["shortName"],
                            "source_parseMode": doc["parseMode"],
                            "site": r["site"],
                            "target_accn": t_accn,
                            "target_eli": t_doc["eli"],
                            "target_title": t_doc["popularTitle"] or t_doc["shortName"],
                            "target_para": r["targetPara"],
                            "target_stk": r["targetStk"],
                            "is_range": r.get("isRange", False),
                            "snippet": r.get("snippet", ""),
                        })
                fault_exprs = [lean_fault(f) for f in faults]
                suffix = f"{t_mod}_{idx}"
                lines.append(f"def extRefs_{suffix} : List ExtParaRef := [{', '.join(ref_exprs)}]")
                lines.append(f"def expectedExtFaults_{suffix} : List ParaFault := [{', '.join(fault_exprs)}]")
                lines.append(
                    f"theorem ext_verified_{suffix} : checkExtParaRefsTo DkLaw.D.{t_mod}.law extRefs_{suffix} = expectedExtFaults_{suffix} := by decide +kernel"
                )
                lines.append("")
                total_theorems += 1

        lines.append(f"end DkLaw.C.{mod_id}")
        lines.append("")
        (c_dir / f"{mod_id}.lean").write_text("\n".join(lines), encoding="utf-8")
        c_modules.append(f"DkLaw.C.{mod_id}")

    # ------------------------------------------------------------------
    # 3. Layer 1: Sharded 32-bucket DkLaw/Index/B_0..31.lean + DkLaw/Meta/Shard_*.lean
    # ------------------------------------------------------------------
    buckets: dict[int, list[tuple[str, str]]] = {b: [] for b in range(32)}
    valid_set = {d["accn"] for d in docs}
    for d in docs:
        buckets[accn_bucket(d["accn"])].append((d["accn"], lean_str(d["docType"])))

    for b in range(32):
        b_items = sorted(buckets[b], key=lambda kv: kv[0])
        b_bst = emit_bst(b_items)
        b_lines = [
            "import DkLaw.Basic",
            "",
            f"namespace DkLaw.Index.B_{b}",
            "open DkLaw",
            "",
            "set_option maxHeartbeats 2000000",
            "",
            f"def bucket : BST String := {b_bst}",
            "",
            "theorem bucket_sorted : bucket.isSorted = true := by decide +kernel",
            f"theorem bucket_partition : bucket.allInBucket {b} = true := by decide +kernel",
            "",
            f"end DkLaw.Index.B_{b}",
            "",
        ]
        (i_dir / f"B_{b}.lean").write_text("\n".join(b_lines), encoding="utf-8")
        i_modules.append(f"DkLaw.Index.B_{b}")
        total_theorems += 2

    idx_lines = ["import DkLaw.Basic"] + [f"import {m}" for m in i_modules] + [""]
    (DKLAW_DIR / "Index.lean").write_text("\n".join(idx_lines), encoding="utf-8")

    # Gather all Layer 1 <Meta> <Ref_Accn> entries partitioned by target bucket
    meta_by_bucket: dict[int, list[tuple[str, str, str, str]]] = {b: [] for b in range(32)}
    total_meta_count = 0
    for doc in docs:
        for mr in doc["metaRefs"]:
            t_accn = mr["targetAccn"]
            meta_by_bucket[accn_bucket(t_accn)].append((doc["accn"], mr["refId"], t_accn, mr.get("refText", "")))
            total_meta_count += 1

    meta_in_corpus = 0
    meta_outside_corpus = 0
    meta_outside_rows: list[dict] = []

    for b in range(32):
        b_refs = meta_by_bucket[b]
        for ci in range(0, len(b_refs), CHUNK_SIZE):
            chunk = b_refs[ci : ci + CHUNK_SIZE]
            shard_idx = ci // CHUNK_SIZE
            shard_name = f"Shard_{b}_{shard_idx}"
            ref_exprs = []
            missing_exprs = []
            for src_accn, rid, t_accn, rtext in chunk:
                label = f"{src_accn}:{rid}"
                ref_exprs.append(f'⟨{lean_str(label)}, {lean_str(t_accn)}⟩')
                if t_accn in valid_set:
                    meta_in_corpus += 1
                else:
                    meta_outside_corpus += 1
                    missing_exprs.append(f'({lean_str(label)}, {lean_str(t_accn)})')
                    meta_outside_rows.append({
                        "source_accn": src_accn,
                        "refId": rid,
                        "target_accn": t_accn,
                        "refText": rtext,
                    })

            s_lines = [
                "import DkLaw.Basic",
                f"import DkLaw.Index.B_{b}",
                "",
                f"namespace DkLaw.Meta.{shard_name}",
                "open DkLaw",
                "",
                "set_option maxHeartbeats 1000000",
                "",
                f"def metaRefs : List MetaRef := [{', '.join(ref_exprs)}]",
                f"def expectedOutside : List (String × String) := [{', '.join(missing_exprs)}]",
                f"theorem meta_refs_bucket_ok : metaRefs.all (fun r => accnBucket r.targetAccn == {b}) = true := by decide +kernel",
                f"theorem meta_refs_verified : checkMetaRefs DkLaw.Index.B_{b}.bucket metaRefs = expectedOutside := by decide +kernel",
                "",
                f"end DkLaw.Meta.{shard_name}",
                "",
            ]
            (m_dir / f"{shard_name}.lean").write_text("\n".join(s_lines), encoding="utf-8")
            m_modules.append(f"DkLaw.Meta.{shard_name}")
            total_theorems += 2

    # ------------------------------------------------------------------
    # 4. Umbrella Batches (DkLaw/Batch/B_*.lean) + Root DkLaw.lean
    # ------------------------------------------------------------------
    all_submods = m_modules + d_modules + c_modules
    batch_size = 200
    batch_mods: list[str] = []
    for bi in range(0, len(all_submods), batch_size):
        chunk = all_submods[bi : bi + batch_size]
        b_id = bi // batch_size
        b_lines = [f"import {m}" for m in chunk] + [""]
        (b_dir / f"B_{b_id}.lean").write_text("\n".join(b_lines), encoding="utf-8")
        batch_mods.append(f"DkLaw.Batch.B_{b_id}")

    root_lines = ["import DkLaw.Basic", "import DkLaw.Index"]
    root_lines.extend(f"import {bm}" for bm in batch_mods)
    root_lines.append("")
    (DKLAW_DIR / "DkLaw.lean").unlink(missing_ok=True)
    (ROOT / "DkLaw.lean").write_text("\n".join(root_lines), encoding="utf-8")

    # ------------------------------------------------------------------
    # 5. Machine-readable & human-readable reports in results/
    # ------------------------------------------------------------------
    counts = {
        "documents_total": len(docs),
        "parse_modes": data["summary"]["parse_modes"],
        "total_paragraphs": sum(len(d["paras"]) for d in docs),
        "repealed_paragraphs": sum(sum(1 for p in d["paras"].values() if p["status"] == "repealed") for d in docs),
        "lean_modules": {
            "D_law_modules": len(d_modules),
            "C_crossref_modules": len(c_modules),
            "Index_bucket_modules": len(i_modules),
            "Meta_shard_modules": len(m_modules),
            "total_theorems": total_theorems,
        },
        "layer1_meta_refs": {
            "total": total_meta_count,
            "in_valid_corpus": meta_in_corpus,
            "outside_valid_corpus": meta_outside_corpus,
        },
        "layer2_internal_refs": {
            "total_checked": total_int_checked,
            "valid": total_int_checked - sum(int_fault_counter.values()),
            "faults_total": sum(int_fault_counter.values()),
            "faults_by_reason": dict(int_fault_counter),
        },
        "layer2_external_refs": {
            "total_checked": total_ext_checked,
            "valid": total_ext_checked - sum(ext_fault_counter.values()),
            "faults_total": sum(ext_fault_counter.values()),
            "faults_by_reason": dict(ext_fault_counter),
        },
    }
    (RESULTS_DIR / "counts.json").write_text(json.dumps(counts, ensure_ascii=False, indent=2), encoding="utf-8")

    # Write dangling_refs.csv
    csv_fields = [
        "layer", "reason", "source_accn", "source_eli", "source_docType",
        "source_title", "source_parseMode", "site", "target_accn", "target_eli",
        "target_title", "target_para", "target_stk", "is_range", "snippet",
    ]
    with (RESULTS_DIR / "dangling_refs.csv").open("w", newline="", encoding="utf-8") as fh:
        w = csv.DictWriter(fh, fieldnames=csv_fields)
        w.writeheader()
        w.writerows(all_fault_rows)

    # Write Layer 1 outside-corpus meta refs CSV
    with (RESULTS_DIR / "meta_refs_outside_corpus.csv").open("w", newline="", encoding="utf-8") as fh:
        w = csv.DictWriter(fh, fieldnames=["source_accn", "refId", "target_accn", "refText"])
        w.writeheader()
        w.writerows(meta_outside_rows)

    # Write human-readable Markdown summary
    md = [
        "# Lean 4 Danish Law Verification — Fault Summary",
        "",
        f"- **Documents verified:** {counts['documents_total']}",
        f"- **Paragraphs indexed in sorted BSTs:** {counts['total_paragraphs']:,} ({counts['repealed_paragraphs']:,} repealed)",
        f"- **Lean 4 modules generated:** {len(d_modules)} `D/` + {len(c_modules)} `C/` + {len(m_modules)} `Meta/` + `Index` + `Basic`",
        f"- **Lean 4 kernel theorems (`decide +kernel`, zero `sorry`, zero `native_decide`):** {total_theorems:,}",
        f"- **Layer 1 `<Meta>` `<Ref_Accn>`:** {total_meta_count:,} checked ({meta_in_corpus:,} in valid corpus, {meta_outside_corpus:,} outside valid corpus)",
        f"- **Layer 2 Internal refs:** {total_int_checked:,} checked → **{sum(int_fault_counter.values()):,} faults** (`{dict(int_fault_counter)}`)",
        f"- **Layer 2 External refs:** {total_ext_checked:,} checked → **{sum(ext_fault_counter.values()):,} faults** (`{dict(ext_fault_counter)}`)",
        "",
        "## Sample High-Confidence Modern XML Faults (first 40)",
        "",
    ]
    modern_rows = [r for r in all_fault_rows if r["source_parseMode"] == "xml" and not r["is_range"]]
    for r in modern_rows[:40]:
        md.append(
            f"- **[{r['layer']} / {r['reason']}]** `{r['source_accn']}` ({r['source_title']}) at `{r['site']}` "
            f"→ `{r['target_accn']}` ({r['target_title']}) `§ {r['target_para']}`"
            + (f", stk. {r['target_stk']}" if r["target_stk"] else "")
            + f" — _{r['snippet']}_"
        )
    (RESULTS_DIR / "dangling_refs.md").write_text("\n".join(md) + "\n", encoding="utf-8")

    print(f"[generate] Done. Generated {len(d_modules)} D/, {len(c_modules)} C/, {len(m_modules)} Meta/ modules ({total_theorems} kernel theorems).")
    print(f"[generate] Counts:\n{json.dumps(counts, ensure_ascii=False, indent=2)}")
    return counts


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--parsed", type=Path, default=PARSED_PATH)
    ap.add_argument("--limit", type=int, default=0)
    args = ap.parse_args()
    generate_all(parsed_path=args.parsed, limit=args.limit or None)


if __name__ == "__main__":
    main()
