#!/usr/bin/env python3
"""
Deep forensic & statistical analysis for lean-danish-law.

Produces:
  1. Breakdown by document type (LOVH, LBKH, DSKH, BEKH, ANDH)
  2. Breakdown by ministry (ressort) — fault counts, fault rates, broken BEKH hjemmel
  3. Dedicated table of Bekendtgørelser/Anordninger with broken enabling authority
     ("Indledning (hjemmel)") pointing to missing/repealed/out-of-range parent Act sections
  4. Layer 1 official Lex Dania XML encoding-defect census (invisible Unicode chars,
     unparsed para headers, duplicate paras, malformed Explicatus)
  5. Deterministic stratified random sample (fixed seed) across fault categories for
     honest, non-cherry-picked manual precision estimation.
"""
from __future__ import annotations

import argparse
import csv
import json
import random
import re
from collections import Counter, defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DATA_DIR = ROOT / "data"
XML_DIR = DATA_DIR / "xml_cache"
RESULTS_DIR = ROOT / "results"

RE_INVISIBLE = re.compile(r"[\u200b\u200c\u200d\ufeff\u00ad]")


def analyze(parsed_path: Path, faults_csv: Path, out_dir: Path, sample_per_stratum: int = 12, seed: int = 42) -> dict:
    out_dir.mkdir(parents=True, exist_ok=True)
    parsed = json.loads(parsed_path.read_text(encoding="utf-8"))
    docs = parsed["documents"]
    docs_by_accn = {d["accn"]: d for d in docs}

    with faults_csv.open("r", encoding="utf-8") as fh:
        faults = list(csv.DictReader(fh))

    # 1. Breakdown by document type
    by_doctype: dict[str, dict] = {}
    for dt in sorted({d["docType"] for d in docs}):
        sub_docs = [d for d in docs if d["docType"] == dt]
        sub_accns = {d["accn"] for d in sub_docs}
        sub_faults = [r for r in faults if r["source_accn"] in sub_accns]
        int_f = [r for r in sub_faults if r["layer"] == "Layer2_Internal"]
        ext_f = [r for r in sub_faults if r["layer"] == "Layer2_External"]
        hjemmel_f = [r for r in ext_f if r["site"] == "Indledning (hjemmel)"]
        by_doctype[dt] = {
            "documents": len(sub_docs),
            "parse_modes": dict(Counter(d["parseMode"] for d in sub_docs)),
            "paragraphs": sum(len(d["paras"]) for d in sub_docs),
            "repealed_paragraphs": sum(sum(1 for p in d["paras"].values() if p["status"] == "repealed") for d in sub_docs),
            "int_refs_checked": sum(len(d["intRefs"]) for d in sub_docs),
            "ext_refs_checked": sum(len(d["extRefs"]) for d in sub_docs),
            "meta_refs_checked": sum(len(d["metaRefs"]) for d in sub_docs),
            "int_faults": len(int_f),
            "ext_faults": len(ext_f),
            "hjemmel_faults": len(hjemmel_f),
        }

    # 2. Breakdown by ministry (ressort)
    ressort_docs = defaultdict(list)
    for d in docs:
        rname = (d.get("ressort") or "(Ikke angivet)").strip() or "(Ikke angivet)"
        ressort_docs[rname].append(d)

    faults_by_src = defaultdict(list)
    for r in faults:
        faults_by_src[r["source_accn"]].append(r)

    by_ressort = []
    for rname, rdocs in ressort_docs.items():
        r_int_refs = sum(len(d["intRefs"]) for d in rdocs)
        r_ext_refs = sum(len(d["extRefs"]) for d in rdocs)
        r_faults = [f for d in rdocs for f in faults_by_src[d["accn"]]]
        r_xml_nr = [f for f in r_faults if f["source_parseMode"] == "xml" and f["is_range"].lower() != "true"]
        r_hjemmel = [f for f in r_xml_nr if f["site"] == "Indledning (hjemmel)"]
        total_refs = r_int_refs + r_ext_refs
        by_ressort.append({
            "ressort": rname,
            "documents": len(rdocs),
            "primary_acts": sum(1 for d in rdocs if d["docType"] in ("LOVH", "LBKH", "DSKH")),
            "secondary_orders": sum(1 for d in rdocs if d["docType"] in ("BEKH", "ANDH")),
            "total_refs_checked": total_refs,
            "faults_total": len(r_faults),
            "faults_xml_nonrange": len(r_xml_nr),
            "hjemmel_faults_xml_nonrange": len(r_hjemmel),
            "fault_rate_pct": round(100.0 * len(r_faults) / total_refs, 3) if total_refs else 0.0,
        })
    by_ressort.sort(key=lambda x: (-x["faults_xml_nonrange"], -x["documents"]))

    # 3. Dedicated BEKH/ANDH broken hjemmel table (modern XML, non-range)
    hjemmel_rows = [
        r for r in faults
        if r["site"] == "Indledning (hjemmel)"
        and r["source_parseMode"] == "xml"
        and r["is_range"].lower() != "true"
    ]
    hjemmel_rows.sort(key=lambda r: (r["source_accn"], r["target_accn"], r["target_para"]), reverse=True)
    hjemmel_csv = out_dir / "broken_hjemmel.csv"
    if hjemmel_rows:
        with hjemmel_csv.open("w", newline="", encoding="utf-8") as fh:
            w = csv.DictWriter(fh, fieldnames=list(hjemmel_rows[0].keys()))
            w.writeheader()
            w.writerows(hjemmel_rows)

    # 4. Layer 1 XML encoding defect census across all XML-parsed docs
    xml_docs = [d for d in docs if d["parseMode"] == "xml"]
    invisible_docs = 0
    invisible_by_char = Counter()
    anomaly_counter = Counter()
    for d in xml_docs:
        for a in d.get("anomalies", []):
            anomaly_counter[a.split(":", 1)[0]] += 1
        xp = XML_DIR / f"{d['accn']}.xml"
        if xp.exists():
            txt = xp.read_text(encoding="utf-8", errors="replace")
            found_chars = RE_INVISIBLE.findall(txt)
            if found_chars:
                invisible_docs += 1
                for ch in set(found_chars):
                    invisible_by_char[f"U+{ord(ch):04X}"] += 1

    xml_defects = {
        "xml_documents_audited": len(xml_docs),
        "docs_with_invisible_unicode": invisible_docs,
        "docs_with_invisible_unicode_pct": round(100.0 * invisible_docs / len(xml_docs), 2) if xml_docs else 0.0,
        "invisible_char_doc_counts": dict(invisible_by_char.most_common()),
        "parser_anomalies": dict(anomaly_counter.most_common()),
    }

    # 5. Deterministic stratified random sample (modern XML, non-range) for honest precision audit
    rng = random.Random(seed)
    modern_nr = [r for r in faults if r["source_parseMode"] == "xml" and r["is_range"].lower() != "true"]

    strata = {
        "tier1_internal": [r for r in modern_nr if r["source_docType"] in ("LOVH", "LBKH", "DSKH") and r["layer"] == "Layer2_Internal"],
        "tier1_external": [r for r in modern_nr if r["source_docType"] in ("LOVH", "LBKH", "DSKH") and r["layer"] == "Layer2_External"],
        "tier2_bek_internal": [r for r in modern_nr if r["source_docType"] in ("BEKH", "ANDH") and r["layer"] == "Layer2_Internal"],
        "tier2_bek_external_body": [r for r in modern_nr if r["source_docType"] in ("BEKH", "ANDH") and r["layer"] == "Layer2_External" and r["site"] != "Indledning (hjemmel)"],
        "tier2_bek_hjemmel": [r for r in modern_nr if r["source_docType"] in ("BEKH", "ANDH") and r["site"] == "Indledning (hjemmel)"],
    }

    def target_state(accn: str, para: str) -> str:
        doc = docs_by_accn.get(accn)
        if not doc:
            return "(target missing)"
        paras = doc["paras"]
        if para in paras:
            info = paras[para]
            return f"§ {para} status={info['status']} maxStk={info['maxStk']} repealedStks={info.get('repealedStks', [])}"
        return f"§ {para} ABSENT (total §={len(paras)})"

    sample_md = [
        f"# Stratified Random Precision Audit Sample (seed={seed})",
        "",
        "Generated deterministically without cherry-picking (modern Lex Dania XML, non-range faults).",
        "",
    ]
    sample_json = {}
    for sname, srows in strata.items():
        # Sort deterministically before sampling so seed is 100% reproducible
        srows_sorted = sorted(srows, key=lambda r: (r["source_accn"], r["site"], r["target_accn"], r["target_para"], r["target_stk"]))
        k = min(sample_per_stratum, len(srows_sorted))
        picked = rng.sample(srows_sorted, k) if k > 0 else []
        sample_json[sname] = {"population": len(srows_sorted), "sampled": k, "rows": picked}
        sample_md.append(f"## Stratum: `{sname}` (sampled {k} of {len(srows_sorted):,})")
        sample_md.append("")
        for i, r in enumerate(picked, 1):
            stk = f", stk. {r['target_stk']}" if int(r["target_stk"] or 0) > 0 else ""
            tstate = target_state(r["target_accn"], r["target_para"])
            sample_md.append(
                f"{i}. **[{r['reason']}]** `{r['source_accn']}` ({r['source_title']}) at `{r['site']}` "
                f"→ `{r['target_accn']}` ({r['target_title']}) `§ {r['target_para']}{stk}`"
            )
            sample_md.append(f"   - Target BST: {tstate}")
            sample_md.append(f"   - Excerpt: `{r['snippet']}`")
        sample_md.append("")

    (out_dir / "precision_sample.md").write_text("\n".join(sample_md), encoding="utf-8")
    (out_dir / "precision_sample.json").write_text(json.dumps(sample_json, ensure_ascii=False, indent=2), encoding="utf-8")

    # Top target laws most frequently broken by external references
    ext_broken_targets = Counter(
        (r["target_accn"], r["target_title"], r["target_para"], r["reason"])
        for r in modern_nr
        if r["layer"] == "Layer2_External"
    ).most_common(30)

    analysis = {
        "documents_total": len(docs),
        "faults_total": len(faults),
        "faults_modern_xml_nonrange": len(modern_nr),
        "hjemmel_faults_modern_xml_nonrange": len(hjemmel_rows),
        "by_doctype": by_doctype,
        "by_ressort_top25": by_ressort[:25],
        "xml_defects": xml_defects,
        "top_broken_external_targets": [
            {"target_accn": a, "target_title": t, "target_para": p, "reason": rsn, "citing_faults": c}
            for (a, t, p, rsn), c in ext_broken_targets
        ],
    }
    (out_dir / "corpus_analysis.json").write_text(json.dumps(analysis, ensure_ascii=False, indent=2), encoding="utf-8")
    print(f"[analyze] Saved corpus_analysis.json, broken_hjemmel.csv ({len(hjemmel_rows)} rows), precision_sample.md -> {out_dir}")
    return analysis


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--parsed", type=Path, default=DATA_DIR / "parsed_corpus.json")
    ap.add_argument("--faults", type=Path, default=RESULTS_DIR / "dangling_refs.csv")
    ap.add_argument("--out-dir", type=Path, default=RESULTS_DIR)
    ap.add_argument("--sample", type=int, default=12)
    ap.add_argument("--seed", type=int, default=42)
    args = ap.parse_args()
    analyze(args.parsed, args.faults, args.out_dir, sample_per_stratum=args.sample, seed=args.seed)


if __name__ == "__main__":
    main()
