#!/usr/bin/env python3
"""
weekly_monitor.py — Self-contained incremental diff & alert monitor for Danish legislation.

Compares a new Retsinformation.dk snapshot against a baseline manifest
(default: data/manifest_tier2.json) and emits clean JSON + Markdown alert
reports for:
  1. Corpus manifest delta (added, removed/superseded, modified SHA-256)
  2. New Lex Dania XML structural defects across all 8 official classes (A1–A8)
     plus staged-entry and (Udelades) metadata flags
  3. New structural citation mismatches (Layer 2 internal, external, and BEKH
     enabling-authority 'hjemmel') using Parser v8.3, including newly broken
     references caused by modified, added, or removed target statutes.

Runs 100% offline on local snapshot directories. Optional `--live-check` mode
fetches missing XML files listed in `--new-manifest` sequentially from
Retsinformation.dk with >= 0.5 s delay and the required research User-Agent.
"""
from __future__ import annotations

import argparse
import hashlib
import json
import re
import sys
import time
import urllib.error
import urllib.request
import xml.etree.ElementTree as ET
from collections import Counter, defaultdict
from datetime import datetime, timezone
from pathlib import Path

HERE = Path(__file__).resolve().parent
if str(HERE) not in sys.path:
    sys.path.insert(0, str(HERE))

import parser_v8 as p8

ROOT = p8.ROOT
DEFAULT_BASELINE_MANIFEST = ROOT / "data" / "manifest_tier2.json"
DEFAULT_BASELINE_XML_DIR = ROOT / "data" / "xml_cache"
DEFAULT_BASELINE_HTML_DIR = ROOT / "data" / "html_fallback"
USER_AGENT = "lean-danish-law-research/2.0 (Ainders; ainders.dk)"

# ---------------------------------------------------------------------------
# Lex Dania XML Defect Scanner (Classes A1–A8)
# ---------------------------------------------------------------------------

EXCLUDED_ANC = {"AendringNyTekst", "Aendring", "Bilag", "Nota", "Ikraft"}

RE_SW_START = re.compile(r"^\s*§\s*(\d+)\s*([a-zæøå])?\s*\.(?:\s+(.*))?$", re.S)
RE_SW_INLINE = re.compile(
    r"([A-Za-zæøåÆØÅ0-9\)«]+)\.\s+§\s*(\d+)\s*([a-zæøå])?\.\s+([A-ZÆØÅ][a-zæøå]+)"
)
ABBR_STOP = {
    "jf", "jfr", "stk", "nr", "pkt", "kap", "art", "mv", "osv", "evt", "ca",
    "hhv", "inkl", "ekskl", "pct", "kr", "lbk", "bek", "litra", "s", "m", "v",
    "a", "bl", "f", "eks", "o", "l", "lign", "vedr", "ifm", "pga", "mfl", "fx",
}
RE_A2_PREV_END = re.compile(r"(?:\bjfr?\.|\bjf\.\s*dog\.|\bjfr\.\s*dog\.)$", re.I)
RE_A2_NEXT_LINE = re.compile(
    r"^§[\s\xa0]*\d+(?:[\s\xa0]*[a-zæøå])?(?:,[\s\xa0]*stk\.[\s\xa0]*\d+)?\.$"
)
RE_QUOTE_INTRO = re.compile(
    r"(?:lyder\s+således|affattes\s+således|nyaffattes\s+således|har\s+følgende\s+ordlyd|"
    r"indsættes\s+(?:som|efter)[^:]{0,80}|foretages\s+følgende\s+ændring[^:]{0,80})\s*:\s*$",
    re.I,
)
RE_PLACEHOLDER_ID = re.compile(r"\w+_value_Could_Not_Be_Extracted_From_Explicatus")
RE_XML_ID_ATTR = re.compile(r'\sid="([^"]+)"')
RE_STK_ONLY_CHAR = re.compile(r"^Stk\.[\s\xa0]*(\d+)\.$")
RE_STK_EXP_NUM = re.compile(r"^Stk\.\s*(\d+)(?:\s*[-–—]\s*(\d+))?\.?$", re.I)
RE_STK_EXP_PAIR = re.compile(r"^Stk\.\s*(\d+)\s+og\s+(\d+)\.?$", re.I)
RE_STK_INLINE_RANGE_LABEL = re.compile(r"^Stk\.\s*1\s*[-–—]\s*(\d+)\.?$", re.I)

DEFECT_SEVERITY = {
    "A1": "high",
    "A2": "medium",
    "A3": "high",
    "A4": "low",
    "A5": "medium",
    "A6": "medium",
    "A7": "medium",
    "A8": "low",
}

DEFECT_NAMES = {
    "A1": "Section (§) header swallowed into preceding <Paragraf>",
    "A2": "Cross-reference split off into its own <Linea>",
    "A3": "Irregular <Paragraf> header in a §-structured document",
    "A4": "Converter placeholder id ('…_value_Could_Not_Be_Extracted_From_Explicatus')",
    "A5": "Duplicate section numbers within one document",
    "A6": "Irregular subsection (Stk.) numbering",
    "A7": "Subsection label ('Stk. N.') encoded as body text inside another <Stk>",
    "A8": "Non-unique @id attribute values within document",
}


def _unit_text(el: ET.Element) -> str:
    return "".join(t for t in el.itertext() if t.strip() or "\n" not in t)


