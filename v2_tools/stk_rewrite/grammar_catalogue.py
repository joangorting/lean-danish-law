#!/usr/bin/env python3
"""
Step 1: Deterministic Grammar Catalogue of Danish Legislative Renumbering &
Repeal-and-Insert Constructs across the frozen 10-bill Folketinget corpus.

Reads ONLY from read-only inputs:
  <BILLS_DIR>/*.xml

Writes ONLY inside the build output directory.
"""
from __future__ import annotations

import json
import re
import sys
import xml.etree.ElementTree as ET
from collections import Counter
from pathlib import Path
from typing import Any

BUILD_DIR = Path(__file__).resolve().parent
sys.path.insert(0, str(BUILD_DIR.parent))
import common

BILLS_DIR = common.get_bills_cache_dir()

# Exact grammar patterns for Danish statutory renumbering (<Rykningsklausul>)
RE_STK_LIST_OG = re.compile(
    r"\bStk\.\s*(\d+(?:\s*,\s*\d+)+\s+og\s+\d+)\s+bliver\s+herefter\s+stk\.\s*(\d+(?:\s*,\s*\d+)+\s+og\s+\d+)\b\.?",
    re.I,
)
RE_STK_PAIR = re.compile(
    r"\bStk\.\s*(\d+)\s+og\s+(\d+)\s+bliver\s+herefter\s+stk\.\s*(\d+)\s+og\s+(\d+)\b\.?",
    re.I,
)
RE_STK_TIL_RANGE = re.compile(
    r"\bStk\.\s*(\d+)\s+til\s+(\d+)\s+bliver\s+herefter\s+stk\.\s*(\d+)\s+til\s+(\d+)\b\.?",
    re.I,
)
RE_STK_DASH_RANGE = re.compile(
    r"\bStk\.\s*(\d+)\s*[-–—]\s*(\d+)\s+bliver\s+herefter\s+stk\.\s*(\d+)\s*[-–—]\s*(\d+)\b\.?",
    re.I,
)
RE_STK_SINGLE = re.compile(
    r"\bStk\.\s*(\d+)\s+bliver\s+herefter\s+stk\.\s*(\d+)\b\.?",
    re.I,
)
RE_NR_LIST_OG = re.compile(
    r"\bNr\.\s*(\d+(?:\s*,\s*\d+)+\s+og\s+\d+)\s+bliver\s+herefter\s+nr\.\s*(\d+(?:\s*,\s*\d+)+\s+og\s+\d+)\b\.?",
    re.I,
)
RE_NR_PAIR = re.compile(
    r"\bNr\.\s*(\d+)\s+og\s+(\d+)\s+bliver\s+herefter\s+nr\.\s*(\d+)\s+og\s+(\d+)\b\.?",
    re.I,
)
RE_NR_RANGE = re.compile(
    r"\bNr\.\s*(\d+)\s*(?:[-–—]|\s+til\s+)\s*(\d+)\s+bliver\s+herefter\s+nr\.\s*(\d+)\s*(?:[-–—]|\s+til\s+)\s*(\d+)\b\.?",
    re.I,
)
RE_NR_SINGLE = re.compile(
    r"\bNr\.\s*(\d+)\s+bliver\s+herefter\s+nr\.\s*(\d+)\b\.?",
    re.I,
)

# Combined repeal-and-insert constructs
RE_PARA_REPEAL_AND_INSERT = re.compile(
    r"^§§?\s*[^.]*?\bophæves,?\s+og\s+i\s+stedet\s+indsættes\s*:",
    re.I,
)
RE_UNIT_REPEAL_AND_INSERT = re.compile(
    r"^(?:Afsnit|Kapitel)\s+[^.]*?\bophæves,?\s+og\s+i\s+stedet\s+indsættes\s*:",
    re.I,
)
RE_STK_REPEAL_AND_INSERT = re.compile(
    r"^§\s*\d+(?:\s*[a-z])?,\s*stk\.\s*[^,]+,\s*ophæves,?\s+og\s+i\s+stedet\s+indsættes\s*:",
    re.I,
)

