#!/usr/bin/env python3
"""
benchmark_v7_vs_v8.py — Rigorous precision & recall benchmark comparing
Parser v7.1 (results/tier2/dangling_refs.csv) vs. Parser v8.3 (parser_v8.py).

Evaluates:
  1. Corpus-wide fault & metadata-flag counts across all 10,142 Danish instruments
  2. The 75 ground-truth labeled seed=42 samples (results/tier2/precision_sample.json)
  3. The locked held-out stratified random sample of 75 rows drawn from frozen v8.2's
     modern XML non-range fault population (15 per stratum, seed=20261213, disjoint
     from seed=42), audited verbatim against raw Lex Dania XML, reporting unweighted,
     non-bek_internal, and population-weighted precision plus exact new_in_v8_only TP/FP
  4. Mandatory recall checks on all verified highlights (Categories A, B, C from
     tier2_forensic_report.md + all 119 rows of 02_penal_faults_verified.json).

Writes benchmark_v7_vs_v8.json (and optionally dumps fresh_75_context.txt for
verbatim raw-XML manual audit).
"""
from __future__ import annotations

import argparse
import csv
import json
import math
import random
import re
import sys
import time
import xml.etree.ElementTree as ET
from collections import Counter
from datetime import datetime, timezone
from pathlib import Path

HERE = Path(__file__).resolve().parent
if str(HERE) not in sys.path:
    sys.path.insert(0, str(HERE))

import parser_v8 as p8

ROOT = p8.ROOT
XML_DIR = ROOT / "data" / "xml_cache"
V7_CSV = ROOT / "results" / "tier2" / "dangling_refs.csv"
SEED42_JSON = ROOT / "results" / "tier2" / "precision_sample.json"
PENAL_VERIFIED_JSON = ROOT / "fable_work" / "02_penal_faults_verified.json"
FRESH_SEED = 20261213
FRESH_N = 15

PRIMARY_TYPES = ("LOVH", "LBKH", "DSKH")
SECONDARY_TYPES = ("BEKH", "ANDH")
STRATA_ORDER = [
    "tier1_internal",
    "tier1_external",
    "tier2_bek_internal",
    "tier2_bek_external_body",
    "tier2_bek_hjemmel",
]