def scan_xml_defects(xml_bytes: bytes, accn: str) -> list[dict]:
    """
    Scan a single Lex Dania XML document for defect classes A1–A8.
    Returns a deterministic list of defect dicts:
      {"accn", "class", "severity", "location", "detail"}
    """
    defects: list[dict] = []
    raw_text = xml_bytes.decode("utf-8", errors="replace")

    # A4: Converter placeholder ids
    ph_matches = RE_PLACEHOLDER_ID.findall(raw_text)
    if ph_matches:
        for val, cnt in sorted(Counter(ph_matches).items()):
            defects.append({
                "accn": accn,
                "class": "A4",
                "severity": DEFECT_SEVERITY["A4"],
                "location": "@id",
                "detail": f"placeholder id '{val}' ({cnt}x)",
            })

    # A8: Non-unique @id attributes
    id_counts = Counter(RE_XML_ID_ATTR.findall(raw_text))
    for id_val, cnt in sorted(id_counts.items()):
        if cnt > 1:
            defects.append({
                "accn": accn,
                "class": "A8",
                "severity": DEFECT_SEVERITY["A8"],
                "location": f"@id={id_val}",
                "detail": f"duplicate @id='{id_val}' ({cnt}x)",
            })

    try:
        root = ET.fromstring(xml_bytes)
    except ET.ParseError as exc:
        defects.append({
            "accn": accn,
            "class": "A3",
            "severity": "high",
            "location": "xml_root",
            "detail": f"XML parse error: {exc}",
        })
        return defects

    # Build full-tree parent map for content-stable A2 location keys
    full_parent_map = {c: p for p in root.iter() for c in p}

    def _stable_element_location(el: ET.Element) -> str:
        para_label = ""
        stk_label = ""
        sec_label = ""
        cur = el
        while cur in full_parent_map:
            cur = full_parent_map[cur]
            if cur.tag == "Stk" and not stk_label:
                se = cur.find("Explicatus")
                se_t = p8.norm_ws("".join(se.itertext())) if se is not None else ""
                if se_t:
                    stk_label = se_t
                else:
                    p_parent = full_parent_map.get(cur)
                    if p_parent is not None:
                        siblings = p_parent.findall("Stk")
                        try:
                            stk_idx = siblings.index(cur) + 1
                        except ValueError:
                            stk_idx = 1
                        stk_label = f"Stk. {stk_idx}"
                    else:
                        stk_label = "Stk. 1"
            elif cur.tag == "Paragraf" and not para_label:
                pe = cur.find("Explicatus")
                para_label = p8.norm_ws("".join(pe.itertext())) if pe is not None else "Paragraf"
            elif cur.tag in ("Indledning", "Ikraft", "Bilag", "Aendring", "Nota") and not sec_label:
                sec_label = cur.tag
        parts = [x for x in (sec_label, para_label, stk_label) if x]
        return " ".join(parts) if parts else "DokumentIndhold"

    # A2: Split cross-reference across consecutive <Linea> elements (content-stable location key!)
    for parent_el in root.iter():
        children = list(parent_el)
        for i in range(len(children) - 1):
            c1, c2 = children[i], children[i + 1]
            if c1.tag != "Linea" or c2.tag != "Linea":
                continue
            chars1 = c1.findall("Char")
            chars2 = c2.findall("Char")
            if not chars1 or len(chars2) != 1:
                continue
            last_ch1 = "".join(chars1[-1].itertext())
            only_ch2 = "".join(chars2[0].itertext())
            if RE_A2_PREV_END.search(last_ch1.strip()) and RE_A2_NEXT_LINE.match(only_ch2.strip()):
                defects.append({
                    "accn": accn,
                    "class": "A2",
                    "severity": DEFECT_SEVERITY["A2"],
                    "location": _stable_element_location(c1),
                    "detail": f"{p8.norm_ws(last_ch1)[-45:]} | {p8.norm_ws(only_ch2)}",
                })

    body = root.find("DokumentIndhold")
    if body is None:
        return defects

    parent_map = {c: p for p in body.iter() for c in p}

    def is_excluded(el: ET.Element) -> bool:
        cur = el
        while cur in parent_map:
            cur = parent_map[cur]
            if cur.tag in EXCLUDED_ANC:
                return True
        return False

    # Collect operative <Paragraf> elements (Pass 1: classify §-structured vs numbered-point docs)
    op_pars = [par for par in body.findall(".//Paragraf") if not is_excluded(par)]
    parsed_para_count = 0
    unparsed_headers: list[str] = []
    seen_para_keys: Counter = Counter()
    par_meta: list[tuple[ET.Element, str, list[str]]] = []

    for par in op_pars:
        exp = par.find("Explicatus")
        exp_txt = p8.norm_ws("".join(exp.itertext())) if exp is not None else ""
        keys = p8.expand_para_header(exp_txt)
        if keys:
            parsed_para_count += 1
            for k in keys:
                seen_para_keys[k] += 1
        else:
            unparsed_headers.append(exp_txt)
        par_meta.append((par, exp_txt, keys))

    is_section_structured = parsed_para_count > 0
    is_single_paragraf_doc = len(op_pars) == 1

    for par, exp_txt, para_keys in par_meta:
        stks = par.findall("Stk")

        # A6: Irregular Stk. numbering (only in §-structured docs; excludes numbered-point docs)
        if stks and is_section_structured:
            seq = []
            for idx, stk in enumerate(stks):
                se = stk.find("Explicatus")
                se_n = p8.norm_ws("".join(se.itertext())) if se is not None else ""
                if se_n.startswith("»"):
                    seq.append("Q")
                    continue
                if not se_n:
                    if idx == 0:
                        # Check for legitimate inline "(Udelades)" / "(Ophævet)" range in Stk[0],
                        # e.g., <Linea><Char>Stk. 1-4.</Char></Linea><Linea><Char>(Udelades)</Char></Linea>
                        first_lins = [
                            p8.norm_ws(_unit_text(l))
                            for l in stk.findall(".//Linea")[:2]
                            if not is_excluded(l)
                        ]
                        m_inl = RE_STK_INLINE_RANGE_LABEL.match(first_lins[0]) if first_lins else None
                        if m_inl and len(first_lins) >= 2 and re.match(
                            r"^\((?:Udelades|Ophævet|Udeladt|Bortfaldet)\)\.?$", first_lins[1], re.I
                        ):
                            seq.append((1, int(m_inl.group(1))))
                        else:
                            seq.append(1)
                    else:
                        seq.append("U")
                else:
                    m_s = RE_STK_EXP_NUM.match(se_n)
                    m_pair = RE_STK_EXP_PAIR.match(se_n) if not m_s else None
                    if m_s:
                        s1 = int(m_s.group(1))
                        s2 = int(m_s.group(2)) if m_s.group(2) else s1
                        seq.append(s1 if s1 == s2 else (s1, s2))
                    elif m_pair:
                        seq.append((int(m_pair.group(1)), int(m_pair.group(2))))
                    else:
                        seq.append(f"X:{se_n[:24]}")

            nums: list[int] = []
            flags: set[str] = set()
            for v in seq:
                if v == "U":
                    flags.add("unnumbered_nonfirst")
                elif v == "Q":
                    continue
                elif isinstance(v, str):
                    flags.add("unparsed_stk_exp")
                elif isinstance(v, tuple):
                    nums.extend(range(v[0], min(v[1], v[0] + 50) + 1))
                else:
                    nums.append(v)
            if nums:
                if len(set(nums)) != len(nums):
                    flags.add("dup")
                if nums != sorted(nums):
                    flags.add("out_of_order")
                if set(nums) != set(range(1, max(nums) + 1)) and "unnumbered_nonfirst" not in flags:
                    flags.add("gap")
                if seq and seq[0] not in (1, "Q") and not (isinstance(seq[0], tuple) and seq[0][0] == 1):
                    flags.add("first_not_1")
            if flags:
                defects.append({
                    "accn": accn,
                    "class": "A6",
                    "severity": DEFECT_SEVERITY["A6"],
                    "location": exp_txt or "Paragraf",
                    "detail": f"flags={','.join(sorted(flags))} seq={seq}",
                })

        # A1: Swallowed § header inside <Paragraf> <Linea>
        # Runs in §-structured docs AND single-<Paragraf> whole-act docs (e.g. A19200025830).
        if is_section_structured or is_single_paragraf_doc:
            para_key_set = set(para_keys)
            depth = 0
            for stk in stks:
                prev_ln = ""
                for lin in stk.findall(".//Linea"):
                    if is_excluded(lin):
                        continue
                    # Skip Explicatus and list items (<Indentatio>)
                    cur = lin
                    skip_lin = False
                    while cur in parent_map and cur is not stk:
                        cur = parent_map[cur]
                        if cur.tag in ("Explicatus", "Indentatio"):
                            skip_lin = True
                            break
                    if skip_lin:
                        continue
                    ln = p8.norm_ws(_unit_text(lin))
                    if depth == 0:
                        m_sw1 = RE_SW_START.match(ln)
                        if m_sw1:
                            sw_key = p8.norm_para_key(m_sw1.group(1), m_sw1.group(2))
                            # Exclude:
                            #  - first line of <Stk> (A3 missing Explicatus or repeated self-header)
                            #  - repeated self-header matching enclosing <Paragraf>
                            #  - A2 split cross-reference (prev_ln ends in jf./jfr./jf. dog.)
                            #  - quoted/amending statutory text (prev_ln ends in "lyder således:" etc.)
                            if (
                                prev_ln
                                and sw_key not in para_key_set
                                and not RE_A2_PREV_END.search(prev_ln)
                                and not RE_QUOTE_INTRO.search(prev_ln)
                            ):
                                defects.append({
                                    "accn": accn,
                                    "class": "A1",
                                    "severity": DEFECT_SEVERITY["A1"],
                                    "location": exp_txt or "Paragraf",
                                    "detail": f"swallowed line-start § {sw_key}: {ln[:90]}",
                                })
                        for m_sw2 in RE_SW_INLINE.finditer(ln):
                            if (
                                m_sw2.start() > 0
                                and m_sw2.group(1).lower() not in ABBR_STOP
                                and not RE_QUOTE_INTRO.search(ln[: m_sw2.start()])
                            ):
                                sw2_key = p8.norm_para_key(m_sw2.group(2), m_sw2.group(3))
                                defects.append({
                                    "accn": accn,
                                    "class": "A1",
                                    "severity": DEFECT_SEVERITY["A1"],
                                    "location": exp_txt or "Paragraf",
                                    "detail": f"swallowed inline § {sw2_key}: {ln[max(0, m_sw2.start()-20):m_sw2.end()+40]}",
                                })
                    depth = max(0, depth + ln.count("»") - ln.count("«"))
                    if ln:
                        prev_ln = ln

        # A7: Inline "Stk. N." encoded as body <Char> inside <Stk>
        for ch in par.iter("Char"):
            ct = p8.norm_ws("".join(ch.itertext()))
            if not RE_STK_ONLY_CHAR.match(ct):
                continue
            anc_tags = []
            cur = ch
            while cur in parent_map:
                cur = parent_map[cur]
                anc_tags.append(cur.tag)
            if "Explicatus" in anc_tags or EXCLUDED_ANC.intersection(anc_tags) or "Stk" not in anc_tags:
                continue
            defects.append({
                "accn": accn,
                "class": "A7",
                "severity": DEFECT_SEVERITY["A7"],
                "location": exp_txt or "Paragraf",
                "detail": f"inline body label '{ct}' inside <Stk>",
            })

    # A3: Irregular <Paragraf> header in a §-structured document
    if parsed_para_count > 0:
        for uh in unparsed_headers:
            defects.append({
                "accn": accn,
                "class": "A3",
                "severity": DEFECT_SEVERITY["A3"],
                "location": f"Explicatus='{uh[:30]}'",
                "detail": f"unparseable <Paragraf><Explicatus> in §-structured doc: '{uh[:50]}'",
            })

    # A5: Duplicate normalized section keys
    for pk, cnt in sorted(seen_para_keys.items()):
        if cnt > 1:
            defects.append({
                "accn": accn,
                "class": "A5",
                "severity": DEFECT_SEVERITY["A5"],
                "location": f"§ {pk}",
                "detail": f"duplicate section key '§ {pk}' ({cnt}x)",
            })

    return defects