# Continuation / anchor constructs referencing prior shifts
# Supports single stk, pair ("stk. 7 og 9"), 3+-item list ("stk. 2, 3 og 4"), and intermediate
# sub-stk qualifiers (", nr. 2, 5, 6 og 10", ", litra a og b", ", 2. pkt.").
_STK_SPEC_PAT = r"\d+(?:\s*,\s*\d+)*\s+og\s+\d+|\d+"
_DER_BLIVER_QUAL_PAT = (
    r"(?:,\s*(?:nr\.\s*\d+(?:\s*[-–—]\s*\d+)?(?:\s*,\s*\d+(?:\s*[-–—]\s*\d+)?)*(?:\s+og\s+\d+(?:\s*[-–—]\s*\d+)?)?"
    r"|litra\s+[a-zæøå](?:\s*,\s*[a-zæøå])*(?:\s+og\s+[a-zæøå])?"
    r"|\d+\.\s*(?:og\s+\d+\.\s*)?pkt\.?))*"
)
RE_DER_BLIVER_STK = re.compile(
    rf"\bstk\.\s*({_STK_SPEC_PAT}){_DER_BLIVER_QUAL_PAT},?\s+der\s+bliver\s+(?:til\s+)?stk\.\s*({_STK_SPEC_PAT})",
    re.I,
)
RE_EFTER_PARA_STK_INDSAETTES = re.compile(
    r"^Efter\s+§\s*(\d+(?:\s*[a-z])?),\s*stk\.\s*(\d+)(?:,\s*der\s+bliver\s+(?:til\s+)?stk\.\s*(\d+))?,\s*indsættes\b",
    re.I,
)

# Ground-truth set of the 9 Phase B audit-identified missed Stk.-shifts
PHASE_B_MISSED_9_SHIFTS = {
    ("202612L00082", "§ 1", "4."),   # Stk. 2 og 3 -> 3 og 4
    ("202612L00082", "§ 3", "2."),   # Stk. 6 og 7 -> 8 og 9
    ("202612L00089", "§ 7", "6."),   # Stk. 3 til 5 -> 4 til 6
    ("202612L00102", "§ 1", "25."),  # Stk. 2 og 3 -> 3 og 4
    ("202612L00103", "§ 2", "7."),   # Stk. 5 og 6 -> 6 og 7
    ("202612L00103", "§ 4", "4."),   # Stk. 3 og 4 -> 2 og 3
    ("202612L00106", "§ 1", "11."),  # Stk. 5 og 6 -> 7 og 8
    ("202612L00106", "§ 1", "27."),  # Stk. 3 og 4 -> 1 og 2
    ("202612L00106", "§ 4", "46."),  # Stk. 6 og 7 -> 2 og 3
}


def norm_ws(s: str) -> str:
    return re.sub(r"\s+", " ", s or "").strip()


def parse_og_int_list(spec: str) -> list[int]:
    """Parse '2, 3 og 4' or '7 og 9' or '6' into [2, 3, 4] / [7, 9] / [6]."""
    return [int(x) for x in re.findall(r"\d+", spec)]


def parse_der_bliver_pairs(text: str) -> list[tuple[int, int]]:
    """Extract all well-formed (pre_stk, becomes_stk) pairs from 'der bliver (til) stk.' clauses."""
    pairs: list[tuple[int, int]] = []
    for m in RE_DER_BLIVER_STK.finditer(text or ""):
        olds = parse_og_int_list(m.group(1))
        news = parse_og_int_list(m.group(2))
        if olds and len(olds) == len(news):
            pairs.extend(zip(olds, news))
    return pairs