# Ground-truth audit labels for all 75 seed=42 rows (verified verbatim against raw XML).
# Keyed by (stratum, 1-based index): (is_structural_tp: bool, audit_note: str)
SEED42_GROUND_TRUTH: dict[str, dict[int, tuple[bool, str]]] = {
    "tier1_internal": {
        1: (True, "Internal § 66 a, stk. 8 og 10 in FAIF-loven (staged entry note present)"),
        2: (True, "Swallowed § 20 a. header in A20180125229 raw XML (Layer 1 A1 defect)"),
        3: (True, "Internal stk. 1-9 citing repealed stk. 2 in Boligbyggeriloven § 67"),
        4: (False, "FP: § 11, stk. 5, nr. 9, 5. pkt., i lov om energiafgift... (nr.+pkt. split)"),
        5: (True, "Internal § 31, stk. 3 og 5 in Svovlafgiftsloven § 29, stk. 1 (maxStk=2)"),
        6: (False, "FP: historical version qualifier 'som affattet ved lov nr. 1716 af 27. december 2018'"),
        7: (True, "Internal transitional reference to repealed § 60 in Radio- og fjernsynsloven"),
        8: (False, "FP: '§§ 40, 41 og 42 og kapitel 9 og 12-14 i lov om individuel boligstøtte'"),
        9: (False, "FP: missing-space 'i§ 17, stk. 3-5, og regler udstedt i medfør af § 17, stk. 8, i lov om ATP'"),
        10: (True, "Internal § 58, stk. 5 og 6 in Firmapensionskasseloven (staged entry note present)"),
        11: (False, "FP: external 1958 act 'i lønnings- og pensionsloven af 1958'"),
        12: (True, "Internal § 2, stk. 1 (repealed) in Lov om finansiel virksomhed § 7, stk. 4"),
        13: (False, "FP: multi-law 'denne lovs § 12, stk. 6, jf. § 345, stk. 12, nr. 4 og 6, i lov om finansiel virksomhed'"),
        14: (True, "Internal stk. 6 (repealed) in Boligbyggeriloven § 67, stk. 7"),
        15: (True, "Internal stk. 1-9 citing repealed stk. 8 in Boligbyggeriloven § 67, stk. 10"),
    },
    "tier1_external": {
        1: (True, "External § 68, stk. 4, i lov om social service (absent in Serviceloven)"),
        2: (True, "External lov om finansiel virksomhed §§ 304 eller 307 (absent in FIL)"),
        3: (False, "FP: 'kildeskattelovens § 3, stk. 1, er undtaget..., jf. § 38, stk. 2' (Ejendomsskatteloven internal)"),
        4: (False, "FP: multi-law 'Selskabslovens §§ 133 og 144-149 og ... § 199, stk. 1-7 ... i lov om forsikringsvirksomhed'"),
        5: (True, "External straffelovens § 249, stk. 2 (consolidation lag in Straffeloven)"),
        6: (True, "External lov om mortifikation af værdipapirer § 15 (repealed)"),
        7: (False, "FP: Barnets lov § 145 appeal list citing own § 39, misattributed to Retssikkerhedsloven"),
        8: (False, "FP: sentence break '. §§ 7 og 9, ... § 53, stk. 2' leaked erhvervslejeloven from prev sentence"),
        9: (False, "FP: Serviceloven § 135 appeal list citing own §§ 131 eller 131 a, misattributed to Retsplejeloven"),
        10: (True, "External § 81, stk. 1, i lov om boligbyggeri (repealed)"),
        11: (True, "External lov om finansiel virksomhed §§ 304 eller 307 (absent in FIL)"),
        12: (True, "External §§ 34 og 87 i lov om aktiv socialpolitik (repealed)"),
        13: (True, "External straffelovens § 249, stk. 2 (consolidation lag in Straffeloven)"),
        14: (True, "External § 22, stk. 2 og 3, i lov om aktiv socialpolitik (repealed)"),
        15: (True, "External tjenestemandslovens § 91, stk. 7 (absent in current Tjenestemandsloven)"),
    },
    "tier2_bek_internal": {
        1: (False, "FP: 'lovens § 33, stk. 1, eller påbud efter § 41, stk. 1' (parent act Miljøbeskyttelsesloven)"),
        2: (False, "FP: § 21, stk. 3 repeats § 21, stk. 2's Serviceloven sections bare"),
        3: (False, "FP: delegation list in B20230051905 § 2, stk. 1 ending in 'i lov om almene boliger m.v.'"),
        4: (False, "FP: delegation list in B20210131005 § 5 under 'lov om fyrværkeri...'"),
        5: (False, "FP: numbered list in B20150141305 § 3, stk. 1 'reguleret i lov om offentlige veje'"),
        6: (False, "FP: fusion list in B20190001405 § 2, stk. 1 ending in 'i selskabsloven'"),
        7: (False, "FP: delegation list in B20230051905 § 12 ending in 'i byggeloven'"),
        8: (False, "FP: '§ 11, stk. 3, nr. 4, eller stk. 6, i lov om FAIF' (interleaved nr. + stk.)"),
        9: (False, "FP: Greenland rate order bullet 'Det i lovens § 28... kr., jf. § 29, stk. 1'"),
        10: (False, "FP: '§ 32, stk. 1, nr. 1, 2 og 4-6 og stk. 3 ... i lov om aktieselskaber'"),
        11: (False, "FP: B20130165805 § 2 bullet 1 'etableret i medfør af § 227, stk. 5' (Sundhedsloven)"),
        12: (False, "FP: Habitatbekendtgørelsen § 7, stk. 12 list under 'tøndermarsklovens § 38'"),
        13: (False, "FP: delegation list in B20230051905 § 2, stk. 1 ending in 'i lov om almene boliger m.v.'"),
        14: (False, "FP: '§ 84, stk. 10, jf. stk. 5-7, i lov om elforsyning' (jf. stk. bridge)"),
        15: (True, "GENUINE PENAL FAULT: Kulturbankebekendtgørelsen § 13, stk. 1 -> § 10, stk. 11 (maxStk=2)"),
    },
    "tier2_bek_external_body": {
        1: (True, "External udlændingelovens § 43 a, stk. 6 (repealed)"),
        2: (False, "FP: historical version pin 'i lov om boligbyggeri, jf. lov nr. 83 af 19. marts 1975'"),
        3: (False, "FP: multi-law 'Overgangslovens §§ 39, 86 og 115, jf. § 66 b, stk. 4 ... i lov om kommunernes styrelse'"),
        4: (True, "External §§ 2, 7, 12... i lov om kommunal udligning (§ 12 absent)"),
        5: (False, "FP: Faroe order B20240078305 citing Faroese straffuldbyrdelseslov (not mainland A20260098229)"),
        6: (False, "FP: Greenland order citing FIL 'som sat i kraft ved kongelig anordning'"),
        7: (True, "External §§ 50, 50 a, 50 c og 50 d i lov om apoteksvirksomhed (§ 50 d absent)"),
        8: (False, "FP: omnibus delegation order B20210131005 § 7 wrong doc-level parent_law_accn"),
        9: (False, "FP: multi-law 'overgangslovens § 86, jf. § 66 a, stk. 4 ... i lov om kommunernes styrelse'"),
        10: (False, "FP: multi-law 'overgangslovens § 39, jf. § 66 b, stk. 4 ... i lov om kommunernes styrelse'"),
        11: (True, "External lov om finansiel virksomhed § 18, stk. 2 (repealed)"),
        12: (False, "FP: multi-law 'lovens § 85 e, ..., og § 87 b, stk. 3, og § 11, stk. 7, i bekendtgørelse om udbetaling'"),
        13: (False, "FP: multi-act Indledning in B20190047805 wrongly set parent_law_accn to Offentlige betalinger"),
        14: (True, "External udlændingelovens § 4, stk. 7 (maxStk=2)"),
        15: (True, "External ATP-lovens § 17 j, stk. 10 (repealed)"),
    },
    "tier2_bek_hjemmel": {i: (True, f"Hjemmel citation #{i} structurally confirmed in Indledning") for i in range(1, 16)},
}

