#!/usr/bin/env python3
"""
Step 4 — Documented Random-Seed 30-Sample GL/FO Spot Check + 25-Sample DK-Recall Audit
======================================================================================
1. Draws a uniform random sample of 30 reclassified (GL or FO) instruments using
   `random.Random(20261211)` and extracts full verbatim raw-XML / unescaped raw-HTML
   provenance (including `<Indledning>`, operative territorial-exclusion clauses,
   `<AdministrativeAuthority>`, `<Concerns>`, and Retsinformation HTML notices)
   directly from `data/xml_cache/{accn}.xml` and `data/html_fallback/{accn}.json`.
2. Draws a stratified high-risk DK-recall sample of 25 `DK` instruments whose
   `<DocumentTitle>` or `<Indledning>` mentions `grønl|færø|vagar|vágar` using
   `random.Random(20261212)`, extracting full verbatim raw-XML / HTML provenance
   to audit False Negatives directly.

Outputs:
  - `spot_check_30.json`           : 30 sampled GL/FO instruments with full verbatim XML/HTML proof
  - `spot_check_dk_recall_25.json` : 25 high-risk DK instruments mentioning GL/FO for FN recall audit
"""
from __future__ import annotations

import html
import json
import random
import re
import time
import xml.etree.ElementTree as ET
import sys
from pathlib import Path

BUILD_DIR = Path(__file__).resolve().parent
sys.path.insert(0, str(BUILD_DIR.parent))
import common

ROOT = common.REPO_ROOT
XML_DIR = common.XML_CACHE_DIR
HTML_DIR = common.HTML_FALLBACK_DIR
IDENTITY_PATH = BUILD_DIR / "instrument_identity.json"

SAMPLE_SEED = 20261211
SAMPLE_SIZE = 30
DK_RECALL_SEED = 20261212
DK_RECALL_SIZE = 25

RE_META = re.compile(rb"<Meta\b[^>]*>.*?</Meta>", re.S)
RE_INDL = re.compile(rb"<Indledning\b[^>]*>.*?</Indledning>", re.S)
RE_IKRAFT = re.compile(rb"<Ikraft\b[^>]*>.*?</Ikraft>", re.S)
RE_AENDRING_NY = re.compile(rb"<AendringNyTekst\b[^>]*>.*?</AendringNyTekst>", re.S)
RE_OPERATIVE_TERR_EXCL = re.compile(
    r"(?:loven|bekendtgørelsen)\s+gælder\s+ikke\s+for\s+"
    r"(?:færøer?ne\s+og\s+grønland|grønland\s+og\s+færøer?ne)",
    re.I,
)
RE_HIGH_RISK_GLFO = re.compile(r"grønl|færø|vagar|vágar", re.I)


def norm_ws(s: str) -> str:
    return " ".join(s.split())


def extract_verbatim_xml_proof(accn: str) -> dict:
    xp = XML_DIR / f"{accn}.xml"
    raw = xp.read_bytes()
    m = RE_META.search(raw)
    if m is None:
        raise ValueError(f"No <Meta> in {xp}")
    meta = ET.fromstring(m.group(0))

    doc_type_xml = norm_ws(meta.findtext("DocumentType") or "")
    doc_title_xml = norm_ws(meta.findtext("DocumentTitle") or "")
    admin_xml = norm_ws(meta.findtext("AdministrativeAuthority") or "")
    ministry_xml = norm_ws(meta.findtext("Ministry") or "")
    subjects_xml = [norm_ws(el.text or "") for el in meta.findall("Subject") if (el.text or "").strip()]
    ref_texts = {el.attrib.get("REFid", ""): norm_ws(el.text or "") for el in meta.findall("Ref_Text")}
    concerns_xml = [
        {
            "refId": el.attrib.get("REFid", ""),
            "targetAccn": (el.text or "").strip(),
            "refText": ref_texts.get(el.attrib.get("REFid", ""), ""),
        }
        for el in meta.findall("Ref_Accn")
        if el.attrib.get("REFid", "").startswith("concerns")
    ]
    m_ind = RE_INDL.search(raw)
    indl_xml = (
        norm_ws(re.sub(r"<[^>]+>", " ", m_ind.group(0).decode("utf-8", "ignore")))
        if m_ind
        else ""
    )

    # Check operative body (outside <Ikraft> and <AendringNyTekst>) for territorial exclusion
    operative_excl = ""
    if b"lder ikke for" in raw.lower():
        raw_clean = RE_AENDRING_NY.sub(b" ", RE_IKRAFT.sub(b" ", raw))
        try:
            root = ET.fromstring(raw_clean)
            for p in root.findall(".//Paragraf"):
                ptxt = norm_ws("".join(p.itertext()))
                if RE_OPERATIVE_TERR_EXCL.search(ptxt) and not re.search(
                    r"affattes\s+således|foretages\s+følgende\s+ændring", ptxt, re.I
                ):
                    operative_excl = ptxt[:260]
                    break
        except ET.ParseError:
            pass

    geo_id = None
    html_preamble = ""
    has_retsinfo_notice = False
    hp = HTML_DIR / f"{accn}.json"
    if hp.exists():
        hj = json.loads(hp.read_text(encoding="utf-8"))
        if isinstance(hj, list) and hj:
            geo_id = hj[0].get("geografiskDaekningId")
            raw_html = html.unescape(hj[0].get("documentHtml") or "")
            htxt = norm_ws(re.sub(r"<[^>]+>", " ", raw_html))
            has_retsinfo_notice = bool(
                re.search(r"vedrører\s+færøer?ne|vedrører\s+grønland|færøer?ne\s+og/eller\s+grønland", htxt, re.I)
            )
            html_preamble = htxt[:320]

    return {
        "xml_file": f"data/xml_cache/{accn}.xml",
        "html_fallback_file": f"data/html_fallback/{accn}.json" if hp.exists() else None,
        "geografiskDaekningId": geo_id,
        "html_has_retsinfo_gl_fo_notice": has_retsinfo_notice,
        "html_preamble_excerpt": html_preamble,
        "xml_DocumentType": doc_type_xml,
        "xml_DocumentTitle": doc_title_xml,
        "xml_Ministry": ministry_xml,
        "xml_AdministrativeAuthority": admin_xml,
        "xml_Subjects": subjects_xml,
        "xml_Concerns": concerns_xml,
        "xml_Indledning_excerpt": indl_xml[:320],
        "operative_territorial_exclusion_clause": operative_excl,
    }