def classify_rykningsklausul(text: str) -> dict[str, Any]:
    """Parse a <Rykningsklausul> into a typed grammar construct."""
    t = norm_ws(text)
    if m := RE_STK_LIST_OG.search(t):
        olds = parse_og_int_list(m.group(1))
        news = parse_og_int_list(m.group(2))
        wf = (
            len(olds) >= 3
            and len(olds) == len(news)
            and len(set(olds)) == len(olds)
            and len(set(news)) == len(news)
        )
        pairs = list(zip(olds, news)) if wf else []
        return {
            "construct": "STK_SHIFT_LIST_OG",
            "level": "stk",
            "old_start": min(olds),
            "old_end": max(olds),
            "new_start": min(news),
            "new_end": max(news),
            "old_list": olds,
            "new_list": news,
            "explicit_pairs": pairs,
            "delta": news[0] - olds[0],
            "uniform_delta": wf and len({n - o for o, n in pairs}) == 1,
            "well_formed": wf,
            "raw": t,
        }
    if m := RE_STK_PAIR.search(t):
        oa, ob, na, nb = map(int, m.groups())
        wf = oa != ob and na != nb
        return {
            "construct": "STK_SHIFT_PAIR_OG",
            "level": "stk",
            "old_start": oa,
            "old_end": ob,
            "new_start": na,
            "new_end": nb,
            "explicit_pairs": [(oa, na), (ob, nb)],
            "delta": na - oa,
            "uniform_delta": (na - oa) == (nb - ob),
            "well_formed": wf,
            "raw": t,
        }
    if m := RE_STK_TIL_RANGE.search(t):
        os_, oe, ns, ne = map(int, m.groups())
        wf = os_ <= oe and ns <= ne and (oe - os_) == (ne - ns)
        return {
            "construct": "STK_SHIFT_RANGE_TIL",
            "level": "stk",
            "old_start": os_,
            "old_end": oe,
            "new_start": ns,
            "new_end": ne,
            "delta": ns - os_,
            "uniform_delta": (ns - os_) == (ne - oe),
            "well_formed": wf,
            "raw": t,
        }
    if m := RE_STK_DASH_RANGE.search(t):
        os_, oe, ns, ne = map(int, m.groups())
        wf = os_ <= oe and ns <= ne and (oe - os_) == (ne - ns)
        return {
            "construct": "STK_SHIFT_RANGE_DASH",
            "level": "stk",
            "old_start": os_,
            "old_end": oe,
            "new_start": ns,
            "new_end": ne,
            "delta": ns - os_,
            "uniform_delta": (ns - os_) == (ne - oe),
            "well_formed": wf,
            "raw": t,
        }
    if m := RE_STK_SINGLE.search(t):
        o, n = map(int, m.groups())
        return {
            "construct": "STK_SHIFT_SINGLE",
            "level": "stk",
            "old_start": o,
            "old_end": o,
            "new_start": n,
            "new_end": n,
            "delta": n - o,
            "uniform_delta": True,
            "well_formed": True,
            "raw": t,
        }
    if m := RE_NR_LIST_OG.search(t):
        olds = parse_og_int_list(m.group(1))
        news = parse_og_int_list(m.group(2))
        wf = (
            len(olds) >= 3
            and len(olds) == len(news)
            and len(set(olds)) == len(olds)
            and len(set(news)) == len(news)
        )
        return {
            "construct": "NR_SHIFT_LIST_OG",
            "level": "nr",
            "old_start": min(olds),
            "old_end": max(olds),
            "new_start": min(news),
            "new_end": max(news),
            "delta": news[0] - olds[0],
            "uniform_delta": wf and len({n - o for o, n in zip(olds, news)}) == 1,
            "well_formed": wf,
            "raw": t,
        }
    if m := RE_NR_PAIR.search(t):
        oa, ob, na, nb = map(int, m.groups())
        return {
            "construct": "NR_SHIFT_PAIR_OG",
            "level": "nr",
            "old_start": oa,
            "old_end": ob,
            "new_start": na,
            "new_end": nb,
            "delta": na - oa,
            "uniform_delta": (na - oa) == (nb - ob),
            "well_formed": oa != ob and na != nb,
            "raw": t,
        }
    if m := RE_NR_RANGE.search(t):
        os_, oe, ns, ne = map(int, m.groups())
        return {
            "construct": "NR_SHIFT_RANGE",
            "level": "nr",
            "old_start": os_,
            "old_end": oe,
            "new_start": ns,
            "new_end": ne,
            "delta": ns - os_,
            "uniform_delta": (ns - os_) == (ne - oe),
            "well_formed": os_ <= oe and ns <= ne and (oe - os_) == (ne - ns),
            "raw": t,
        }
    if m := RE_NR_SINGLE.search(t):
        o, n = map(int, m.groups())
        return {
            "construct": "NR_SHIFT_SINGLE",
            "level": "nr",
            "old_start": o,
            "old_end": o,
            "new_start": n,
            "new_end": n,
            "delta": n - o,
            "uniform_delta": True,
            "well_formed": True,
            "raw": t,
        }
    return {"construct": "UNCLASSIFIED_RYKNINGSKLAUSUL", "level": "unknown", "well_formed": False, "raw": t}


