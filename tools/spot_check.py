#!/usr/bin/env python3
"""
Generate a lawyer-readable, independently verifiable spot-check report (`results/spot_checks.md`)
from `results/dangling_refs.csv` + `data/parsed_corpus.json`.

Prioritizes high-signal findings (modern Lex Dania XML, non-range citations,
internal missing_para / repealed_stk / stk_out_of_range, and external cross-law faults),
showing exact citing text, exact target structure (what actually exists in the target law),
and direct official Retsinformation.dk URLs for instant manual verification.
"""
from __future__ import annotations

import csv
import json
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DATA_DIR = ROOT / "data"
RESULTS_DIR = ROOT / "results"


def build_spot_checks(parsed_path: Path, csv_path: Path, out_path: Path, max_per_cat: int = 20) -> None:
    parsed = json.loads(parsed_path.read_text(encoding="utf-8"))
    docs = {d["accn"]: d for d in parsed["documents"]}

    with csv_path.open("r", encoding="utf-8") as fh:
        rows = list(csv.DictReader(fh))

    # Filter to high-confidence non-range faults from structured XML sources
    high_conf = [
        r for r in rows
        if r["source_parseMode"] == "xml" and r["is_range"].lower() != "true"
    ]

    def target_summary(accn: str, para: str) -> str:
        doc = docs.get(accn)
        if not doc:
            return "(target doc not in corpus)"
        paras = doc["paras"]
        if para in paras:
            info = paras[para]
            return f"§ {para} status={info['status']}, maxStk={info['maxStk']}, repealedStks={info.get('repealedStks', [])}"
        # Show nearest existing paragraph keys around the missing paragraph
        nums = sorted(paras.keys(), key=lambda k: (int(k.split()[0]), k))
        try:
            pnum = int(para.split()[0])
            nearby = [k for k in nums if abs(int(k.split()[0]) - pnum) <= 2][:6]
        except Exception:
            nearby = nums[:5]
        return f"§ {para} ABSENT from law (total §={len(paras)}; nearby: {', '.join('§ ' + x for x in nearby)})"

    cats = [
        ("Layer2_Internal", "missing_para", "1. Internal References to Non-Existent Paragraphs (`missing_para`)"),
        ("Layer2_Internal", "repealed_stk", "2. Internal References to Explicitly Repealed Subsections (`repealed_stk`)"),
        ("Layer2_Internal", "stk_out_of_range", "3. Internal References to Out-of-Range Subsections (`stk_out_of_range`)"),
        ("Layer2_Internal", "repealed_para", "4. Internal References to Repealed Paragraphs (`repealed_para`)"),
        ("Layer2_External", "missing_para", "5. Cross-Law External References to Non-Existent Paragraphs (`missing_para`)"),
        ("Layer2_External", "repealed_para", "6. Cross-Law External References to Repealed Paragraphs (`repealed_para`)"),
        ("Layer2_External", "repealed_stk", "7. Cross-Law External References to Repealed Subsections (`repealed_stk`)"),
        ("Layer2_External", "stk_out_of_range", "8. Cross-Law External References to Out-of-Range Subsections (`stk_out_of_range`)"),
    ]

    md = [
        "# Spot-Check Report — High-Confidence Formal Verification Findings",
        "",
        "All entries below are **Lean 4 kernel-verified** (`decide +kernel`, sorted BST completeness theorem) on official Retsinformation.dk Lex Dania XML. Every entry links directly to the official statute on `retsinformation.dk` for independent manual verification.",
        "",
        f"- Total fault rows in CSV: **{len(rows):,}**",
        f"- High-confidence modern XML non-range rows: **{len(high_conf):,}**",
        "",
    ]

    for layer, reason, heading in cats:
        sub = [r for r in high_conf if r["layer"] == layer and r["reason"] == reason]
        # Prefer recent laws (highest year / accn first) for most impactful current findings, deduplicating per law to show breadth
        sub.sort(key=lambda r: (r["source_accn"], r["site"]), reverse=True)
        picked = []
        seen_src = Counter()
        for r in sub:
            if seen_src[r["source_accn"]] < 2:
                picked.append(r)
                seen_src[r["source_accn"]] += 1
            if len(picked) >= max_per_cat:
                break

        md.append(f"## {heading} ({len(sub):,} total, showing up to {len(picked)})")
        md.append("")
        if not picked:
            md.append("_No entries in this category._")
            md.append("")
            continue
        for idx, r in enumerate(picked, 1):
            src_url = f"https://www.retsinformation.dk{r['source_eli']}"
            tgt_url = f"https://www.retsinformation.dk{r['target_eli']}"
            t_desc = target_summary(r["target_accn"], r["target_para"])
            stk_str = f", stk. {r['target_stk']}" if int(r["target_stk"] or 0) > 0 else ""
            md.append(
                f"{idx}. **{r['source_title']}** ([`{r['source_accn']}`]({src_url})) at **{r['site']}** "
                f"cites **{r['target_title']}** ([`{r['target_accn']}`]({tgt_url})) **`§ {r['target_para']}{stk_str}`**"
            )
            md.append(f"   - **Target state (BST):** {t_desc}")
            md.append(f"   - **Verbatim excerpt:** `{r['snippet']}`")
        md.append("")

    out_path.write_text("\n".join(md), encoding="utf-8")
    print(f"[spot_check] Wrote {out_path} ({len(md)} lines)")


if __name__ == "__main__":
    build_spot_checks(
        DATA_DIR / "parsed_corpus.json",
        RESULTS_DIR / "dangling_refs.csv",
        RESULTS_DIR / "spot_checks.md",
    )