# Populated after auditing fresh_75_context.txt verbatim against raw XML.
# Loaded from fresh_75_audit_labels.json if present.
FRESH_LABELS_PATH = HERE / "fresh_75_audit_labels.json"


def wilson_ci(k: int, n: int, z: float = 1.959963984540054) -> tuple[float, float]:
    if n == 0:
        return (0.0, 0.0)
    p = k / n
    denom = 1.0 + z * z / n
    center = (p + z * z / (2.0 * n)) / denom
    half = (z * math.sqrt((p * (1.0 - p) + z * z / (4.0 * n)) / n)) / denom
    return (round(max(0.0, center - half) * 100.0, 1), round(min(1.0, center + half) * 100.0, 1))


def fkey(r: dict) -> tuple[str, str, str, str, str]:
    return (
        r["source_accn"],
        r["site"],
        r["target_accn"],
        r["target_para"],
        str(r["target_stk"]),
    )


def stratify(rows: list[dict]) -> dict[str, list[dict]]:
    return {
        "tier1_internal": [r for r in rows if r["source_docType"] in PRIMARY_TYPES and r["layer"] == "Layer2_Internal"],
        "tier1_external": [r for r in rows if r["source_docType"] in PRIMARY_TYPES and r["layer"] == "Layer2_External"],
        "tier2_bek_internal": [r for r in rows if r["source_docType"] in SECONDARY_TYPES and r["layer"] == "Layer2_Internal"],
        "tier2_bek_external_body": [
            r for r in rows
            if r["source_docType"] in SECONDARY_TYPES and r["layer"] == "Layer2_External" and r["site"] != "Indledning (hjemmel)"
        ],
        "tier2_bek_hjemmel": [
            r for r in rows
            if r["source_docType"] in SECONDARY_TYPES and r["site"] == "Indledning (hjemmel)"
        ],
    }


def check_one(paras: dict, para: str, stk: int) -> str | None:
    info = paras.get(para)
    if info is None:
        return "missing_para"
    if info["status"] == "repealed":
        return "repealed_para"
    if stk > 0:
        if stk in info.get("repealedStks", []):
            return "repealed_stk"
        if stk > info.get("maxStk", 0):
            return "stk_out_of_range"
    return None


def dump_fresh_context(fresh_strata: dict[str, list[dict]], by_accn: dict[str, dict], out_path: Path) -> None:
    lines: list[str] = []
    xml_cache: dict[str, tuple[list[dict], str]] = {}

    def get_doc_texts(accn: str) -> tuple[list[dict], str]:
        if accn not in xml_cache:
            root = ET.fromstring((XML_DIR / f"{accn}.xml").read_bytes())
            _, st, _ = p8.parse_xml_body(root)
            indl = root.find(".//Indledning")
            indl_txt = p8.norm_ws(p8.text_without_nota(indl)) if indl is not None else ""
            xml_cache[accn] = (st, indl_txt)
        return xml_cache[accn]

    for sname in STRATA_ORDER:
        rows = fresh_strata[sname]
        lines.append(f"\n================ {sname} (n={len(rows)}) ================")
        for i, r in enumerate(rows, 1):
            sd = by_accn[r["source_accn"]]
            td = by_accn[r["target_accn"]]
            tp = td["paras"].get(r["target_para"])
            tstate = (
                f"ABSENT(n§={len(td['paras'])})"
                if tp is None
                else f"{tp['status']} maxStk={tp['maxStk']} rep={tp['repealedStks']} udelades={tp.get('udelades', False)}"
            )
            st, indl = get_doc_texts(r["source_accn"])
            if r["site"] == "Indledning (hjemmel)":
                full_txt = indl
            else:
                matches = [e["text"] for e in st if e["site"] == r["site"]]
                full_txt = matches[0] if matches else ""
            # Locate snippet inside full_txt
            snip = r["snippet"]
            ft2 = p8.norm_citation_text(p8.strip_guillemets(full_txt))
            pos = ft2.find(snip[15:55]) if len(snip) > 60 else ft2.find(snip[:30])
            if pos >= 0:
                lo = max(0, pos - 260)
                hi = min(len(ft2), pos + len(snip) + 260)
                excerpt = ft2[lo:hi]
            else:
                excerpt = ft2[:550]

            lines.append(
                f"[{sname} #{i}] [{r['reason']}] {r['source_accn']} ({sd['shortName']}, {sd['docType']}, terr={sd['territory']}) "
                f"@ {r['site']} -> {r['target_accn']} ({td['shortName']}) § {r['target_para']} stk {r['target_stk']}"
            )
            lines.append(f"  SRC_TITLE : {sd['title'][:120]}")
            lines.append(f"  SRC_INDL  : {indl[:220]}")
            lines.append(f"  TGT_TITLE : {td['title'][:120]} | staged={td['hasStagedEntryNote']} udelades_doc={td['hasUdelades']}")
            lines.append(f"  TGT_STATE : {tstate}")
            lines.append(f"  FULL_CTX  : {excerpt}")
    out_path.write_text("\n".join(lines), encoding="utf-8")