def extract_catalogue(bills_dir: Path = BILLS_DIR) -> dict[str, Any]:
    ryknings_entries: list[dict[str, Any]] = []
    repeal_and_insert_entries: list[dict[str, Any]] = []
    continuation_entries: list[dict[str, Any]] = []
    efter_stk_entries: list[dict[str, Any]] = []

    construct_counts: Counter[str] = Counter()
    per_bill_counts: dict[str, dict[str, int]] = {}

    for xml_path in sorted(bills_dir.glob("*.xml")):
        accn = xml_path.stem
        root = ET.parse(xml_path).getroot()
        bc: Counter[str] = Counter()

        for sec in root.findall(".//AendringCentreretParagraf"):
            sec_ex = sec.find("Explicatus")
            sec_label = norm_ws("".join(sec_ex.itertext())) if sec_ex is not None else "?"
            for nr in sec.findall(".//AendringsNummer"):
                nr_ex = nr.find("Explicatus")
                nr_label = norm_ws("".join(nr_ex.itertext())) if nr_ex is not None else "?"
                d_el = nr.find(".//AendringDefinition")
                defn = norm_ws("".join(d_el.itertext())) if d_el is not None else ""

                # 1. All <Rykningsklausul> clauses
                for r_el in nr.findall(".//Rykningsklausul"):
                    r_text = norm_ws("".join(r_el.itertext()))
                    parsed = classify_rykningsklausul(r_text)
                    key = (accn, sec_label, nr_label)
                    entry = {
                        "bill_accn": accn,
                        "bill_section": sec_label,
                        "nr": nr_label,
                        "definition": defn,
                        "rykningsklausul": r_text,
                        "phase_b_missed_shift": key in PHASE_B_MISSED_9_SHIFTS,
                        **parsed,
                    }
                    ryknings_entries.append(entry)
                    construct_counts[parsed["construct"]] += 1
                    bc[parsed["construct"]] += 1

                # 2. Combined repeal-and-insert constructs
                if RE_PARA_REPEAL_AND_INSERT.match(defn):
                    inserted_paras = [
                        norm_ws("".join(p.find("Explicatus").itertext()))
                        for p in nr.findall(".//AendringNyTekst//Paragraf")
                        if p.find("Explicatus") is not None
                    ]
                    repeal_and_insert_entries.append({
                        "bill_accn": accn,
                        "bill_section": sec_label,
                        "nr": nr_label,
                        "construct": "PARA_REPEAL_AND_INSERT",
                        "definition": defn,
                        "inserted_paragrafer": inserted_paras,
                    })
                    construct_counts["PARA_REPEAL_AND_INSERT"] += 1
                    bc["PARA_REPEAL_AND_INSERT"] += 1
                elif RE_UNIT_REPEAL_AND_INSERT.match(defn):
                    inserted_paras = [
                        norm_ws("".join(p.find("Explicatus").itertext()))
                        for p in nr.findall(".//AendringNyTekst//Paragraf")
                        if p.find("Explicatus") is not None
                    ]
                    repeal_and_insert_entries.append({
                        "bill_accn": accn,
                        "bill_section": sec_label,
                        "nr": nr_label,
                        "construct": "UNIT_REPEAL_AND_INSERT",
                        "definition": defn,
                        "inserted_paragrafer": inserted_paras,
                    })
                    construct_counts["UNIT_REPEAL_AND_INSERT"] += 1
                    bc["UNIT_REPEAL_AND_INSERT"] += 1
                elif RE_STK_REPEAL_AND_INSERT.match(defn):
                    repeal_and_insert_entries.append({
                        "bill_accn": accn,
                        "bill_section": sec_label,
                        "nr": nr_label,
                        "construct": "STK_REPEAL_AND_INSERT",
                        "definition": defn,
                    })
                    construct_counts["STK_REPEAL_AND_INSERT"] += 1
                    bc["STK_REPEAL_AND_INSERT"] += 1

                # 3. Continuation clauses ("der bliver (til) stk. Z")
                if m_cont := RE_DER_BLIVER_STK.search(defn):
                    cont_pairs = parse_der_bliver_pairs(defn)
                    continuation_entries.append({
                        "bill_accn": accn,
                        "bill_section": sec_label,
                        "nr": nr_label,
                        "construct": "DER_BLIVER_STK_CONTINUATION",
                        "old_spec": m_cont.group(1),
                        "new_spec": m_cont.group(2),
                        "pairs": [[o, n] for o, n in cont_pairs],
                        "uses_til": "bliver til stk" in m_cont.group(0).lower(),
                        "definition": defn,
                    })
                    construct_counts["DER_BLIVER_STK_CONTINUATION"] += 1
                    bc["DER_BLIVER_STK_CONTINUATION"] += 1

                # 4. "Efter § X, stk. Y, indsættes..."
                if m_ef := RE_EFTER_PARA_STK_INDSAETTES.match(defn):
                    efter_stk_entries.append({
                        "bill_accn": accn,
                        "bill_section": sec_label,
                        "nr": nr_label,
                        "construct": "EFTER_PARA_STK_INDSAETTES",
                        "para": m_ef.group(1),
                        "after_stk": int(m_ef.group(2)),
                        "becomes_stk": int(m_ef.group(3)) if m_ef.group(3) else None,
                        "definition": defn,
                    })
                    construct_counts["EFTER_PARA_STK_INDSAETTES"] += 1
                    bc["EFTER_PARA_STK_INDSAETTES"] += 1

        per_bill_counts[accn] = dict(sorted(bc.items()))

    stk_shifts = [e for e in ryknings_entries if e["level"] == "stk"]
    missed_9_found = [e for e in stk_shifts if e["phase_b_missed_shift"]]

    return {
        "bills_scanned": len(per_bill_counts),
        "summary": {
            "total_rykningsklausul": len(ryknings_entries),
            "total_stk_shifts": len(stk_shifts),
            "total_nr_shifts": sum(1 for e in ryknings_entries if e["level"] == "nr"),
            "unclassified_rykningsklausul": sum(1 for e in ryknings_entries if e["construct"] == "UNCLASSIFIED_RYKNINGSKLAUSUL"),
            "phase_b_missed_9_shifts_found": len(missed_9_found),
            "total_repeal_and_insert": len(repeal_and_insert_entries),
            "total_der_bliver_continuations": len(continuation_entries),
            "total_der_bliver_pairs": sum(len(e["pairs"]) for e in continuation_entries),
            "total_efter_para_stk_indsaettes": len(efter_stk_entries),
            "by_construct": dict(sorted(construct_counts.items())),
        },
        "per_bill_counts": per_bill_counts,
        "rykningsklausul_entries": ryknings_entries,
        "repeal_and_insert_entries": repeal_and_insert_entries,
        "continuation_entries": continuation_entries,
        "efter_para_stk_entries": efter_stk_entries,
    }


def main() -> None:
    cat = extract_catalogue()
    out_path = BUILD_DIR / "grammar_catalogue.json"
    out_path.write_text(json.dumps(cat, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    print(f"Wrote {out_path}")
    print(json.dumps(cat["summary"], indent=2, ensure_ascii=False))


if __name__ == "__main__":
    main()