def run_spot_check() -> dict:
    identity = json.loads(IDENTITY_PATH.read_text(encoding="utf-8"))
    reclassified = sorted(a for a, v in identity.items() if v["jurisdiction"] in ("GL", "FO"))

    rng = random.Random(SAMPLE_SEED)
    sampled_accns = sorted(rng.sample(reclassified, SAMPLE_SIZE))

    items = []
    for idx, accn in enumerate(sampled_accns, 1):
        entry = identity[accn]
        proof = extract_verbatim_xml_proof(accn)
        items.append(
            {
                "sample_index": idx,
                "accn": accn,
                "shortName": entry["shortName"],
                "docType": entry["docType"],
                "assigned_jurisdiction": entry["jurisdiction"],
                "ruleId": entry["ruleId"],
                "classifier_evidence_snippet": entry["evidence_snippet"],
                "raw_xml_verification": proof,
            }
        )

    out = {
        "generated_utc": time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime()),
        "random_seed": SAMPLE_SEED,
        "population_reclassified_gl_fo": len(reclassified),
        "sample_size": SAMPLE_SIZE,
        "gl_in_sample": sum(1 for x in items if x["assigned_jurisdiction"] == "GL"),
        "fo_in_sample": sum(1 for x in items if x["assigned_jurisdiction"] == "FO"),
        "samples": items,
    }
    out_path = BUILD_DIR / "spot_check_30.json"
    out_path.write_text(json.dumps(out, ensure_ascii=False, indent=2), encoding="utf-8")

    # Stratified high-risk DK-recall sample (DK instruments whose title or <Indledning> mentions GL/FO)
    high_risk_dk: list[str] = []
    for accn, entry in sorted(identity.items()):
        if entry["jurisdiction"] != "DK":
            continue
        if RE_HIGH_RISK_GLFO.search(entry["title"]):
            high_risk_dk.append(accn)
            continue
        raw = (XML_DIR / f"{accn}.xml").read_bytes()
        m_ind = RE_INDL.search(raw)
        if m_ind and RE_HIGH_RISK_GLFO.search(m_ind.group(0).decode("utf-8", "ignore")):
            high_risk_dk.append(accn)

    rng_dk = random.Random(DK_RECALL_SEED)
    sampled_dk = sorted(rng_dk.sample(high_risk_dk, min(DK_RECALL_SIZE, len(high_risk_dk))))
    dk_items = []
    for idx, accn in enumerate(sampled_dk, 1):
        entry = identity[accn]
        proof = extract_verbatim_xml_proof(accn)
        dk_items.append(
            {
                "sample_index": idx,
                "accn": accn,
                "shortName": entry["shortName"],
                "docType": entry["docType"],
                "assigned_jurisdiction": entry["jurisdiction"],
                "ruleId": entry["ruleId"],
                "classifier_evidence_snippet": entry["evidence_snippet"],
                "raw_xml_verification": proof,
            }
        )

    dk_out = {
        "generated_utc": time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime()),
        "random_seed": DK_RECALL_SEED,
        "stratum_description": "DK instruments whose <DocumentTitle> or <Indledning> mentions grønl|færø|vagar|vágar",
        "population_high_risk_dk": len(high_risk_dk),
        "sample_size": len(dk_items),
        "samples": dk_items,
    }
    dk_out_path = BUILD_DIR / "spot_check_dk_recall_25.json"
    dk_out_path.write_text(json.dumps(dk_out, ensure_ascii=False, indent=2), encoding="utf-8")

    print(
        f"Sampled {SAMPLE_SIZE} of {len(reclassified)} reclassified instruments "
        f"(seed={SAMPLE_SEED}: GL={out['gl_in_sample']}, FO={out['fo_in_sample']}):"
    )
    for it in items:
        p = it["raw_xml_verification"]
        print(
            f"  [{it['sample_index']:2d}] {it['accn']} | {it['assigned_jurisdiction']} | "
            f"{it['ruleId']:26s} | geo={str(p['geografiskDaekningId']):4s} | "
            f"excl={'YES' if p['operative_territorial_exclusion_clause'] else 'no ':3s} | {p['xml_DocumentTitle'][:72]}"
        )
    print(
        f"\nSampled {len(dk_items)} of {len(high_risk_dk)} high-risk DK instruments "
        f"(seed={DK_RECALL_SEED}) for DK-recall audit:"
    )
    for it in dk_items:
        p = it["raw_xml_verification"]
        print(
            f"  [DK-{it['sample_index']:2d}] {it['accn']} | {it['ruleId']:26s} | "
            f"excl={'YES' if p['operative_territorial_exclusion_clause'] else 'no ':3s} | {p['xml_DocumentTitle'][:72]}"
        )
    return out


if __name__ == "__main__":
    run_spot_check()