def main() -> None:
    ap = argparse.ArgumentParser(description=f"Benchmark Parser v7.1 vs Parser {p8.PARSER_VERSION}")
    ap.add_argument("--draw-fresh", action="store_true", help="Dump fresh_75_context.txt and fresh_75_sample.json")
    ap.add_argument("--out", type=Path, default=HERE / "benchmark_v7_vs_v8.json")
    args = ap.parse_args()

    t0 = time.time()
    print("[bench] Loading frozen v7.1 faults...")
    v7_all = list(csv.DictReader(V7_CSV.open("r", encoding="utf-8")))
    v7_modern = [r for r in v7_all if r["source_parseMode"] == "xml" and r["is_range"].lower() != "true"]
    v7_strata = stratify(v7_modern)
    v7_keys = {fkey(r) for r in v7_modern}

    print(f"[bench] Running frozen Parser {p8.PARSER_VERSION} across full 10,142-document corpus...")
    v8_out = p8.parse_corpus(out_path=None)
    docs = v8_out["documents"]
    by_accn = {d["accn"]: d for d in docs}

    v8_all: list[dict] = []
    for d in docs:
        accn = d["accn"]
        dtp = d["docType"]
        pm = d["parseMode"]
        paras = d["paras"]
        for r in d["intRefs"]:
            rsn = check_one(paras, r["targetPara"], r["targetStk"])
            if rsn:
                pinfo = paras.get(r["targetPara"], {})
                v8_all.append({
                    "layer": "Layer2_Internal",
                    "source_accn": accn,
                    "source_docType": dtp,
                    "source_parseMode": pm,
                    "site": r["site"],
                    "target_accn": accn,
                    "target_para": r["targetPara"],
                    "target_stk": r["targetStk"],
                    "is_range": r["isRange"],
                    "reason": rsn,
                    "snippet": r["snippet"],
                    "target_has_staged_entry_note": d["hasStagedEntryNote"],
                    "target_is_udelades": bool(pinfo.get("udelades")),
                })
        for r in d["extRefs"]:
            td = by_accn.get(r["targetAccn"])
            if not td or not td["paras"]:
                continue
            rsn = check_one(td["paras"], r["targetPara"], r["targetStk"])
            if rsn:
                pinfo = td["paras"].get(r["targetPara"], {})
                v8_all.append({
                    "layer": "Layer2_External",
                    "source_accn": accn,
                    "source_docType": dtp,
                    "source_parseMode": pm,
                    "site": r["site"],
                    "target_accn": r["targetAccn"],
                    "target_para": r["targetPara"],
                    "target_stk": r["targetStk"],
                    "is_range": r["isRange"],
                    "reason": rsn,
                    "snippet": r["snippet"],
                    "target_has_staged_entry_note": td["hasStagedEntryNote"],
                    "target_is_udelades": bool(pinfo.get("udelades")),
                })

    v8_modern = [r for r in v8_all if r["source_parseMode"] == "xml" and not r["is_range"]]
    v8_strata = stratify(v8_modern)
    v8_keys = {fkey(r) for r in v8_modern}

    # --- 1. Evaluate on 75 ground-truth seed=42 samples ---
    seed42_raw = json.loads(SEED42_JSON.read_text(encoding="utf-8"))
    seed42_keys = {fkey(r) for s in seed42_raw.values() for r in s["rows"]}
    seed42_eval: dict[str, dict] = {}
    tot_v7_tp = tot_v7_n = tot_v8_tp = tot_v8_fp = tot_v8_kept = tot_v8_tp_dropped = 0

    for sname in STRATA_ORDER:
        rows = seed42_raw[sname]["rows"]
        gt = SEED42_GROUND_TRUTH[sname]
        v7_tp = sum(1 for i in range(1, len(rows) + 1) if gt[i][0])
        v7_fp = len(rows) - v7_tp
        v8_kept_tp = 0
        v8_kept_fp = 0
        v8_dropped_tp = 0
        v8_dropped_fp = 0
        row_details = []
        for i, r in enumerate(rows, 1):
            is_tp, note = gt[i]
            in_v8 = fkey(r) in v8_keys
            if is_tp and in_v8:
                v8_kept_tp += 1
            elif is_tp and not in_v8:
                v8_dropped_tp += 1
            elif (not is_tp) and in_v8:
                v8_kept_fp += 1
            else:
                v8_dropped_fp += 1
            row_details.append({
                "index": i,
                "source_accn": r["source_accn"],
                "site": r["site"],
                "target_accn": r["target_accn"],
                "target_para": r["target_para"],
                "target_stk": int(r["target_stk"] or 0),
                "reason": r["reason"],
                "ground_truth": "TP" if is_tp else "FP",
                "in_v7": True,
                "in_v8": in_v8,
                "note": note,
            })

        v8_kept = v8_kept_tp + v8_kept_fp
        v7_prec = round(100.0 * v7_tp / len(rows), 1)
        v8_prec = round(100.0 * v8_kept_tp / v8_kept, 1) if v8_kept else 0.0
        v8_rec = round(100.0 * v8_kept_tp / v7_tp, 1) if v7_tp else 100.0
        seed42_eval[sname] = {
            "n_sampled": len(rows),
            "v7_tp": v7_tp,
            "v7_fp": v7_fp,
            "v7_precision_pct": v7_prec,
            "v7_wilson_95ci": list(wilson_ci(v7_tp, len(rows))),
            "v8_kept": v8_kept,
            "v8_kept_tp": v8_kept_tp,
            "v8_kept_fp": v8_kept_fp,
            "v8_dropped_fp": v8_dropped_fp,
            "v8_dropped_tp": v8_dropped_tp,
            "v8_precision_pct": v8_prec,
            "v8_wilson_95ci": list(wilson_ci(v8_kept_tp, v8_kept)),
            "v8_recall_on_seed42_tp_pct": v8_rec,
            "rows": row_details,
        }
        tot_v7_tp += v7_tp
        tot_v7_n += len(rows)
        tot_v8_tp += v8_kept_tp
        tot_v8_fp += v8_kept_fp
        tot_v8_kept += v8_kept
        tot_v8_tp_dropped += v8_dropped_tp

    # --- 2. Load locked fresh 75-row stratified random sample (or draw fresh if --draw-fresh) ---
    excl_keys = set(seed42_keys)
    prior_sample_path = HERE / "fresh_75_sample.json"
    fresh_strata: dict[str, list[dict]] = {}
    if (not args.draw_fresh) and prior_sample_path.exists():
        prior_data = json.loads(prior_sample_path.read_text(encoding="utf-8"))
        if prior_data.get("seed") == FRESH_SEED:
            fresh_strata = prior_data["strata"]

    if not fresh_strata:
        if prior_sample_path.exists():
            prior_data = json.loads(prior_sample_path.read_text(encoding="utf-8"))
            if prior_data.get("seed") != FRESH_SEED:
                for srows in prior_data.get("strata", {}).values():
                    for r in srows:
                        excl_keys.add(fkey(r))

        rng = random.Random(FRESH_SEED)
        for sname in STRATA_ORDER:
            pool = sorted(
                [r for r in v8_strata[sname] if fkey(r) not in excl_keys],
                key=fkey,
            )
            fresh_strata[sname] = rng.sample(pool, min(FRESH_N, len(pool)))

    if args.draw_fresh:
        dump_fresh_context(fresh_strata, by_accn, HERE / "fresh_75_context.txt")
        (HERE / "fresh_75_sample.json").write_text(
            json.dumps({"seed": FRESH_SEED, "n_per_stratum": FRESH_N, "strata": fresh_strata}, ensure_ascii=False, indent=2),
            encoding="utf-8",
        )
        print(f"[bench] Wrote {HERE / 'fresh_75_context.txt'} and {HERE / 'fresh_75_sample.json'}")

    fresh_eval: dict[str, dict] = {}
    if FRESH_LABELS_PATH.exists():
        fresh_labels = json.loads(FRESH_LABELS_PATH.read_text(encoding="utf-8"))
        for sname in STRATA_ORDER:
            rows = fresh_strata[sname]
            lbls = fresh_labels.get(sname, {})
            tp_total = 0
            fp_total = 0
            kept_tp = 0
            kept_fp = 0
            dropped_tp = 0
            dropped_fp = 0
            in_v7_cnt = 0
            v8_only_cnt = 0
            v8_only_tp = 0
            v8_only_fp = 0
            v8_only_kept_cnt = 0
            v8_only_kept_tp = 0
            v8_only_kept_fp = 0
            staged_cnt = 0
            udel_cnt = 0
            details = []
            for i, r in enumerate(rows, 1):
                entry = lbls[str(i)]
                is_tp = bool(entry["is_tp"])
                in_v7 = fkey(r) in v7_keys
                in_v8 = fkey(r) in v8_keys
                if is_tp:
                    tp_total += 1
                    if in_v8:
                        kept_tp += 1
                    else:
                        dropped_tp += 1
                else:
                    fp_total += 1
                    if in_v8:
                        kept_fp += 1
                    else:
                        dropped_fp += 1
                if in_v7:
                    in_v7_cnt += 1
                else:
                    v8_only_cnt += 1
                    if is_tp:
                        v8_only_tp += 1
                    else:
                        v8_only_fp += 1
                    if in_v8:
                        v8_only_kept_cnt += 1
                        if is_tp:
                            v8_only_kept_tp += 1
                        else:
                            v8_only_kept_fp += 1
                if r.get("target_has_staged_entry_note"):
                    staged_cnt += 1
                if r.get("target_is_udelades"):
                    udel_cnt += 1
                details.append({
                    "index": i,
                    "source_accn": r["source_accn"],
                    "site": r["site"],
                    "target_accn": r["target_accn"],
                    "target_para": r["target_para"],
                    "target_stk": int(r["target_stk"] or 0),
                    "reason": r["reason"],
                    "ground_truth": "TP" if is_tp else "FP",
                    "in_v7": in_v7,
                    "in_v8": in_v8,
                    "target_has_staged_entry_note": bool(r.get("target_has_staged_entry_note")),
                    "target_is_udelades": bool(r.get("target_is_udelades")),
                    "note": entry["note"],
                })
            kept_n = kept_tp + kept_fp
            fresh_eval[sname] = {
                "population_v8": len(v8_strata[sname]),
                "sampled": len(rows),
                "sample_v82_tp": tp_total,
                "sample_v82_fp": fp_total,
                "sample_v82_precision_pct": round(100.0 * tp_total / len(rows), 1) if rows else 0.0,
                "sample_v82_wilson_95ci": list(wilson_ci(tp_total, len(rows))),
                "v8_kept": kept_n,
                "v8_tp": kept_tp,
                "v8_fp": kept_fp,
                "v8_dropped_tp": dropped_tp,
                "v8_dropped_fp": dropped_fp,
                "v8_precision_pct": round(100.0 * kept_tp / kept_n, 1) if kept_n else 0.0,
                "v8_wilson_95ci": list(wilson_ci(kept_tp, kept_n)),
                "v8_recall_on_sample_tp_pct": round(100.0 * kept_tp / tp_total, 1) if tp_total else 100.0,
                "also_in_v7": in_v7_cnt,
                "new_in_v8_only_sample_v82": v8_only_cnt,
                "new_in_v8_only_sample_v82_tp": v8_only_tp,
                "new_in_v8_only_sample_v82_fp": v8_only_fp,
                "new_in_v8_only_kept": v8_only_kept_cnt,
                "new_in_v8_only_kept_tp": v8_only_kept_tp,
                "new_in_v8_only_kept_fp": v8_only_kept_fp,
                "flagged_staged_entry": staged_cnt,
                "flagged_udelades": udel_cnt,
                "rows": details,
            }

    # --- 3. Mandatory recall checks on verified highlights ---
    # A. Named forensic highlights from tier2_forensic_report.md Categories A, B, C
    named_highlights = [
        # Category A — Active penal provisions & structural highlights
        ("CatA_BEK179_2018_penal", "B20180017905", "§ 21, stk. 3", "B20180017905", "17", "20"),
        ("CatA_BEK116_2021_penal", "B20210011605", "§ 13, stk. 1", "B20210011605", "10", "11"),
        ("CatA_FAIF_staged_8", "A20260046829", "§ 190, stk. 2", "A20260046829", "66 a", "8"),
        ("CatA_FAIF_staged_10", "A20260046829", "§ 190, stk. 2", "A20260046829", "66 a", "10"),
        ("CatA_Firmapension_staged_9", "A20260042729", "§ 117, stk. 3", "A20260042729", "57 a", "9"),
        ("CatA_Firmapension_staged_10", "A20260042729", "§ 117, stk. 3", "A20260042729", "57 a", "10"),
        ("CatA_Elforsyning_72f", "A20260054429", "§ 72 f, stk. 1", "A20260054429", "6 c", "7"),
        ("CatA_Betalingsloven_54", "A20260046329", "§ 54", "A20260046329", "50", "3"),
        ("CatA_Boligbyggeri_67_7", "A20110090329", "§ 67, stk. 7", "A20110090329", "67", "6"),
        ("CatA_Boligbyggeri_67_10", "A20110090329", "§ 67, stk. 10", "A20110090329", "67", "2"),
        # Category B — Repealed hjemmel highlights
        ("CatB_BEK534_2024_Selskabslov", "B20240053405", "Indledning (hjemmel)", "A20250033129", "211", "2"),
        ("CatB_BEK845_2022_Pensionslov", "B20220084505", "Indledning (hjemmel)", "A20260097029", "32 l", "7"),
        ("CatB_BEK580_2022_Retssikkerhed", "B20220058005", "Indledning (hjemmel)", "A20260068029", "88", "2"),
        # Category C — National consolidation lag highlights
        ("CatC_BEK892_2026_Elforsyning", "B20260089205", "Indledning (hjemmel)", "A20260054429", "24", "4"),
        ("CatC_BEK997_2026_Sundhedslov", "B20260099705", "Indledning (hjemmel)", "A20260089629", "233 b", "5"),
        ("CatC_BEK998_2026_Sundhedslov", "B20260099805", "Indledning (hjemmel)", "A20260089629", "233 d", "4"),
        ("CatC_BEK993_2026_Selskabslov", "B20260099305", "Indledning (hjemmel)", "A20250033129", "8 d", "10"),
        ("CatC_BEK993_2026_Konkurslov", "B20260099305", "Indledning (hjemmel)", "A20240116229", "6 a", "8"),
        ("CatC_Fleksydelse_Straffelov_241a", "A20260080729", "§ 22 b, stk. 1", "A20250129429", "241 a", "0"),
        ("CatC_Fleksydelse_Straffelov_249_2", "A20260080729", "§ 22 b, stk. 1", "A20250129429", "249", "2"),
    ]
    highlight_results = []
    for name, src, site, tgt, para, stk in named_highlights:
        k = (src, site, tgt, para, stk)
        in_v7 = k in v7_keys
        in_v8 = k in v8_keys
        tgt_doc = by_accn.get(tgt, {})
        highlight_results.append({
            "name": name,
            "key": list(k),
            "in_v7": in_v7,
            "in_v8": in_v8,
            "target_has_staged_entry_note": bool(tgt_doc.get("hasStagedEntryNote")),
        })

    # B. Full 119-row verified penal dataset recall check
    penal_rows = json.loads(PENAL_VERIFIED_JSON.read_text(encoding="utf-8"))["rows"]
    penal_in_v7 = 0
    penal_in_v8 = 0
    penal_missed_in_v8 = []
    for r in penal_rows:
        m = re.match(r"^§\s*(.+?)(?:,\s*stk\.\s*(\d+))?$", r["target_cited"])
        tp = m.group(1).strip()
        ts = str(int(m.group(2))) if m.group(2) else "0"
        k = (r["source_accn"], r["site"], r["target_accn"], tp, ts)
        if k in v7_keys:
            penal_in_v7 += 1
        if k in v8_keys:
            penal_in_v8 += 1
        else:
            penal_missed_in_v8.append({
                "source_accn": r["source_accn"],
                "site": r["site"],
                "target_accn": r["target_accn"],
                "target_cited": r["target_cited"],
                "reason": r["reason"],
                "layer": r["layer"],
                "source_quote": r["source_quote"],
            })

    # Staged-entry & (Udelades) corpus flag summary
    v8_staged_faults = sum(1 for r in v8_modern if r["target_has_staged_entry_note"])
    v8_udelades_faults = sum(1 for r in v8_modern if r["target_is_udelades"])

    corpus_comparison = {
        "v7_total_all_faults": len(v7_all),
        "v8_total_all_faults": len(v8_all),
        "v7_modern_xml_nonrange_total": len(v7_modern),
        "v8_modern_xml_nonrange_total": len(v8_modern),
        "reduction_modern_nonrange_abs": len(v7_modern) - len(v8_modern),
        "reduction_modern_nonrange_pct": round(100.0 * (len(v7_modern) - len(v8_modern)) / len(v7_modern), 1),
        "by_stratum": {
            s: {
                "v7_count": len(v7_strata[s]),
                "v8_count": len(v8_strata[s]),
                "delta": len(v8_strata[s]) - len(v7_strata[s]),
                "delta_pct": round(100.0 * (len(v8_strata[s]) - len(v7_strata[s])) / len(v7_strata[s]), 1)
                if v7_strata[s] else 0.0,
                "v7_by_reason": dict(Counter(r["reason"] for r in v7_strata[s])),
                "v8_by_reason": dict(Counter(r["reason"] for r in v8_strata[s])),
            }
            for s in STRATA_ORDER
        },
        "v8_metadata_flags": {
            "docs_with_staged_entry_note": v8_out["summary"]["docs_with_staged_entry_note"],
            "docs_with_udelades": v8_out["summary"]["docs_with_udelades"],
            "modern_faults_targeting_staged_entry_doc": v8_staged_faults,
            "modern_faults_targeting_udelades_para": v8_udelades_faults,
        },
        "v8_extractor_stats": v8_out["summary"]["extractor_stats"],
    }

    def _compute_fresh_overall(fe: dict[str, dict]) -> dict | None:
        if not fe:
            return None
        n_samp = sum(v["sampled"] for v in fe.values())
        v82_tp = sum(v["sample_v82_tp"] for v in fe.values())
        v82_fp = sum(v["sample_v82_fp"] for v in fe.values())
        kept = sum(v["v8_kept"] for v in fe.values())
        kept_tp = sum(v["v8_tp"] for v in fe.values())
        kept_fp = sum(v["v8_fp"] for v in fe.values())
        dropped_tp = sum(v["v8_dropped_tp"] for v in fe.values())
        dropped_fp = sum(v["v8_dropped_fp"] for v in fe.values())
        pop_total = sum(v["population_v8"] for v in fe.values())
        est_tp_weighted = sum(
            v["population_v8"] * (v["v8_tp"] / v["v8_kept"]) for v in fe.values() if v["v8_kept"] > 0
        )
        non_bek_kept = sum(v["v8_kept"] for k, v in fe.items() if k != "tier2_bek_internal")
        non_bek_tp = sum(v["v8_tp"] for k, v in fe.items() if k != "tier2_bek_internal")
        return {
            "n_sampled_v82": n_samp,
            "sample_v82_tp": v82_tp,
            "sample_v82_fp": v82_fp,
            "sample_v82_unweighted_precision_pct": round(100.0 * v82_tp / n_samp, 1) if n_samp else 0.0,
            "sample_v82_wilson_95ci": list(wilson_ci(v82_tp, n_samp)),
            "v8_kept": kept,
            "v8_tp": kept_tp,
            "v8_fp": kept_fp,
            "v8_dropped_tp": dropped_tp,
            "v8_dropped_fp": dropped_fp,
            "v8_unweighted_precision_pct": round(100.0 * kept_tp / kept, 1) if kept else 0.0,
            "v8_wilson_95ci": list(wilson_ci(kept_tp, kept)),
            "v8_non_bek_internal_kept": non_bek_kept,
            "v8_non_bek_internal_tp": non_bek_tp,
            "v8_non_bek_internal_precision_pct": round(100.0 * non_bek_tp / non_bek_kept, 1) if non_bek_kept else 0.0,
            "v8_population_total": pop_total,
            "v8_population_weighted_est_tp": round(est_tp_weighted, 1),
            "v8_population_weighted_precision_pct": round(100.0 * est_tp_weighted / pop_total, 1) if pop_total else 0.0,
            "new_in_v8_only_sample_v82": sum(v["new_in_v8_only_sample_v82"] for v in fe.values()),
            "new_in_v8_only_sample_v82_tp": sum(v["new_in_v8_only_sample_v82_tp"] for v in fe.values()),
            "new_in_v8_only_kept": sum(v["new_in_v8_only_kept"] for v in fe.values()),
            "new_in_v8_only_kept_tp": sum(v["new_in_v8_only_kept_tp"] for v in fe.values()),
        }

    report = {
        "generated_utc": datetime.now(timezone.utc).isoformat(),
        "parser_version": p8.PARSER_VERSION,
        "elapsed_seconds": round(time.time() - t0, 1),
        "corpus_comparison": corpus_comparison,
        "seed42_benchmark_75": {
            "overall": {
                "n_sampled": tot_v7_n,
                "v7_tp": tot_v7_tp,
                "v7_precision_pct": round(100.0 * tot_v7_tp / tot_v7_n, 1),
                "v8_kept": tot_v8_kept,
                "v8_kept_tp": tot_v8_tp,
                "v8_kept_fp": tot_v8_fp,
                "v8_dropped_tp": tot_v8_tp_dropped,
                "v8_precision_pct": round(100.0 * tot_v8_tp / tot_v8_kept, 1) if tot_v8_kept else 0.0,
                "v8_wilson_95ci": list(wilson_ci(tot_v8_tp, tot_v8_kept)),
                "v8_recall_on_seed42_tp_pct": round(100.0 * tot_v8_tp / tot_v7_tp, 1) if tot_v7_tp else 100.0,
            },
            "by_stratum": seed42_eval,
        },
        "fresh_v8_sample_75": {
            "seed": FRESH_SEED,
            "n_per_stratum": FRESH_N,
            "audited": bool(fresh_eval),
            "overall": _compute_fresh_overall(fresh_eval),
            "by_stratum": fresh_eval,
        },
        "recall_checks": {
            "named_highlights_total": len(highlight_results),
            "named_highlights_in_v7": sum(1 for h in highlight_results if h["in_v7"]),
            "named_highlights_in_v8": sum(1 for h in highlight_results if h["in_v8"]),
            "named_highlights": highlight_results,
            "penal_verified_119_in_v7": penal_in_v7,
            "penal_verified_119_in_v8": penal_in_v8,
            "penal_verified_119_missed_in_v8": penal_missed_in_v8,
        },
    }

    args.out.write_text(json.dumps(report, ensure_ascii=False, indent=2), encoding="utf-8")
    print(f"[bench] Saved -> {args.out}")
    print("\n=== CORPUS COMPARISON (Modern XML non-range) ===")
    for s in STRATA_ORDER:
        c = corpus_comparison["by_stratum"][s]
        print(f"  {s:28s}: v7={c['v7_count']:5d} -> v8={c['v8_count']:5d} ({c['delta']:+5d}, {c['delta_pct']:+.1f}%)")
    print(f"  TOTAL                       : v7={len(v7_modern):5d} -> v8={len(v8_modern):5d} ({len(v8_modern)-len(v7_modern):+5d})")
    print("\n=== SEED=42 (75 GT rows) ===")
    for s in STRATA_ORDER:
        e = seed42_eval[s]
        print(f"  {s:28s}: v7={e['v7_tp']:2d}/{e['n_sampled']} ({e['v7_precision_pct']:5.1f}%) -> v8={e['v8_kept_tp']:2d}/{e['v8_kept']:2d} ({e['v8_precision_pct']:5.1f}%, recall={e['v8_recall_on_seed42_tp_pct']:5.1f}%)")
    print(f"\n=== RECALL CHECKS ===")
    print(f"  Named highlights : v7={report['recall_checks']['named_highlights_in_v7']}/{len(highlight_results)} | v8={report['recall_checks']['named_highlights_in_v8']}/{len(highlight_results)}")
    print(f"  Penal 119 dataset: v7={penal_in_v7}/119 | v8={penal_in_v8}/119")


if __name__ == "__main__":
    main()