def _defect_key(d: dict) -> tuple[str, str, str, str]:
    return (d["accn"], d["class"], d["location"], d["detail"])


# ---------------------------------------------------------------------------
# Structural Citation Checker (using Parser v8.3)
# ---------------------------------------------------------------------------

def _check_one_para(paras: dict[str, dict], para: str, stk: int) -> str | None:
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


def _sha256_bytes(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def _snapshot_entry_identity(
    f: dict, xml_dir: Path, html_fallback_dir: Path | None = None
) -> tuple[str, str, str]:
    """Compute verified content + metadata identity for a manifest entry.

    Reads the actual XML bytes (failing if missing or if manifest-declared sha256
    contradicts disk bytes), hashes any HTML fallback file, and hashes all
    parser-relevant metadata fields so cache reuse never misses changes.
    """
    xml_path = xml_dir / f["filename"]
    if not xml_path.exists():
        raise FileNotFoundError(f"Missing required snapshot XML for {f.get('accn')}: {xml_path}")
    raw_bytes = xml_path.read_bytes()
    actual_xml_sha = _sha256_bytes(raw_bytes)
    declared_sha = f.get("sha256")
    if declared_sha and declared_sha != actual_xml_sha:
        raise ValueError(
            f"Snapshot SHA-256 mismatch for {f.get('accn')} ({xml_path.name}): "
            f"manifest={declared_sha}, actual={actual_xml_sha}"
        )

    fb_sha = ""
    fb_name = f.get("html_fallback")
    if fb_name and html_fallback_dir is not None:
        fb_path = html_fallback_dir / fb_name
        if fb_path.exists():
            fb_sha = _sha256_bytes(fb_path.read_bytes())
        else:
            fb_sha = "MISSING:" + str(fb_name)

    meta_payload = json.dumps(
        {
            "filename": f.get("filename", ""),
            "title": f.get("title", ""),
            "popularTitle": f.get("popularTitle", "") or "",
            "shortName": f.get("shortName", "") or "",
            "documentTypeEliCode": f.get("documentTypeEliCode", "LOVH"),
            "ressortName": f.get("ressortName", "") or "",
            "retsinfoLink": f.get("retsinfoLink", "") or "",
            "has_xml_body": f.get("has_xml_body"),
            "html_fallback": fb_name or "",
        },
        sort_keys=True,
        ensure_ascii=False,
    ).encode("utf-8")
    meta_sha = _sha256_bytes(meta_payload)
    return (actual_xml_sha, fb_sha, meta_sha)


def _parse_single_manifest_entry(
    f: dict, xml_dir: Path, html_fallback_dir: Path | None = None
) -> dict:
    xml_path = xml_dir / f["filename"]
    if not xml_path.exists():
        raise FileNotFoundError(f"Missing required snapshot XML for {f.get('accn')}: {xml_path}")
    raw_bytes = xml_path.read_bytes()
    actual_sha = _sha256_bytes(raw_bytes)
    declared_sha = f.get("sha256")
    if declared_sha and declared_sha != actual_sha:
        raise ValueError(
            f"Snapshot SHA-256 mismatch for {f.get('accn')} ({xml_path.name}): "
            f"manifest={declared_sha}, actual={actual_sha}"
        )
    root = ET.fromstring(raw_bytes)
    meta_refs = p8.parse_meta_refs(root)

    if f.get("has_xml_body", b"<DokumentIndhold" in raw_bytes):
        paras, stk_texts, anomalies = p8.parse_xml_body(root)
        parse_mode = "xml"
    else:
        fb_name = f.get("html_fallback")
        if fb_name and html_fallback_dir and (html_fallback_dir / fb_name).exists():
            paras, stk_texts, anomalies, parse_mode = p8.parse_html_fallback(html_fallback_dir / fb_name)
        else:
            paras, stk_texts, anomalies, parse_mode = {}, [], ["missing_body"], "meta_only"

    indl_el = root.find(".//Indledning")
    indl_txt = p8.norm_ws(p8.text_without_nota(indl_el)) if indl_el is not None else ""
    has_staged, staged_excerpt = p8.detect_staged_entry_note(indl_txt)
    udel_paras = sorted([pk for pk, pi in paras.items() if pi.get("udelades")])
    terr = p8.detect_territory(f.get("title", ""), f.get("popularTitle", "") or "", indl_txt)

    return {
        "accn": f["accn"],
        "eli": f.get("retsinfoLink", ""),
        "docType": f.get("documentTypeEliCode", "LOVH"),
        "shortName": f.get("shortName", f["accn"]),
        "title": f.get("title", ""),
        "popularTitle": f.get("popularTitle", "") or "",
        "ressort": f.get("ressortName", "") or "",
        "sha256": f.get("sha256", hashlib.sha256(raw_bytes).hexdigest()),
        "parseMode": parse_mode,
        "territory": terr,
        "hasStagedEntryNote": has_staged,
        "stagedEntryNote": staged_excerpt,
        "hasUdelades": bool(udel_paras),
        "udeladesParas": udel_paras,
        "metaRefs": meta_refs,
        "paras": paras,
        "stkTexts": stk_texts,
        "indledning": indl_txt,
        "anomalies": anomalies,
    }


def _extract_faults_for_docs(
    raw_docs: list[dict],
    target_accns_to_eval: set[str] | None = None,
    return_ext_refs: bool = False,
) -> list[dict] | tuple[list[dict], list[dict]]:
    """Run Parser v8.3 citation extraction and structural fault checking on a corpus snapshot."""
    registry = p8.build_law_registry(raw_docs)
    by_accn = {d["accn"]: d for d in raw_docs}
    faults: list[dict] = []
    all_ext_refs: list[dict] = []

    for doc in raw_docs:
        if target_accns_to_eval is not None and doc["accn"] not in target_accns_to_eval:
            continue
        parent_law_accn: str | None = None
        indl_anord: set[str] = set()
        if doc["docType"] in ("BEKH", "BEKC", "BEKI", "ANDH", "ANDC", "ANDI") and doc["indledning"]:
            parent_law_accn, indl_anord, _ = p8.analyze_indledning_enabling_laws(
                doc["indledning"], registry, doc["accn"], doc["territory"]
            )

        int_refs, ext_refs, _ = p8.extract_citations_from_doc(
            doc["accn"],
            doc["stkTexts"],
            registry,
            doc_type=doc["docType"],
            parent_law_accn=parent_law_accn,
            source_territory=doc["territory"],
            indl_anordning_laws=indl_anord,
            doc_title=doc["title"],
        )
        if doc["docType"] in ("BEKH", "ANDH") and doc["indledning"] and "§" in doc["indledning"]:
            _, indl_ext, _ = p8.extract_citations_from_doc(
                doc["accn"],
                [{"para": "0", "stk": 0, "site": "Indledning (hjemmel)", "text": doc["indledning"]}],
                registry,
                doc_type=doc["docType"],
                parent_law_accn=parent_law_accn,
                source_territory=doc["territory"],
                indl_anordning_laws=indl_anord,
                doc_title=doc["title"],
            )
            ext_refs.extend(indl_ext)

        for r in int_refs:
            if r["isRange"]:
                continue
            rsn = _check_one_para(doc["paras"], r["targetPara"], r["targetStk"])
            if rsn:
                pinfo = doc["paras"].get(r["targetPara"], {})
                faults.append({
                    "layer": "Layer2_Internal",
                    "source_accn": doc["accn"],
                    "source_shortName": doc["shortName"],
                    "source_docType": doc["docType"],
                    "site": r["site"],
                    "target_accn": doc["accn"],
                    "target_shortName": doc["shortName"],
                    "target_para": r["targetPara"],
                    "target_stk": r["targetStk"],
                    "reason": rsn,
                    "snippet": r["snippet"],
                    "target_has_staged_entry_note": doc["hasStagedEntryNote"],
                    "target_is_udelades": bool(pinfo.get("udelades")),
                })

        for r in ext_refs:
            if r["isRange"]:
                continue
            if return_ext_refs:
                all_ext_refs.append({
                    "source_accn": doc["accn"],
                    "source_shortName": doc["shortName"],
                    "source_docType": doc["docType"],
                    "site": r["site"],
                    "target_accn": r["targetAccn"],
                    "target_para": r["targetPara"],
                    "target_stk": r["targetStk"],
                    "snippet": r["snippet"],
                })
            td = by_accn.get(r["targetAccn"])
            if not td or not td["paras"]:
                continue
            rsn = _check_one_para(td["paras"], r["targetPara"], r["targetStk"])
            if rsn:
                pinfo = td["paras"].get(r["targetPara"], {})
                faults.append({
                    "layer": "Layer2_External",
                    "source_accn": doc["accn"],
                    "source_shortName": doc["shortName"],
                    "source_docType": doc["docType"],
                    "site": r["site"],
                    "target_accn": td["accn"],
                    "target_shortName": td["shortName"],
                    "target_para": r["targetPara"],
                    "target_stk": r["targetStk"],
                    "reason": rsn,
                    "snippet": r["snippet"],
                    "target_has_staged_entry_note": td["hasStagedEntryNote"],
                    "target_is_udelades": bool(pinfo.get("udelades")),
                })

    if return_ext_refs:
        return faults, all_ext_refs
    return faults


def _fault_key(f: dict) -> tuple[str, str, str, str, str, int, str]:
    return (
        f["layer"],
        f["source_accn"],
        f["site"],
        f["target_accn"],
        f["target_para"],
        int(f["target_stk"]),
        f["reason"],
    )


# ---------------------------------------------------------------------------
# Incremental Snapshot Diff Engine
# ---------------------------------------------------------------------------

def compare_snapshots(
    baseline_manifest_path: Path,
    baseline_xml_dir: Path,
    new_manifest_path: Path,
    new_xml_dir: Path,
    baseline_html_dir: Path | None = None,
    new_html_dir: Path | None = None,
) -> dict:
    """
    Compare a new snapshot against a baseline snapshot and emit an alert report
    covering:
      - manifest delta (added / removed / modified / unchanged)
      - newly introduced Lex Dania XML defects (classes A1–A8)
      - newly introduced (and resolved) structural citation mismatches
    """
    t0 = time.time()
    base_manifest = json.loads(baseline_manifest_path.read_text(encoding="utf-8"))
    new_manifest = json.loads(new_manifest_path.read_text(encoding="utf-8"))

    base_files = {f["accn"]: f for f in base_manifest.get("files", [])}
    new_files = {f["accn"]: f for f in new_manifest.get("files", [])}

    added_accns = sorted(set(new_files.keys()) - set(base_files.keys()))
    removed_accns = sorted(set(base_files.keys()) - set(new_files.keys()))
    common_accns = sorted(set(base_files.keys()) & set(new_files.keys()))

    base_identities = {
        a: _snapshot_entry_identity(base_files[a], baseline_xml_dir, baseline_html_dir)
        for a in sorted(base_files.keys())
    }
    new_identities = {
        a: _snapshot_entry_identity(new_files[a], new_xml_dir, new_html_dir)
        for a in sorted(new_files.keys())
    }

    modified_accns: list[str] = []
    unchanged_accns: list[str] = []
    for a in common_accns:
        if base_identities[a] != new_identities[a]:
            modified_accns.append(a)
        else:
            unchanged_accns.append(a)

    changed_accns = set(added_accns) | set(modified_accns)
    removed_set = set(removed_accns)
    impacted_targets = set(added_accns) | set(modified_accns) | removed_set

    # 1. Incremental XML defect scan (A1–A8) on added, modified, and removed docs
    new_xml_defects: list[dict] = []
    resolved_xml_defects: list[dict] = []
    metadata_flag_alerts: list[dict] = []

    for accn in sorted(changed_accns):
        nf = new_files[accn]
        new_xp = new_xml_dir / nf["filename"]
        new_bytes = new_xp.read_bytes()
        n_defs = scan_xml_defects(new_bytes, accn)

        if accn in modified_accns:
            bf = base_files[accn]
            base_xp = baseline_xml_dir / bf["filename"]
            b_defs = scan_xml_defects(base_xp.read_bytes(), accn)
            b_keys = {_defect_key(d) for d in b_defs}
            n_keys = {_defect_key(d) for d in n_defs}
            for d in n_defs:
                if _defect_key(d) not in b_keys:
                    new_xml_defects.append(d)
            for d in b_defs:
                if _defect_key(d) not in n_keys:
                    resolved_xml_defects.append(d)
        else:
            new_xml_defects.extend(n_defs)

    # Consistent with resolved_faults: XML defects in removed documents are resolved
    for accn in removed_accns:
        bf = base_files[accn]
        base_xp = baseline_xml_dir / bf["filename"]
        resolved_xml_defects.extend(scan_xml_defects(base_xp.read_bytes(), accn))

    # 2. Structural citation diff (Parser v8.3)
    # Build full metadata + paragraph tables for baseline & new snapshots
    base_raw_docs: list[dict] = []
    for accn in sorted(base_files.keys()):
        base_raw_docs.append(_parse_single_manifest_entry(base_files[accn], baseline_xml_dir, baseline_html_dir))

    # Reuse unchanged parsed docs from baseline for speed ONLY when verified XML bytes,
    # HTML fallback bytes, and parser-relevant metadata are all identical!
    base_by_accn = {d["accn"]: d for d in base_raw_docs}
    new_raw_docs: list[dict] = []
    for accn in sorted(new_files.keys()):
        if accn in unchanged_accns and accn in base_by_accn:
            new_raw_docs.append(base_by_accn[accn])
        else:
            d = _parse_single_manifest_entry(new_files[accn], new_xml_dir, new_html_dir)
            new_raw_docs.append(d)
            if d["hasStagedEntryNote"] or d["hasUdelades"]:
                metadata_flag_alerts.append({
                    "accn": d["accn"],
                    "shortName": d["shortName"],
                    "hasStagedEntryNote": d["hasStagedEntryNote"],
                    "stagedEntryNote": d["stagedEntryNote"],
                    "hasUdelades": d["hasUdelades"],
                    "udeladesParas": d["udeladesParas"],
                })

    new_by_accn = {d["accn"]: d for d in new_raw_docs}

    # Determine which source documents need citation re-evaluation:
    # Whenever ANY document is added, modified, or removed, evaluate the full corpus so
    # newly broken refs (from modified/removed targets) and newly resolved/broken refs
    # (from newly added targets or title disambiguation shifts) are all detected!
    if impacted_targets:
        eval_base_set = None
        eval_new_set = None
    else:
        eval_base_set = set()
        eval_new_set = set()

    if base_raw_docs:
        base_faults, base_ext_refs = _extract_faults_for_docs(
            base_raw_docs, target_accns_to_eval=eval_base_set, return_ext_refs=True
        )
    else:
        base_faults, base_ext_refs = [], []

    if new_raw_docs:
        new_faults, new_ext_refs = _extract_faults_for_docs(
            new_raw_docs, target_accns_to_eval=eval_new_set, return_ext_refs=True
        )
    else:
        new_faults, new_ext_refs = [], []

    # Explicitly detect surviving documents whose external citations STILL target a REMOVED
    # statute in the new snapshot (and did NOT resolve to an active superseding replacement).
    # We probe the NEW source documents against (new_raw_docs + removed baseline docs) so that
    # if a source document was updated to delete the citation at the same time the target was
    # removed, we do NOT emit a false `target_removed` alert!
    new_resolved_ext_sites = {
        (r["source_accn"], r["site"], r["target_para"], int(r["target_stk"]))
        for r in new_ext_refs
        if r["target_accn"] in new_by_accn
    }
    target_removed_sites: set[tuple[str, str, str, str, int]] = set()
    if removed_set and new_raw_docs:
        removed_docs = [base_by_accn[a] for a in sorted(removed_set) if a in base_by_accn]
        surviving_sources_for_probe = {
            r["source_accn"]
            for r in base_ext_refs
            if r["target_accn"] in removed_set and r["source_accn"] in new_by_accn
        }
        if surviving_sources_for_probe:
            _, probe_ext_refs = _extract_faults_for_docs(
                new_raw_docs + removed_docs,
                target_accns_to_eval=surviving_sources_for_probe,
                return_ext_refs=True,
            )
            for r in probe_ext_refs:
                if r["target_accn"] not in removed_set:
                    continue
                if r["source_accn"] not in new_by_accn:
                    continue
                site_sig = (r["source_accn"], r["site"], r["target_para"], int(r["target_stk"]))
                if site_sig in new_resolved_ext_sites:
                    continue
                tgt_short = base_by_accn[r["target_accn"]]["shortName"] if r["target_accn"] in base_by_accn else r["target_accn"]
                new_faults.append({
                    "layer": "Layer2_External",
                    "source_accn": r["source_accn"],
                    "source_shortName": r["source_shortName"],
                    "source_docType": r["source_docType"],
                    "site": r["site"],
                    "target_accn": r["target_accn"],
                    "target_shortName": tgt_short,
                    "target_para": r["target_para"],
                    "target_stk": r["target_stk"],
                    "reason": "target_removed",
                    "snippet": r["snippet"],
                    "target_has_staged_entry_note": False,
                    "target_is_udelades": False,
                })
                target_removed_sites.add(
                    (r["source_accn"], r["site"], r["target_accn"], r["target_para"], int(r["target_stk"]))
                )

    base_fkeys = {_fault_key(f) for f in base_faults}
    new_fkeys = {_fault_key(f) for f in new_faults}

    added_faults = [f for f in new_faults if _fault_key(f) not in base_fkeys]
    # Do NOT falsely report pre-existing faults targeting a removed statute as "resolved"
    # when the citing document still exists and now carries a target_removed alert!
    resolved_faults = [
        f for f in base_faults
        if _fault_key(f) not in new_fkeys
        and (f["source_accn"], f["site"], f["target_accn"], f["target_para"], int(f["target_stk"]))
        not in target_removed_sites
    ]

    new_internal_faults = [f for f in added_faults if f["layer"] == "Layer2_Internal"]
    new_hjemmel_faults = [
        f for f in added_faults if f["layer"] == "Layer2_External" and f["site"] == "Indledning (hjemmel)"
    ]
    new_external_body_faults = [
        f for f in added_faults if f["layer"] == "Layer2_External" and f["site"] != "Indledning (hjemmel)"
    ]
    new_target_removed_faults = [f for f in added_faults if f["reason"] == "target_removed"]

    defect_counts_by_class = dict(Counter(d["class"] for d in new_xml_defects))
    elapsed = round(time.time() - t0, 3)

    report = {
        "generated_utc": datetime.now(timezone.utc).isoformat(),
        "parser_version": p8.PARSER_VERSION,
        "elapsed_seconds": elapsed,
        "baseline_manifest": str(baseline_manifest_path),
        "new_manifest": str(new_manifest_path),
        "manifest_diff": {
            "baseline_count": len(base_files),
            "new_count": len(new_files),
            "added_count": len(added_accns),
            "removed_count": len(removed_accns),
            "modified_count": len(modified_accns),
            "unchanged_count": len(unchanged_accns),
            "added_accns": added_accns,
            "removed_accns": removed_accns,
            "modified_accns": modified_accns,
        },
        "xml_defects_diff": {
            "new_total": len(new_xml_defects),
            "resolved_total": len(resolved_xml_defects),
            "new_by_class": defect_counts_by_class,
            "new_defects": new_xml_defects,
            "resolved_defects": resolved_xml_defects,
        },
        "citation_faults_diff": {
            "new_total": len(added_faults),
            "resolved_total": len(resolved_faults),
            "new_internal_count": len(new_internal_faults),
            "new_external_body_count": len(new_external_body_faults),
            "new_hjemmel_count": len(new_hjemmel_faults),
            "new_target_removed_count": len(new_target_removed_faults),
            "new_internal_faults": new_internal_faults,
            "new_external_body_faults": new_external_body_faults,
            "new_hjemmel_faults": new_hjemmel_faults,
            "new_target_removed_faults": new_target_removed_faults,
            "resolved_faults": resolved_faults,
        },
        "metadata_flags_on_changed_docs": metadata_flag_alerts,
    }
    return report


def render_markdown_alert(report: dict) -> str:
    md_lines = [
        "# Weekly Danish Law Monitor — Incremental Alert Report",
        "",
        f"- **Generated (UTC):** `{report['generated_utc']}`",
        f"- **Parser Version:** `{report['parser_version']}`",
        f"- **Baseline:** `{report['baseline_manifest']}`",
        f"- **New Snapshot:** `{report['new_manifest']}`",
        f"- **Elapsed:** `{report['elapsed_seconds']} s`",
        "",
        "## 1. Corpus Manifest Delta",
        "",
        "| Metric | Count |",
        "|---|---:|",
        f"| Baseline documents | {report['manifest_diff']['baseline_count']} |",
        f"| New snapshot documents | {report['manifest_diff']['new_count']} |",
        f"| Added instruments | **{report['manifest_diff']['added_count']}** |",
        f"| Modified instruments (SHA-256 changed) | **{report['manifest_diff']['modified_count']}** |",
        f"| Removed / superseded instruments | **{report['manifest_diff']['removed_count']}** |",
        f"| Unchanged instruments | {report['manifest_diff']['unchanged_count']} |",
        "",
        "## 2. New Lex Dania XML Defects (Classes A1–A8)",
        "",
        f"New XML defects detected: **{report['xml_defects_diff']['new_total']}** "
        f"(resolved: {report['xml_defects_diff']['resolved_total']}).",
        "",
    ]

    if report["xml_defects_diff"]["new_defects"]:
        md_lines.extend([
            "| Class | Severity | Accn | Location | Detail |",
            "|---|---|---|---|---|",
        ])
        for d in report["xml_defects_diff"]["new_defects"]:
            det = d["detail"].replace("|", "\\|")
            md_lines.append(f"| `{d['class']}` | {d['severity']} | `{d['accn']}` | `{d['location']}` | {det} |")
        md_lines.append("")
    else:
        md_lines.append("_No new A1–A8 XML defects detected._\n")

    cf = report["citation_faults_diff"]
    md_lines.extend([
        f"## 3. New Structural Citation Mismatches (Parser {report['parser_version']})",
        "",
        f"- New internal faults: **{cf['new_internal_count']}**",
        f"- New external body faults: **{cf['new_external_body_count']}**",
        f"- New `BEKH`/`ANDH` enabling-authority (*hjemmel*) faults: **{cf['new_hjemmel_count']}**",
        f"- Of which `target_removed` (cited statute removed from catalog): **{cf.get('new_target_removed_count', 0)}**",
        f"- Resolved faults: **{cf['resolved_total']}**",
        "",
    ])

    all_new_faults = (
        cf["new_hjemmel_faults"] + cf["new_internal_faults"] + cf["new_external_body_faults"]
    )
    if all_new_faults:
        md_lines.extend([
            "| Layer | Reason | Source | Site | Target | Cited | Flags |",
            "|---|---|---|---|---|---|---|",
        ])
        for f in all_new_faults:
            stk_s = f", stk. {f['target_stk']}" if int(f["target_stk"] or 0) > 0 else ""
            flags = []
            if f.get("target_has_staged_entry_note"):
                flags.append("STAGED_ENTRY")
            if f.get("target_is_udelades"):
                flags.append("UDELADES")
            flag_str = ", ".join(flags) if flags else "—"
            md_lines.append(
                f"| `{f['layer']}` | `{f['reason']}` | `{f['source_accn']}` ({f['source_shortName']}) "
                f"| `{f['site']}` | `{f['target_accn']}` | `§ {f['target_para']}{stk_s}` | {flag_str} |"
            )
        md_lines.append("")
    else:
        md_lines.append("_No new structural citation mismatches detected._\n")

    if report["metadata_flags_on_changed_docs"]:
        md_lines.extend([
            "## 4. Staged-Entry & `(Udelades)` Metadata Flags on Changed Documents",
            "",
        ])
        for m in report["metadata_flags_on_changed_docs"]:
            tags = []
            if m["hasStagedEntryNote"]:
                tags.append("`hasStagedEntryNote=true`")
            if m["hasUdelades"]:
                tags.append(f"`hasUdelades=true` ({len(m['udeladesParas'])} §)")
            md_lines.append(f"- `{m['accn']}` ({m['shortName']}): {', '.join(tags)}")
            if m["stagedEntryNote"]:
                md_lines.append(f"  - Note: _{m['stagedEntryNote']}_")
        md_lines.append("")

    return "\n".join(md_lines)


def fetch_xml_respectfully(
    eli_link: str,
    out_path: Path,
    delay_sec: float = 0.6,
    max_retries: int = 3,
    base_backoff_sec: float = 1.0,
    max_backoff_sec: float = 30.0,
    sleep_fn=time.sleep,
) -> bytes:
    """Sequential polite fetch helper for live Retsinformation updates (>= 0.5 s delay)
    with bounded exponential backoff on HTTP 429 and 5xx responses."""
    if delay_sec < 0.5:
        delay_sec = 0.5
    url = f"https://www.retsinformation.dk{eli_link}/xml" if eli_link.startswith("/") else eli_link
    req = urllib.request.Request(url, headers={"User-Agent": USER_AGENT})
    last_exc: Exception | None = None
    for attempt in range(max_retries + 1):
        sleep_fn(delay_sec if attempt == 0 else min(max_backoff_sec, base_backoff_sec * (2 ** (attempt - 1))))
        try:
            with urllib.request.urlopen(req, timeout=30) as resp:
                data = resp.read()
            out_path.parent.mkdir(parents=True, exist_ok=True)
            out_path.write_bytes(data)
            return data
        except urllib.error.HTTPError as exc:
            last_exc = exc
            if exc.code in (429, 500, 502, 503, 504) and attempt < max_retries:
                continue
            raise
    assert last_exc is not None
    raise last_exc


def main() -> None:
    ap = argparse.ArgumentParser(description="Incremental Danish Law Weekly Monitor")
    ap.add_argument("--baseline-manifest", type=Path, default=DEFAULT_BASELINE_MANIFEST)
    ap.add_argument("--baseline-xml-dir", type=Path, default=DEFAULT_BASELINE_XML_DIR)
    ap.add_argument("--baseline-html-dir", type=Path, default=DEFAULT_BASELINE_HTML_DIR)
    ap.add_argument("--new-manifest", type=Path, required=True)
    ap.add_argument("--new-xml-dir", type=Path, required=True)
    ap.add_argument("--new-html-dir", type=Path, default=DEFAULT_BASELINE_HTML_DIR)
    ap.add_argument(
        "--live-check",
        action="store_true",
        help="Sequentially fetch missing XML files listed in --new-manifest from retsinformation.dk (>= 0.5 s delay).",
    )
    ap.add_argument("--live-delay", type=float, default=0.6, help="Delay in seconds between live fetches (>= 0.5).")
    ap.add_argument("--out-json", type=Path, default=HERE / "weekly_alert_report.json")
    ap.add_argument("--out-md", type=Path, default=HERE / "weekly_alert_report.md")
    args = ap.parse_args()

    if args.live_check:
        new_manifest = json.loads(args.new_manifest.read_text(encoding="utf-8"))
        fetched = 0
        for entry in new_manifest.get("files", []):
            xml_path = args.new_xml_dir / entry["filename"]
            if not xml_path.exists() and entry.get("retsinfoLink"):
                fetch_xml_respectfully(entry["retsinfoLink"], xml_path, delay_sec=max(0.5, args.live_delay))
                fetched += 1
        print(f"[monitor] --live-check fetched {fetched} missing XML file(s) respectfully.")

    report = compare_snapshots(
        baseline_manifest_path=args.baseline_manifest,
        baseline_xml_dir=args.baseline_xml_dir,
        new_manifest_path=args.new_manifest,
        new_xml_dir=args.new_xml_dir,
        baseline_html_dir=args.baseline_html_dir,
        new_html_dir=args.new_html_dir,
    )
    args.out_json.parent.mkdir(parents=True, exist_ok=True)
    args.out_json.write_text(json.dumps(report, ensure_ascii=False, indent=2), encoding="utf-8")
    md = render_markdown_alert(report)
    args.out_md.parent.mkdir(parents=True, exist_ok=True)
    args.out_md.write_text(md, encoding="utf-8")
    print(
        f"[monitor] Done in {report['elapsed_seconds']}s: "
        f"+{report['manifest_diff']['added_count']} added, "
        f"~{report['manifest_diff']['modified_count']} modified, "
        f"-{report['manifest_diff']['removed_count']} removed | "
        f"new_xml_defects={report['xml_defects_diff']['new_total']} | "
        f"new_citation_faults={report['citation_faults_diff']['new_total']}"
    )


if __name__ == "__main__":
    main()
