#!/usr/bin/env python3
"""
Track 9 — Kernel-Proved Structural Enabling-Clause (`Hjemmel`) Audit for Penal Executive Orders.

Reads from `data/` (read-only) and `results/v2/realm_partition_map.json` (Track 8's
canonical kernel-verified DK/GL/FO partition) via portable `v2_tools/common.py` paths.
Writes outputs to `results/v2/hjemmelskontrol_*.json` and generates the isolated Core
Lean 4 workspace `DkHjemmel/` (v4.33.1, zero Mathlib, zero sorry, zero native_decide).

Strict separation of evidence layers:
  - Layer 1 (Official XML / Retsinformation metadata & structure):
      * Document catalog & dates (manifest_tier2.json, parsed_tier2.json)
      * Track 8 kernel-verified realm partition (DK / GL / FO)
      * Official <Meta> <Ref_Accn REFid="concerns_*"> and <Ref_Accn REFid="change_*"> relations
      * Official target statute paragraph tables (paras: status, maxStk, repealedStks)
        supplemented locally (in-memory) with alphanumeric repealed §§ ranges from raw XML
  - Layer 2 (Deterministic statutory hjemmel & penal-provision parser):
      * Penal provision detector ('straffes med bøde/fængsel', etc.) across all 8,446 BEKHs
      * Explicit enabling-chain extractor for 'I medfør af' / 'I henhold til' preambles
        (supporting full Danish alphabet a-z, æ, ø, å and expanding §§ X-Y ranges with
        preserved stk. qualifiers against target Act structure)
      * Explicit statutory § reference extractor inside penal provisions
      * Automated exclusion of:
          1. Post-corpus amendment skew ('som ændret ved' newer than corpus target)
          2. Successor-act replacements (both LOVH and consolidated successor LBKH + carve-outs)
          3. Deferred-commencement consolidation skew ('er ikke indarbejdet i denne lovbekendtgørelse')
          4. Explicit transitional savings clauses ('forbliver i kraft', same-Act & cross-Act)
             and explicit stk. renumberings ('bliver (til) stk.' / 'er blevet (til) stk.')
      * Target-paragraph penal-delegation text audit ('fastsættes straf' / 'bøde' / 'fængsel')
      * Unconsolidated amending-BEK ('change_*') provenance and explicit
        `is_nonpenal_admin_stk_shift` labeling surfaced on every record
  - Lean 4 Kernel Layer (`DkHjemmel/`):
      * Uses hardened `DkHjemmel/Basic.lean` (closed `ParaStatus`, strict `targetAccn`
        verification, sorted BST soundness & negative completeness) to kernel-prove every
        cleaned structural mismatch (`missing_para`, `repealed_para`, `repealed_stk`,
        `stk_out_of_range`).
      * Epistemic boundary: proves structural mismatch against the target consolidation's
        parsed paragraph tree — does NOT adjudicate judicial *ultra vires* invalidity.
"""
from __future__ import annotations

import argparse
import html as html_lib
import json
import re
import sys
import xml.etree.ElementTree as ET
from collections import Counter, defaultdict
from datetime import date
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))
import common  # noqa: E402

REPO_ROOT = common.REPO_ROOT
DATA_DIR = common.DATA_DIR
XML_DIR = common.XML_CACHE_DIR
HTML_FB_DIR = common.HTML_FALLBACK_DIR
MANIFEST_PATH = common.MANIFEST_TIER2_PATH
PARSED_PATH = common.PARSED_TIER2_PATH

OUT_DIR = common.RESULTS_V2_DIR
AUDIT_JSON_PATH = OUT_DIR / "hjemmelskontrol_audit_results.json"
SPOT_CHECK_JSON_PATH = OUT_DIR / "hjemmelskontrol_spot_check_20.json"
LEAN_DIR = REPO_ROOT / "DkHjemmel"

# ---------------------------------------------------------------------------
# Text & date normalization helpers
# ---------------------------------------------------------------------------

RE_WS = re.compile(r"\s+")
RE_INVISIBLE = re.compile(r"[\u200b\u200c\u200d\ufeff\u00ad]")

DK_MONTHS = {
    "januar": 1, "februar": 2, "marts": 3, "april": 4,
    "maj": 5, "juni": 6, "juli": 7, "august": 8,
    "september": 9, "oktober": 10, "november": 11, "december": 12,
}

DK_ALPHA = "abcdefghijklmnopqrstuvwxyzæøå"


def para_order_key(p: str) -> tuple[int, int] | None:
    """Total order key for Danish statutory paragraph numbers including æ/ø/å."""
    m = re.match(r"^(\d+)(?:\s+([a-zæøå]))?$", (p or "").strip().lower())
    if not m:
        return None
    n = int(m.group(1))
    lt = m.group(2)
    return (n, 0 if lt is None else DK_ALPHA.index(lt) + 1)


def norm_ws(s: str) -> str:
    s = RE_INVISIBLE.sub("", s)
    return RE_WS.sub(" ", s.replace("\xa0", " ")).strip()


def norm_para_key(num: str, letter: str | None = None) -> str:
    n = str(int(num))
    if letter and letter.strip():
        return f"{n} {letter.strip().lower()}"
    return n


def parse_shortname_date(short_name: str) -> date | None:
    m = re.search(r"\baf\s+(\d{1,2})/(\d{1,2})/(\d{4})\b", short_name or "")
    if not m:
        return None
    try:
        return date(int(m.group(3)), int(m.group(2)), int(m.group(1)))
    except ValueError:
        return None


def parse_dk_date(day_s: str, month_s: str, year_s: str) -> date | None:
    mo = DK_MONTHS.get(month_s.lower().strip().rstrip("."))
    if not mo:
        return None
    try:
        return date(int(year_s), mo, int(day_s))
    except ValueError:
        return None


def text_without_nota(el: ET.Element) -> str:
    parts: list[str] = []
    if el.tag == "Nota":
        return ""
    if el.text:
        parts.append(el.text)
    for ch in el:
        if ch.tag != "Nota":
            parts.append(text_without_nota(ch))
        if ch.tail:
            parts.append(ch.tail)
    return "".join(parts)


# ---------------------------------------------------------------------------
# Law name registry (mirrors parse_xml.py + extra aliases & strict territory guard)
# ---------------------------------------------------------------------------

def norm_title(s: str) -> str:
    s = norm_ws(s).lower()
    s = re.sub(r"\(\*\s*\d+\)", "", s)
    s = re.sub(r"\s*\([^)]*\)\s*$", "", s)
    s = re.sub(r"[.,;:]+$", "", s)
    return norm_ws(s)


def build_law_registry(docs: list[dict], realm_map: dict[str, str] | None = None) -> dict:
    candidates: dict[str, list[dict]] = defaultdict(list)

    def add_key(key: str, doc: dict) -> None:
        k = norm_title(key)
        if len(k) < 4:
            return
        candidates[k].append(doc)

    # Index primary statutory instruments (LOVH, LBKH, DSKH, ANDH) separately from BEKH
    primary_types = {"LOVH", "LBKH", "DSKH", "ANDH"}

    for doc in docs:
        if doc["docType"] not in primary_types:
            continue
        pop = (doc.get("popularTitle") or "").strip()
        title = (doc.get("title") or "").strip()
        if pop:
            add_key(pop, doc)
            for part in re.split(r"[;/]", pop):
                if len(part.strip()) >= 5:
                    add_key(part.strip(), doc)

        t_norm = norm_title(title)
        for prefix in ("bekendtgørelse af ", "lovbekendtgørelse af "):
            if t_norm.startswith(prefix):
                base = t_norm[len(prefix):].strip()
                add_key(base, doc)
                for suf in (" m.v", " m.m", " m.v.", " m.m."):
                    if base.endswith(suf):
                        add_key(base[:-len(suf)].strip(), doc)
                break
        else:
            if t_norm.startswith(("lov om ", "danmarks riges grundlov", "anordning om ")):
                add_key(t_norm, doc)
                for suf in (" m.v", " m.m", " m.v.", " m.m."):
                    if t_norm.endswith(suf):
                        add_key(t_norm[:-len(suf)].strip(), doc)

    resolved: dict[str, str | None] = {}
    for k, doc_list in candidates.items():
        uniq = {d["accn"]: d for d in doc_list}
        if len(uniq) == 1:
            resolved[k] = next(iter(uniq.keys()))
            continue

        if "grønland" not in k and "færø" not in k:
            if realm_map is not None:
                mainland = [d for d in uniq.values() if realm_map.get(d["accn"]) == "DK"]
            else:
                mainland = [
                    d for d in uniq.values()
                    if "grønland" not in (d["title"] + " " + d["popularTitle"]).lower()
                    and "færø" not in (d["title"] + " " + d["popularTitle"]).lower()
                ]
            if len(mainland) == 1:
                resolved[k] = mainland[0]["accn"]
                continue
            if len(mainland) > 1:
                uniq = {d["accn"]: d for d in mainland}

        consolidated = [d for d in uniq.values() if d["docType"] in ("LBKH", "DSKH")]
        if len(consolidated) == 1:
            resolved[k] = consolidated[0]["accn"]
            continue

        # If multiple versions exist (rare), do NOT guess; keep None (ambiguous)
        resolved[k] = None

    by_num_year: dict[tuple[str, int, int], str | None] = {}
    num_year_cands: dict[tuple[str, int, int], list[str]] = defaultdict(list)
    for doc in docs:
        sn = doc.get("shortName", "")
        m = re.match(r"^(LOV|LBK|BEK|AND)\s+nr\s+(\d+)\s+af\s+\d+/\d+/(\d{4})", sn, re.I)
        if m:
            num_year_cands[(m.group(1).upper(), int(m.group(2)), int(m.group(3)))].append(doc["accn"])
    for key, accns in num_year_cands.items():
        u = set(accns)
        by_num_year[key] = next(iter(u)) if len(u) == 1 else None

    return {"by_name": resolved, "by_num_year": by_num_year}


LAW_ALIASES = {
    "borgerlig straffelov": "straffeloven",
    "danmarks riges grundlov": "grundloven",
    "lov om rettens pleje": "retsplejeloven",
    "lov om offentlighed i forvaltningen": "offentlighedsloven",
    "lov om social service": "serviceloven",
    "lov om fuldbyrdelse af straf": "straffuldbyrdelsesloven",
    "lov om fuldbyrdelse af straf m.v": "straffuldbyrdelsesloven",
    "lov om merværdiafgift": "momsloven",
    "lov om arbejdsmiljø": "arbejdsmiljøloven",
    "lov om aktiv socialpolitik": "aktivloven",
    "lov om sygedagpenge": "sygedagpengeloven",
    "lov om social pension": "pensionsloven",
    "lov om leje": "lejeloven",
    "lov om aktie- og anpartsselskaber": "selskabsloven",
    "lov om luftfart": "luftfartsloven",
    "lov om færdsel": "færdselsloven",
    "lov om miljøbeskyttelse": "miljøbeskyttelsesloven",
    "lov om naturbeskyttelse": "naturbeskyttelsesloven",
    "lov om planlægning": "planloven",
    "lov om fødevarer": "fødevareloven",
    "lov om hold af dyr": "lov om hold af dyr",
    "lov om fiskeri og fiskeopdræt": "fiskeriloven",
    "lov om sikkerhed til søs": "lov om sikkerhed til søs",
    "lov om beskyttelse af havmiljøet": "havmiljøloven",
    "lov om kemiske stoffer og produkter": "lov om kemikalier",
    "lov om dyrevelfærd": "dyrevelfærdsloven",
    "lov om postbefordring": "postloven",
    "lov om jernbane": "jernbaneloven",
    "lov om offentlige veje": "vejloven",
    "lov om kystbeskyttelse": "kystbeskyttelsesloven",
    "lov om vandforsyning": "vandforsyningsloven",
    "lov om råstoffer": "råstofloven",
    "lov om jagt og vildtforvaltning": "jagt- og vildtforvaltningsloven",
    "lov om skove": "skovloven",
    "lov om landbrugsejendomme": "landbrugsloven",
    "lov om husdyrbrug og anvendelse af gødning": "husdyrbrugloven",
    "lov om jordbrugets anvendelse af gødning og om næringsstofreducerende tiltag": "gødskningsloven",
    "lov om varmeforsyning": "varmeforsyningsloven",
    "lov om naturgasforsyning": "lov om gasforsyning",
    "lov om forebyggende foranstaltninger mod hvidvask og finansiering af terrorisme": "hvidvaskloven",
    "lov om betalinger": "betalingsloven",
    "lov om kapitalmarkeder": "kapitalmarkedsloven",
    "lov om forvaltere af alternative investeringsfonde": "faif-loven",
    "lov om værdipapirhandel": "kapitalmarkedsloven",
}


def resolve_law_phrase(phrase: str, registry: dict, cited_kind_num_yr: tuple[str, int, int] | None = None) -> tuple[str | None, str]:
    """
    Resolve a Danish enabling-law phrase to a valid corpus accession number.
    Returns (accn_or_None, resolution_method).
    Never matches a Greenland/Faroe phrase to a mainland statute.
    """
    p_raw = norm_title(phrase)
    # Strip leading "lov nr. X af D. month YYYY om " -> also try "lov om ..."
    p_lov_om = None
    m_lov_nr = re.match(
        r"^lov\s+(?:nr\.?\s*(\d+)\s+)?af\s+\d+\.?\s*[a-zæøå]+\.?\s+(\d{4})\s+(om\s+.+)$",
        p_raw,
        re.I,
    )
    if m_lov_nr:
        p_lov_om = "lov " + m_lov_nr.group(3).strip()

    # 1. Exact (kind, num, year) if directly in corpus
    if cited_kind_num_yr and cited_kind_num_yr in registry["by_num_year"]:
        accn = registry["by_num_year"][cited_kind_num_yr]
        if accn:
            return accn, "exact_num_year"

    # Also check embedded "lov nr. N af ... YYYY" in phrase itself
    m_ny = re.match(r"^(lovbekendtgørelse|lov)\s+nr\.?\s*(\d+)\s+af\s+\d+\.?\s*[a-zæøå]+\.?\s+(\d{4})", p_raw)
    if m_ny:
        kmap = {"lov": "LOV", "lovbekendtgørelse": "LBK"}
        key = (kmap[m_ny.group(1)], int(m_ny.group(2)), int(m_ny.group(3)))
        if registry["by_num_year"].get(key):
            return registry["by_num_year"][key], "exact_num_year"

    # 2. Title / popular-title lookup
    cands = [p_raw]
    if p_lov_om:
        cands.append(p_lov_om)

    by_name = registry["by_name"]
    for cand in cands:
        p = cand
        if p.endswith("lovens"):
            p = p[:-1]
        elif p.endswith("lovs"):
            p = p[:-1]

        if p in by_name and by_name[p] is not None:
            return by_name[p], "title_exact"

        for suf in (" m.v", " m.m", " m.v.", " m.m.", " m.fl", " m.fl."):
            if p.endswith(suf):
                p2 = p[:-len(suf)].strip()
                if p2 in by_name and by_name[p2] is not None:
                    return by_name[p2], "title_no_mv"
                if p2 in LAW_ALIASES and by_name.get(LAW_ALIASES[p2]):
                    return by_name[LAW_ALIASES[p2]], "title_alias"

        for suf in (" m.v", " m.m"):
            if (p + suf) in by_name and by_name[p + suf] is not None:
                return by_name[p + suf], "title_plus_mv"

        if p in LAW_ALIASES and by_name.get(LAW_ALIASES[p]):
            return by_name[LAW_ALIASES[p]], "title_alias"

    return None, "unresolved"


# ---------------------------------------------------------------------------
# Paragraph & Stk citation sub-parser (handles Danish "stk 7", "§ 4 D", ranges)
# ---------------------------------------------------------------------------

PARA_LETTER = r"(?:[a-zæøåA-ZÆØÅ](?![a-zæøåA-ZÆØÅ])|\s+(?:[a-hj-zæøåA-ZÆØÅ]|i(?!\s+[a-zæøåA-ZÆØÅ0-9]))(?![a-zæøåA-ZÆØÅ]))"
PARA_NUM = rf"\d+(?!\d|\s*\))(?:{PARA_LETTER})?"

# Accept both "stk. 7" and rare typo "stk 7" (observed in B20260058105!)
STK_KW = r"stk\.?"
STK_NUM = (
    r"\d+(?!\d|\s*\)|\s*\.\s*(?:pkt|punktum|led|og|eller|[-–—])"
    r"|\s+(?:[a-hj-zæøåA-ZÆØÅ]|i(?!\s+[a-zæøåA-ZÆØÅ0-9]))(?![a-zæøå])"
    r"|\s*,\s*stk\b)"
)
STK_ITEM = rf"{STK_NUM}(?:\s*[-–—]\s*{STK_NUM})?"
STK_SPEC = (
    rf"(?:,\s*{STK_KW}\s*{STK_ITEM}"
    rf"(?:(?:\s*,\s*(?:{STK_KW}\s*)?|\s+(?:og|eller)\s+(?:{STK_KW}\s*)?){STK_ITEM})*)*"
)
EXTRA_SUB = (
    r"(?:,\s*(?:"
    r"nr\.?\s*\d+(?:\s*(?:[-–—]|og|eller|,)\s*\d+)*|"
    r"litra\s+[a-z](?![a-zæøå])(?:\s*(?:[-–—]|og|eller|,)\s*(?:litra\s+)?(?:[a-hj-z]|i(?!\s+(?:lov|bekendtgørelse|denne|anordning|samme|forordning|direktiv|kapitel|afsnit|bilag|medfør|henhold)\b))(?![a-zæøå]))*|"
    r"\d+\.\s*(?:(?:[-–—]|og|eller)\s*\d+\.\s*)*(?:pkt\.?|punktum|led)|"
    r"(?:sidste|første|andet|tredje)\s*(?:pkt\.?|punktum|led)"
    r"))*"
)


def parse_stk_block(stk_block: str) -> list[int]:
    if not stk_block or "stk" not in stk_block.lower():
        return [0]
    nums: list[int] = []
    cleaned = re.sub(r"stk\.?\s*", "", stk_block, flags=re.I)
    for part in re.split(r"\s*(?:,|og|eller)\s*", cleaned):
        part = part.strip()
        if not part:
            continue
        m_r = re.match(r"^(\d+)\s*[-–—]\s*(\d+)$", part)
        if m_r:
            a, b = int(m_r.group(1)), int(m_r.group(2))
            if a <= b <= a + 25:
                nums.extend(range(a, b + 1))
            else:
                nums.extend([a, b])
        elif part.isdigit():
            nums.append(int(part))
    return sorted(set(nums)) or [0]


def parse_para_list_detailed(span: str) -> list[dict]:
    """
    Parse a §/§§ list span into detailed dicts:
      [{"para": p1, "stk": s, "is_range": bool, "range_end": p2_or_None}, ...]
    Preserves BOTH paragraph ranges (`§§ 2-5` -> para="2", range_end="5") AND any
    associated `stk.` qualifiers (`§§ 2-5, stk. 2` -> stk=2 on the range), so downstream
    checks expand every interior paragraph against target Act structure.
    """
    # Strip trailing nr./litra/pkt./led sub-clauses cleanly
    clean = re.sub(
        r",\s*(?:"
        r"nr\.?\s*\d+(?:\s*(?:[-–—]|og|eller|,)\s*\d+)*|"
        r"litra\s+[a-z](?![a-zæøå])(?:\s*(?:[-–—]|og|eller|,)\s*(?:litra\s+)?(?:[a-hj-z]|i(?!\s+(?:lov|bekendtgørelse|denne|anordning|samme|forordning|direktiv|kapitel|afsnit|bilag|medfør|henhold)\b))(?![a-zæøå]))*|"
        r"\d+\.\s*(?:(?:[-–—]|og|eller)\s*\d+\.\s*)*(?:pkt\.?|punktum|led)|"
        r"(?:sidste|første|andet|tredje)\s*(?:pkt\.?|punktum|led)"
        r")",
        "",
        span,
        flags=re.I,
    )
    # Remove parenthetical notes like "(...)" or "jfr. dog ..."
    clean = re.sub(r"\([^)]{0,80}\)", " ", clean)

    results: list[dict] = []
    # Find each §/§§ block
    pos = 0
    in_plural = False
    while pos < len(clean):
        m_sym = re.search(r"§§?", clean[pos:])
        if not in_plural:
            if not m_sym:
                break
            pos += m_sym.start()
        else:
            # Skip separators in plural mode
            m_sep = re.match(r"^[\s,]*(?:(?:og|eller|samt|henholdsvis|jfr?\.?)\s+)?", clean[pos:], re.I)
            if m_sep:
                pos += m_sep.end()
            if pos >= len(clean):
                break

        sub = clean[pos:]
        m_head = re.match(r"^(§§?)\s*", sub)
        if m_head:
            in_plural = (m_head.group(1) == "§§")
            pos += m_head.end()
            sub = clean[pos:]
        elif not in_plural:
            pos += 1
            continue

        m_p = re.match(
            rf"^(\d+)(?:({PARA_LETTER}))?(?:\s*([-–—])\s*(?:§\s*)?(\d+)(?:({PARA_LETTER}))?)?",
            sub,
        )
        if not m_p:
            in_plural = False
            continue
        pos += m_p.end()

        p1 = norm_para_key(m_p.group(1), m_p.group(2))
        is_range = bool(m_p.group(3) and m_p.group(4))
        p2 = norm_para_key(m_p.group(4), m_p.group(5)) if is_range else None

        m_stk = re.match(
            rf"^((?:,\s*{STK_KW}\s*{STK_ITEM}(?:(?:\s*,\s*(?:{STK_KW}\s*)?|\s+(?:og|eller)\s+(?:{STK_KW}\s*)?){STK_ITEM})*)+)",
            clean[pos:],
            re.I,
        )
        stks = [0]
        if m_stk:
            stk_raw = m_stk.group(1)
            if in_plural:
                p1_int = int(m_p.group(1))
                m_cut = re.search(rf"((?:og|eller)\s+(?:{STK_KW}\s*)?\d+(?:\s*[-–—]\s*\d+)?)\s*,\s*\d+", stk_raw, re.I)
                if m_cut:
                    stk_raw = stk_raw[:m_cut.end(1)]
                m_first = re.match(rf"^,\s*{STK_KW}\s*(\d+)(?:\s*[-–—]\s*(\d+))?", stk_raw, re.I)
                if m_first:
                    prev_s = int(m_first.group(2) or m_first.group(1))
                    scan_pos = m_first.end()
                    while scan_pos < len(stk_raw):
                        m_nx = re.match(
                            rf"^(\s*,\s*(?:{STK_KW}\s*)?|\s+(?:og|eller)\s+(?:{STK_KW}\s*)?)(\d+)(?:\s*[-–—]\s*(\d+))?",
                            stk_raw[scan_pos:],
                            re.I,
                        )
                        if not m_nx:
                            break
                        sep_s = m_nx.group(1)
                        n_start = int(m_nx.group(2))
                        n_end = int(m_nx.group(3) or m_nx.group(2))
                        has_explicit_stk = "stk" in sep_s.lower()
                        if not has_explicit_stk and "," in sep_s and ((p1_int >= 5 and n_start > p1_int) or (n_start - prev_s >= 5)):
                            stk_raw = stk_raw[:scan_pos]
                            break
                        prev_s = n_end
                        scan_pos += m_nx.end()
            pos += len(stk_raw)
            stks = parse_stk_block(stk_raw)

        if is_range and p2:
            for s in stks:
                results.append({"para": p1, "stk": s, "is_range": True, "range_end": p2})
        else:
            for s in stks:
                results.append({"para": p1, "stk": s, "is_range": False, "range_end": None})

        # Check if next token continues a plural list or stops
        if in_plural:
            if not re.match(r"^[\s,]*(?:(?:og|eller|samt|henholdsvis|jfr?\.?)\s+)?(?:§§?\s*)?\d+", clean[pos:], re.I):
                in_plural = False

    return results


def expand_para_ref_against_target(pref: dict, target_paras: dict[str, dict]) -> list[tuple[str, int, bool]]:
    """
    Expand a parsed paragraph reference against a target Act's structural paragraph keys.
    For a range `§§ p1-p2` (with optional `stk` restriction), checks BOTH endpoints, ALL
    target paragraphs ordered between `p1` and `p2`, and (for plain integer ranges <= 50)
    every intermediate integer paragraph, preserving `pref['stk']`.
    """
    p1 = pref["para"]
    s_num = pref["stk"]
    if not pref.get("is_range") or not pref.get("range_end"):
        return [(p1, s_num, bool(pref.get("is_range")))]

    p2 = pref["range_end"]
    k1, k2 = para_order_key(p1), para_order_key(p2)
    if k1 is None or k2 is None or k1 > k2:
        return [(p1, s_num, True), (p2, s_num, True)]

    keys = {p1, p2}
    for pk in target_paras.keys():
        ko = para_order_key(pk)
        if ko is not None and k1 <= ko <= k2:
            keys.add(pk)
    if k1[1] == 0 and k2[1] == 0 and (k2[0] - k1[0]) <= 50:
        for n in range(k1[0], k2[0] + 1):
            keys.add(str(n))

    ordered = sorted(keys, key=lambda x: para_order_key(x) or (999999, 0))
    return [(pk, s_num, True) for pk in ordered]


def parse_para_list(span: str) -> list[tuple[str, int, bool]]:
    """Backwards-compatible tuple view of `parse_para_list_detailed` (expanding plain int ranges <= 50)."""
    out: list[tuple[str, int, bool]] = []
    for item in parse_para_list_detailed(span):
        if item["is_range"] and item["range_end"]:
            for pk, sn, is_r in expand_para_ref_against_target(item, {}):
                out.append((pk, sn, is_r))
        else:
            out.append((item["para"], item["stk"], False))
    return out


# ---------------------------------------------------------------------------
# Dedicated 'I medfør af' Preamble Enabling-Chain Extractor
# ---------------------------------------------------------------------------

RE_FASTSAETTES_CUT = re.compile(
    r"\b(?:fastsættes|fastsætter|bestemmes|bestemmer|udfærdiges|bekendtgøres\s+herved)\b",
    re.I,
)

RE_TERRITORIAL_CLAUSE = re.compile(
    r"\b(?:for\s+(?:grønland|færøerne)|i\s+(?:grønland|færøerne)|"
    r"som\s+sat\s+i\s+kraft\s+for\s+(?:grønland|færøerne)|"
    r"sat\s+i\s+kraft\s+for\s+(?:grønland|færøerne)|"
    r"som\s+anordnet\s+for\s+(?:grønland|færøerne)|"
    r"anordningsbekendtgørelse|"
    r"kongelig\s+anordning[^.;]{0,100}?(?:grønland|færøerne)|"
    r"kriminallov\s+for\s+grønland|landstingslov|inatsisartutlov)\b",
    re.I,
)

# Match each "<§-list> i <law_name>" OR "<law_name>s <§-list>" clause in the preamble
RE_LAW_ANCHOR = re.compile(
    r"(?:,\s*|\s+)i\s+("
    r"(?:kongelig\s+)?anordning\s+[^,;.()]{3,140}|"
    r"lov\s+nr\.?\s*\d+\s+af\s+\d+\.?\s*[a-zæøå]+\.?\s+\d{4}(?:\s+(?:for\s+(?:grønland|færøerne)\s+)?om\s+[^,;.()]{3,160})?|"
    r"lov\s+af\s+\d+\.?\s*[a-zæøå]+\.?\s+\d{4}(?:\s+om\s+[^,;.()]{3,160})?|"
    r"lov\s+for\s+(?:grønland|færøerne)\s+om\s+[^,;.()]{3,160}|"
    r"lov\s+om\s+[^,;.()]{3,180}|"
    r"bekendtgørelse\s+(?:nr\.?|om)\s+[^,;.()]{3,140}|"
    r"danmarks\s+riges\s+grundlov|grundloven|barnets\s+lov|borgerlig\s+straffelov|kriminallov(?:en)?(?:\s+for\s+grønland)?|"
    r"(?:[a-zæøå]+-\s+og\s+)*[a-zæøå][a-zæøå\-]{1,45}loven(?:\s+for\s+(?:grønland|færøerne))?"
    r")",
    re.I,
)

RE_POSSESSIVE_PREAMBLE = re.compile(
    r"\b([a-zæøå][a-zæøå\-]{2,45}lovens|grundlovens|barnets\s+lovs|kriminallovens)\s+(§§?\s*\d+(?:(?!(?:,\s*(?:og|samt)\s+[a-zæøå\-]+lovens|,\s*(?:og|samt)\s+§§?|\s+i\s+lov\b|\s+jfr?\.|\s+forbliver|\s+fastsættes|\s+fastsætter|\s+bestemmes)).){0,220})",
    re.I,
)

RE_LBK_CITE = re.compile(
    r"jfr?\.?\s+(lovbekendtgørelse|anordningsbekendtgørelse|lov)\s+nr\.?\s*(\d+)\.?\s+af\s+(\d+)\.?\s*([a-zæøå]+)\.?\s+(\d{4})",
    re.I,
)
RE_LOV_NR_CITE = re.compile(
    r"\b(lov)\s+nr\.?\s*(\d+)\.?\s+af\s+(\d+)\.?\s*([a-zæøå]+)\.?\s+(\d{4})",
    re.I,
)
RE_AMEND_BLOCK = re.compile(
    r"(?:som\s+(?:bl\.?a\.?\s+|senest\s+)?ændret\s+ved|ændret\s+(?:senest\s+)?ved|senest\s+ændret\s+ved)(.+?)(?=(?:,\s*(?:og|samt)\s+§§?|,\s*§§?\s*\d+|,\s*og\s+efter\s+(?:forhandling|bemyndigelse)|$))",
    re.I,
)
RE_AMEND_ACT = re.compile(
    r"lov\s+nr\.?\s*(\d+)\.?\s+af\s+(\d+)\.?\s*([a-zæøå]+)\.?\s+(\d{4})",
    re.I,
)


def extract_preamble_clauses(indl_text: str) -> list[dict]:
    """
    Deterministically segment a Danish 'I medfør af ...' / 'I henhold til ...' preamble
    into enabling-law clauses:
      [{
         law_phrase, is_bek_subdelegation, is_territorial,
         cited_kind, cited_num, cited_date,
         amendments: [{num, date}],
         max_cited_date,
         para_refs: [(para, stk, is_range)],
         raw_clause
      }, ...]
    """
    txt = norm_ws(indl_text)
    if not txt:
        return []

    # Cut at "fastsættes" / "bestemmes" so post-fastsættes sub-delegation BEKs are excluded
    m_cut = RE_FASTSAETTES_CUT.search(txt)
    head = txt[:m_cut.start()].strip() if m_cut else txt
    if not head or "§" not in head:
        return []

    # Remove "som ændret ved § 1 i lov nr. ... af ..." BEFORE anchor matching
    # so "§ 1 i lov nr. 224" inside an amendment qualifier is NEVER treated as an enabling clause!
    # Wait: we STILL want to keep the amendment dates associated with the preceding law anchor!
    # Strategy: Find all RE_LAW_ANCHOR matches, filtering out those immediately preceded by
    # "ændret ved" (optionally with "§ N" or "§ N, nr. M," in between).
    raw_anchors = list(RE_LAW_ANCHOR.finditer(head))
    anchors = []
    for m in raw_anchors:
        pre = head[max(0, m.start() - 120):m.start()]
        # Skip anchors that are part of an amendment clause:
        # e.g., "som ændret ved § 1 i lov nr. 224 af 8. april 2008" or "ændret ved § 2, nr. 3, i lov nr. ..."
        if re.search(r"(?:ændret\s+ved|ved\s+§\s*\d+(?:\s*,\s*nr\.\s*\d+)?|jf\.\s+§\s*\d+)\s*(?:§§?\s*[\d\sa-z,.\-og]+)?$", pre, re.I):
            continue
        # Skip "i lov nr. X" right after "lovbekendtgørelse nr. Y" only if no § precedes it since last anchor
        anchors.append(m)

    clauses: list[dict] = []

    if anchors:
        prev_qual_end = 0
        for idx, m in enumerate(anchors):
            law_phrase = norm_ws(m.group(1)).rstrip(",.;:")
            # The qualifier tail runs from m.end() until the next enabling §-list (before next anchor) or end of head
            next_anchor_start = anchors[idx + 1].start() if idx + 1 < len(anchors) else len(head)
            tail_full = head[m.end():next_anchor_start]

            # Find where the qualifier for THIS law ends and the §-list for the NEXT law begins
            # Inside tail_full, after any "jf. lovbekendtgørelse ..." and "som ændret ved ...",
            # the next enabling clause starts at ", §" or " og §" or " samt §" (NOT after "ændret ved")
            qual_end_rel = len(tail_full)
            if idx + 1 < len(anchors):
                # Find the start of the §-list feeding the next anchor
                # Scan tail_full for the FIRST §/§§ NOT inside "ændret ved § N"
                for sm in re.finditer(r"(?:^|[,\s])(?:(?:og|samt|efter\s+forhandling\s+med[^,]{0,60},?\s*)\s*)?(§§?\s*\d+)", tail_full, re.I):
                    pre_sm = tail_full[max(0, sm.start() - 50):sm.start()]
                    if re.search(r"(?:ændret\s+ved|senest\s+ændret\s+ved|bl\.a\.\s+ændret\s+ved|samt\s+ved|og\s+ved)\s*$", pre_sm, re.I):
                        continue
                    qual_end_rel = sm.start()
                    break

            qual_text = tail_full[:qual_end_rel]
            para_span = head[prev_qual_end:m.start()]
            prev_qual_end = m.end() + qual_end_rel

            # Strip any leading "I medfør af" / "I henhold til" / "efter forhandling med ..."
            # and strip trailing "som ændret ved ..." if any leaked
            para_refs = parse_para_list_detailed(para_span)
            if not para_refs:
                continue

            full_clause_ctx = norm_ws(para_span + head[m.start():m.end()] + qual_text)

            is_bek_sub = bool(re.match(r"^bekendtgørelse\b", law_phrase, re.I))
            is_terr = bool(RE_TERRITORIAL_CLAUSE.search(law_phrase + " " + qual_text))

            # Extract cited LBK / LOV date & number
            cited_kind = None
            cited_num = None
            cited_dt = None
            m_lbk = RE_LBK_CITE.search(qual_text)
            if m_lbk:
                k_raw = m_lbk.group(1).lower()
                cited_kind = "LBK" if "lovbekendtgørelse" in k_raw else ("LOV" if k_raw == "lov" else "AND")
                cited_num = int(m_lbk.group(2))
                cited_dt = parse_dk_date(m_lbk.group(3), m_lbk.group(4), m_lbk.group(5))
            else:
                m_ln = RE_LOV_NR_CITE.search(law_phrase + " " + qual_text)
                if m_ln:
                    cited_kind = "LOV"
                    cited_num = int(m_ln.group(2))
                    cited_dt = parse_dk_date(m_ln.group(3), m_ln.group(4), m_ln.group(5))

            # Extract cited amending acts ("som ændret ved lov nr. ...")
            amendments = []
            m_ab = RE_AMEND_BLOCK.search(qual_text)
            if m_ab:
                for am in RE_AMEND_ACT.finditer(m_ab.group(1)):
                    adt = parse_dk_date(am.group(2), am.group(3), am.group(4))
                    amendments.append({
                        "num": int(am.group(1)),
                        "date": adt.isoformat() if adt else None,
                    })

            dates_all = [d for d in ([cited_dt] + [date.fromisoformat(a["date"]) for a in amendments if a["date"]]) if d]
            max_cited_dt = max(dates_all) if dates_all else None

            clauses.append({
                "law_phrase": law_phrase,
                "is_bek_subdelegation": is_bek_sub,
                "is_territorial": is_terr,
                "is_amending_act": bool(re.search(r"\bom\s+ændring\s+af\b", law_phrase, re.I)),
                "cited_kind": cited_kind,
                "cited_num": cited_num,
                "cited_date": cited_dt.isoformat() if cited_dt else None,
                "amendments": amendments,
                "has_amendment_clause": bool(m_ab or re.search(r"\b(?:ændret\s+ved|med\s+senere\s+ændringer)\b", qual_text, re.I)),
                "max_cited_date": max_cited_dt.isoformat() if max_cited_dt else None,
                "para_refs": para_refs,
                "raw_clause": full_clause_ctx[:360],
            })

    # Fallback / supplement for possessive preambles: "I medfør af ulykkesforsikringslovens § 36, stk. 3, ..."
    if not clauses:
        for pm in RE_POSSESSIVE_PREAMBLE.finditer(head):
            law_phrase = norm_ws(pm.group(1))
            para_span = pm.group(2)
            para_refs = parse_para_list_detailed(para_span)
            if not para_refs:
                continue
            is_terr = bool(RE_TERRITORIAL_CLAUSE.search(head))
            clauses.append({
                "law_phrase": law_phrase,
                "is_bek_subdelegation": False,
                "is_territorial": is_terr,
                "is_amending_act": False,
                "cited_kind": None,
                "cited_num": None,
                "cited_date": None,
                "amendments": [],
                "has_amendment_clause": bool(re.search(r"\b(?:ændret\s+ved|med\s+senere\s+ændringer)\b", head, re.I)),
                "max_cited_date": None,
                "para_refs": para_refs,
                "raw_clause": norm_ws(pm.group(0))[:360],
            })

    return clauses


# ---------------------------------------------------------------------------
# Penal Provision Detector & Penal-Clause External § Extractor
# ---------------------------------------------------------------------------

RE_PENAL = re.compile(
    r"\b(?:straffes\s+(?:i\s+medfør\s+af\s+[^.,;]{3,80}\s+)?med\s+(?:bøde|fængsel|hæfte)|"
    r"kan\s+straffes\s+med\s+(?:bøde|fængsel)|"
    r"med\s+(?:bøde|fængsel)(?:\s+eller\s+fængsel[^.,;]{0,40})?\s+straffes|"
    r"fastsættes\s+straf\s+af\s+(?:bøde|fængsel)|"
    r"pålægges\s+bøde|"
    r"bødestraf|"
    r"straffen\s+kan\s+stige\s+til\s+fængsel)",
    re.I,
)

# Explicit statutory penal authority invocation inside a BEK's penal paragraph:
# e.g. "straffes i medfør af luftfartslovens § 149, stk. 3, med bøde"
#      "kan straffes med bøde, jf. lovens § 75"
#      "Efter fiskeriudviklingslovens § 14 straffes med bøde"
#      "jf. luftfartslovens § 149, stk. 14"
RE_PENAL_STATUTE_REF = re.compile(
    r"(?:"
    r"(?:i\s+medfør\s+af|efter|jf\.|jfr\.|henhold\s+til)\s+"
    r"(?:(lovens|[a-zæøå][a-zæøå\-]{2,45}lovens)\s+(§§?\s*\d+(?:[a-zæøåA-ZÆØÅ]|\s+[a-hj-zæøåA-ZÆØÅ](?![a-zæøå]))?(?:,\s*stk\.?\s*\d+(?:\s*(?:[-–—]|og|eller|,)\s*\d+)*)?)|"
    r"(§§?\s*\d+(?:[a-zæøåA-ZÆØÅ]|\s+[a-hj-zæøåA-ZÆØÅ](?![a-zæøå]))?(?:,\s*stk\.?\s*\d+(?:\s*(?:[-–—]|og|eller|,)\s*\d+)*)?)\s+i\s+(loven|lov\s+om\s+[^,;.()]{3,100}|[a-zæøå][a-zæøå\-]{2,45}loven))"
    r")",
    re.I,
)

# Penal delegation language in an enabling statute's paragraph text
RE_STATUTE_PENAL_DELEG = re.compile(
    r"\b(?:straf\s+af\s+bøde|fastsættes\s+straf|fastsætte\s+straf|straffes\s+med\s+bøde|"
    r"bødestraf|straf\s+for\s+overtrædelse|straffebestemmelser|fængsel\s+i\s+indtil|"
    r"strafansvar|pålægges\s+selskaber|straf\s+i\s+form\s+af\s+bøde)\b",
    re.I,
)


def extract_bek_penal_and_preamble(fmeta: dict, pdoc: dict) -> tuple[str, list[dict]]:
    """
    Read raw XML (or HTML fallback) for one BEKH and return:
      (preamble_text, penal_provisions_list)
    Strictly excludes <Ikraft>, <Bilag>, <Aendring>, <AendringNyTekst>, <Nota>.
    """
    preamble = ""
    penal_provs: list[dict] = []

    if fmeta.get("has_xml_body"):
        xml_path = XML_DIR / fmeta["filename"]
        if not xml_path.exists():
            return "", []
        root = ET.fromstring(xml_path.read_bytes())
        indl = root.find(".//Indledning")
        if indl is not None:
            preamble = norm_ws(text_without_nota(indl))

        body = root.find("DokumentIndhold")
        if body is not None:
            parent_map = {c: p for p in body.iter() for c in p}
            excluded = {"Ikraft", "Bilag", "AendringNyTekst", "Aendring", "Nota"}
            for par in body.findall(".//Paragraf"):
                cur = par
                skip = False
                while cur in parent_map:
                    cur = parent_map[cur]
                    if cur.tag in excluded:
                        skip = True
                        break
                if skip:
                    continue
                exp = par.find("Explicatus")
                exp_txt = norm_ws("".join(exp.itertext())) if exp is not None else ""
                pt = norm_ws(text_without_nota(par))
                if RE_PENAL.search(pt):
                    penal_provs.append({
                        "site": exp_txt or "Paragraf",
                        "text": pt,
                    })
    else:
        fb = fmeta.get("html_fallback")
        if fb and (HTML_FB_DIR / fb).exists():
            data = json.loads((HTML_FB_DIR / fb).read_text(encoding="utf-8"))
            if isinstance(data, list) and data:
                data = data[0]
            raw_html = data.get("documentHtml", "") or ""
            low = raw_html[:1200].lower()
            if "ikke indlagt i retsinformation.dk" in low or "ikke tilgængeligt på retsinformation.dk" in low:
                return "", []
            idx_ind = raw_html.find('ID="INDHOLD"')
            if idx_ind == -1:
                idx_ind = raw_html.find('id="INDHOLD"')
            content = raw_html[idx_ind:] if idx_ind != -1 else raw_html
            # Cut off Bilag / Officielle noter
            for pat in [r'<div[^>]+class=["\']?bjelke["\']?[^>]*>\s*(?:Officielle noter|Noter|Bilag)', r'<DIV[^>]+CLASS=["\']?BILAG["\']?']:
                mc = re.search(pat, content, re.I)
                if mc:
                    content = content[:mc.start()]
            txt = norm_ws(html_lib.unescape(re.sub(r"<[^>]+>", " ", content)))
            m_ind = re.search(
                r"((?:I\s+medfør\s+af|I\s+henhold\s+til)\b.{10,1800}?(?:fastsættes[^:]{0,160}:|fastsætter[^:]{0,160}:|bestemmes[^:]{0,120}:|herved\s+følgende:))",
                txt,
                re.I,
            )
            if m_ind:
                preamble = norm_ws(m_ind.group(1))
            if RE_PENAL.search(txt):
                # Extract paragraphs matching RE_PENAL from HTML text
                parts = re.split(r"(?=§\s*\d+\s*[a-zæøå]?\.)", txt)
                matched_any = False
                for part in parts:
                    if RE_PENAL.search(part):
                        m_h = re.match(r"^(§\s*\d+(?:\s*[a-zæøå])?\.?)", part)
                        penal_provs.append({
                            "site": m_h.group(1).strip() if m_h else "HTML-afsnit",
                            "text": norm_ws(part)[:1200],
                        })
                        matched_any = True
                if not matched_any:
                    penal_provs.append({"site": "HTML-tekst", "text": txt[:1200]})

    return preamble, penal_provs


def extract_penal_clause_statute_refs(penal_provs: list[dict], single_parent_accn: str | None, registry: dict) -> list[dict]:
    """
    Extract explicit statutory §/stk references INSIDE a BEK's penal provisions
    (excluding straffelovens 5. kapitel boilerplate and internal BEK § refs).
    """
    refs = []
    seen = set()
    for pv in penal_provs:
        txt = pv["text"]
        site = f"Straffebestemmelse ({pv['site'].rstrip('.')})"
        for m in RE_PENAL_STATUTE_REF.finditer(txt):
            # Ignore "Medmindre højere straf er forskyldt efter lovens § X" or "straffelovens"
            pre = txt[max(0, m.start() - 55):m.start()].lower()
            if "højere straf" in pre or "strengere straf" in pre:
                continue
            if m.group(1):
                law_p = norm_ws(m.group(1))
                p_span = m.group(2)
            else:
                p_span = m.group(3)
                law_p = norm_ws(m.group(4))
            if law_p.lower() in ("straffelovens", "straffeloven", "bekendtgørelsens", "denne bekendtgørelse"):
                continue
            if law_p.lower() in ("lovens", "loven"):
                target_accn = single_parent_accn
                res_method = "enabling_parent" if target_accn else "ambiguous_parent"
            else:
                target_accn, res_method = resolve_law_phrase(law_p, registry)
            for p_key, s_num, is_rng in parse_para_list(p_span):
                k = (site, target_accn, p_key, s_num)
                if k in seen:
                    continue
                seen.add(k)
                refs.append({
                    "site": site,
                    "law_phrase": law_p,
                    "target_accn": target_accn,
                    "resolution_method": res_method,
                    "target_para": p_key,
                    "target_stk": s_num,
                    "is_range": is_rng,
                    "snippet": norm_ws(txt[max(0, m.start() - 40):min(len(txt), m.end() + 60)])[:200],
                })
    return refs


# ---------------------------------------------------------------------------
# Target Statute Raw-Text Loader (for penal-delegation text verification)
# ---------------------------------------------------------------------------

def load_target_para_texts(accn: str, fmeta: dict) -> dict[str, dict[int, str]]:
    """
    Load exact paragraph & stk text of a target statute from raw XML (or HTML fallback)
    so we can verify whether an existing invoked §/stk actually contains penal-delegation wording.
    Returns {para_key: {0: full_para_text, 1: stk1_text, 2: stk2_text, ...}}.
    """
    out: dict[str, dict[int, str]] = {}
    if fmeta.get("has_xml_body"):
        p = XML_DIR / fmeta["filename"]
        if not p.exists():
            return out
        root = ET.fromstring(p.read_bytes())
        body = root.find("DokumentIndhold")
        if body is None:
            return out
        parent_map = {c: par for par in body.iter() for c in par}
        excluded = {"Ikraft", "Bilag", "AendringNyTekst", "Aendring", "Nota"}
        for par in body.findall(".//Paragraf"):
            cur = par
            skip = False
            while cur in parent_map:
                cur = parent_map[cur]
                if cur.tag in excluded:
                    skip = True
                    break
            if skip:
                continue
            exp = par.find("Explicatus")
            exp_txt = norm_ws("".join(exp.itertext())) if exp is not None else ""
            m = re.match(r"^§§?\s*(\d+)\s*([a-zæøå])?\b", exp_txt, re.I)
            if not m:
                continue
            pkey = norm_para_key(m.group(1), m.group(2))
            full_t = norm_ws(text_without_nota(par))
            stks_map: dict[int, str] = {0: full_t}
            stks = par.findall("Stk")
            if not stks:
                stks_map[1] = full_t
            else:
                cur_n = 0
                for idx, stk in enumerate(stks):
                    se = stk.find("Explicatus")
                    se_txt = norm_ws("".join(se.itertext())) if se is not None else ""
                    if se_txt.startswith("»"):
                        continue
                    if idx == 0 and not se_txt:
                        cur_n = 1
                    else:
                        ms = re.match(r"^Stk\.\s*(\d+)", se_txt, re.I)
                        cur_n = int(ms.group(1)) if ms else cur_n + 1
                    stks_map[cur_n] = norm_ws(text_without_nota(stk))
            out[pkey] = stks_map
    return out


# ---------------------------------------------------------------------------
# Phase C Red-Team & Legal-Structure Analyzers (Raw XML, Zero Hardcoding)
# ---------------------------------------------------------------------------

RE_BEK_COMMENCE = re.compile(
    r"\bbekendtgørelsen\s+træder\s+i\s+kraft\s+(?:den\s+)?(\d{1,2})\.?\s*([a-zæøå]+)\.?\s+(\d{4})\b",
    re.I,
)
RE_LOV_COMMENCE = re.compile(
    r"\b(?:loven|denne\s+lov)\s+(?:træder|er\s+trådt)\s+i\s+kraft\s+(?:den\s+)?(\d{1,2})\.?\s*([a-zæøå]+)\.?\s+(\d{4})\b",
    re.I,
)
RE_LOV_REPEAL_EFFECT = re.compile(
    r"med\s+virkning\s+fra\s+(?:den\s+)?(\d{1,2})\.?\s*([a-zæøå]+)\.?\s+(\d{4})\s+ophæves\s+lov\b",
    re.I,
)
RE_REPEALED_PRED_ACT = re.compile(
    r"(lovbekendtgørelse|lov)\s+nr\.?\s*(\d+)\.?\s+af\s+(\d{1,2})\.?\s*([a-zæøå]+)\.?\s+(\d{4})",
    re.I,
)
RE_REPEALED_RANGE_HDR = re.compile(
    r"^§§?\s*(\d+)(?:\s*([a-zæøå]))?\s*[-–—]\s*(\d+)(?:\s*([a-zæøå]))?\.?$",
    re.I,
)
RE_STK_RENUM_CLAUSE = re.compile(
    r"(?:hvorved|hvorefter|der)\s+(?:stk\.\s*)?(\d+)(?:\s*[-–—]\s*(\d+))?\s+(?:er\s+blevet|bliver)\s+(?:til\s+)?stk\.\s*(\d+)(?:\s*[-–—]\s*(\d+))?",
    re.I,
)


def extract_bek_commencement_date(fmeta: dict) -> date | None:
    """Extract BEK's own future/effective commencement date from raw XML body."""
    if not fmeta.get("has_xml_body"):
        return None
    p = XML_DIR / fmeta["filename"]
    if not p.exists():
        return None
    raw = p.read_bytes()
    if b"der i kraft" not in raw:
        return None
    root = ET.fromstring(raw)
    body = root.find("DokumentIndhold")
    if body is None:
        return None
    parent_map = {c: par for par in body.iter() for c in par}
    excluded = {"Ikraft", "Bilag", "AendringNyTekst", "Aendring", "Nota"}
    for par in body.findall(".//Paragraf"):
        cur = par
        if any((cur := parent_map[cur]).tag in excluded for _ in iter(lambda: cur in parent_map, False)):
            continue
        pt = norm_ws(text_without_nota(par))
        m = RE_BEK_COMMENCE.search(pt)
        if m:
            dt = parse_dk_date(m.group(1), m.group(2), m.group(3))
            if dt:
                return dt
    return None


def load_target_xml_metadata(accn: str, fmeta: dict) -> dict:
    """
    Parse target Act raw XML once to extract:
      - repealed_ranges: [(k1, k2, exp_txt), ...] for alphanumeric §§ ranges marked (Ophævet)
      - original_commencement_date: date | None of underlying Act's original enactment/commencement
      - repealed_predecessors: [{kind, num, date, year, is_carveout, snippet}, ...]
      - deferred_amendments: [{num, date, future_commence_date, ministerial_commencement, snippet}, ...]
      - stk_renumberings: {para_key: [{old_start, old_end, new_start, new_end, snippet}, ...]}
    """
    info = {
        "repealed_ranges": [],
        "original_commencement_date": None,
        "repealed_predecessors": [],
        "deferred_amendments": [],
        "stk_renumberings": defaultdict(list),
    }
    if not fmeta or not fmeta.get("has_xml_body"):
        return info
    p = XML_DIR / fmeta["filename"]
    if not p.exists():
        return info

    root = ET.fromstring(p.read_bytes())

    # 1. <Indledning>: parse "er ikke indarbejdet i denne lovbekendtgørelse" deferred-commencement notices
    indl = root.find(".//Indledning")
    if indl is not None:
        indl_txt = norm_ws("".join(indl.itertext()))
        if "ikke indarbejdet" in indl_txt.lower():
            # Split into sentences on ". " followed by uppercase Danish/Latin letter (avoids "20. juni")
            sents = re.split(r"(?<=\.)\s+(?=[A-ZÆØÅ])", indl_txt)
            for sent in sents:
                sl = sent.lower()
                if "ikke indarbejdet" not in sl:
                    continue
                # Skip superseded/redrafted historical notes ("da den relevante bestemmelse er nyaffattet")
                if "nyaffattet" in sl and "træder i kraft" not in sl and "fastsættes af" not in sl:
                    continue
                if "træder i kraft" not in sl and "fastsættes af" not in sl and "ikrafttræden" not in sl:
                    continue
                fut_dates = []
                for fm in re.finditer(r"træder\s+i\s+kraft\s+(?:den\s+)?(\d{1,2})\.?\s*([a-zæøå]+)\.?\s+(\d{4})\b", sent, re.I):
                    fdt = parse_dk_date(fm.group(1), fm.group(2), fm.group(3))
                    if fdt:
                        fut_dates.append(fdt)
                min_comm = bool(re.search(r"ikrafttræden[^.]{0,120}fastsættes\s+af|fastsættes\s+af[^.]{0,80}minister", sent, re.I))
                # Extract amending Act(s) mentioned BEFORE "er ikke indarbejdet"
                before_part = sent[:sl.find("ikke indarbejdet")]
                acts_found = list(RE_AMEND_ACT.finditer(before_part))
                if not acts_found:
                    acts_found = list(RE_AMEND_ACT.finditer(sent))
                seen_am = set()
                for am in acts_found:
                    anum = int(am.group(1))
                    adt = parse_dk_date(am.group(2), am.group(3), am.group(4))
                    akey = (anum, adt.isoformat() if adt else None)
                    if akey in seen_am:
                        continue
                    seen_am.add(akey)
                    info["deferred_amendments"].append({
                        "num": anum,
                        "date": adt.isoformat() if adt else None,
                        "future_commence_dates": [d.isoformat() for d in sorted(set(fut_dates))],
                        "ministerial_commencement": min_comm,
                        "snippet": sent[:320],
                    })

    # 2. Main body: repealed ranges + original commencement date + repealed predecessor Acts
    body = root.find("DokumentIndhold")
    commence_dates: list[date] = []
    if body is not None:
        parent_map = {c: par for par in body.iter() for c in par}
        excluded_main = {"Ikraft", "Bilag", "AendringNyTekst", "Aendring"}  # Keep Nota for commencement footnotes
        for par in body.findall(".//Paragraf"):
            cur = par
            if any((cur := parent_map[cur]).tag in excluded_main for _ in iter(lambda: cur in parent_map, False)):
                continue
            exp = par.find("Explicatus")
            exp_txt = norm_ws("".join(exp.itertext())) if exp is not None else ""
            pt_all = norm_ws("".join(par.itertext()))

            # 2a. Repealed alphanumeric paragraph ranges (e.g., "§§ 55-60 e. (Ophævet)")
            if "ophævet" in pt_all.lower():
                mr = RE_REPEALED_RANGE_HDR.match(exp_txt)
                if mr:
                    p1 = norm_para_key(mr.group(1), mr.group(2))
                    p2 = norm_para_key(mr.group(3), mr.group(4))
                    k1, k2 = para_order_key(p1), para_order_key(p2)
                    if k1 and k2 and k1 <= k2:
                        info["repealed_ranges"].append((k1, k2, exp_txt))

            # 2b. Original Act commencement date
            for mc in RE_LOV_COMMENCE.finditer(pt_all):
                dt = parse_dk_date(mc.group(1), mc.group(2), mc.group(3))
                if dt:
                    commence_dates.append(dt)
            for mc in RE_LOV_REPEAL_EFFECT.finditer(pt_all):
                dt = parse_dk_date(mc.group(1), mc.group(2), mc.group(3))
                if dt:
                    commence_dates.append(dt)

            # 2c. Explicitly repealed predecessor Acts (including carve-outs like "idet dog ... forbliver i kraft")
            if "ophæve" in pt_all.lower():
                for stk in (par.findall("Stk") or [par]):
                    st = norm_ws("".join(stk.itertext()))
                    if "ophæve" not in st.lower():
                        continue
                    is_carveout = any(w in st.lower() for w in ("forbliver i kraft", "idet dog", "bortset fra"))
                    for mp in RE_REPEALED_PRED_ACT.finditer(st):
                        k = "LBK" if "bekendtgørelse" in mp.group(1).lower() else "LOV"
                        pdt = parse_dk_date(mp.group(3), mp.group(4), mp.group(5))
                        info["repealed_predecessors"].append({
                            "kind": k,
                            "num": int(mp.group(2)),
                            "date": pdt.isoformat() if pdt else None,
                            "year": pdt.year if pdt else int(mp.group(5)),
                            "is_carveout": is_carveout,
                            "snippet": st[:260],
                        })

    if commence_dates:
        info["original_commencement_date"] = min(commence_dates)

    # 3. <Ikraft>: parse stk. renumbering notes (associate each with immediately preceding § P)
    for ik in root.findall(".//Ikraft"):
        for ex in ik.findall(".//Exitus"):
            t = norm_ws("".join(ex.itertext()))
            if not re.search(r"(?:bliver|blevet)\s+(?:til\s+)?stk\.", t, re.I):
                continue
            for rm in RE_STK_RENUM_CLAUSE.finditer(t):
                old_s = int(rm.group(1))
                old_e = int(rm.group(2) or rm.group(1))
                new_s = int(rm.group(3))
                new_e = int(rm.group(4) or rm.group(3))
                pre = t[max(0, rm.start() - 120):rm.start()]
                para_matches = list(re.finditer(rf"§§?\s*(\d+)(?:({PARA_LETTER}))?", pre))
                if not para_matches:
                    continue
                pm = para_matches[-1]
                pkey = norm_para_key(pm.group(1), pm.group(2))
                info["stk_renumberings"][pkey].append({
                    "old_start": old_s,
                    "old_end": old_e,
                    "new_start": new_s,
                    "new_end": new_e,
                    "snippet": t[max(0, rm.start() - 100):min(len(t), rm.end() + 80)][:260],
                })

    return info


def build_corpus_savings_index(manifest_files: list[dict], doc_by_accn: dict[str, dict], registry: dict) -> dict:
    """
    Scan ALL primary statutory XML files (LOVH, LBKH, DSKH) for explicit transitional
    savings clauses ('Regler ... fastsat/udstedt i medfør af / i henhold til ... forbliver i kraft')
    in BOTH main body and <Ikraft> sections.

    Returns:
      {
        "by_para": {(target_accn, para_key): [{saving_accn, saving_short, saved_stk, snippet}, ...]},
        "blanket_by_lbk": {(target_accn, cited_kind, cited_num, cited_year): [{saving_accn, saving_short, snippet}, ...]},
      }
    """
    by_para: dict[tuple[str, str], list[dict]] = defaultdict(list)
    blanket_by_lbk: dict[tuple[str, str, int, int], list[dict]] = defaultdict(list)
    seen_para = set()
    seen_blanket = set()

    RE_SAVINGS_TRIGGER = re.compile(
        r"(?:regler|bekendtgørelser|forskrifter)\s*(?:,\s*der\s+er\s+)?(?:fastsat|udstedt)\s+(?:i\s+medfør\s+af|i\s+henhold\s+til|efter)\s+(.+?)\s+forbliver\s+(?:dog\s+)?i\s+kraft",
        re.I,
    )
    RE_BLANKET_LBK = re.compile(
        r"^([^§]{4,140}?),\s*jfr?\.?\s*(lovbekendtgørelse|lov)\s+nr\.?\s*(\d+)\.?\s+af\s+\d+\.?\s*[a-zæøå]+\.?\s+(\d{4})",
        re.I,
    )

    for fm in manifest_files:
        if fm["documentTypeEliCode"] not in ("LOVH", "LBKH", "DSKH") or not fm.get("has_xml_body"):
            continue
        p = XML_DIR / fm["filename"]
        if not p.exists():
            continue
        raw = p.read_bytes()
        if b"forbliver i kraft" not in raw and b"forbliver dog i kraft" not in raw:
            continue
        root = ET.fromstring(raw)
        s_accn = fm["accn"]
        s_short = fm["shortName"]

        # Inspect every <Stk> (and standalone <Paragraf> without <Stk>) across body + <Ikraft>
        candidates: list[str] = []
        for stk in root.findall(".//Stk"):
            t = norm_ws(text_without_nota(stk))
            if "forbliver" in t.lower() and "i kraft" in t.lower():
                candidates.append(t)
        for par in root.findall(".//Paragraf"):
            if not par.findall("Stk"):
                t = norm_ws(text_without_nota(par))
                if "forbliver" in t.lower() and "i kraft" in t.lower():
                    candidates.append(t)

        for txt in candidates:
            for sm in RE_SAVINGS_TRIGGER.finditer(txt):
                span = norm_ws(sm.group(1))
                if not span:
                    continue
                # Check whole-LBK blanket savings FIRST (e.g. "offshoresikkerhedsloven, jf. lovbekendtgørelse nr. 831 ... som ændret ved § 40 ...")
                # where "§" only appears inside a trailing "som ændret ved § N" qualifier, not as an enabling §-list.
                mb = RE_BLANKET_LBK.match(span)
                if mb:
                    law_p = norm_ws(mb.group(1))
                    ck = "LBK" if "bekendtgørelse" in mb.group(2).lower() else "LOV"
                    cnum = int(mb.group(3))
                    cyr = int(mb.group(4))
                    t_accn, _ = resolve_law_phrase(law_p, registry, (ck, cnum, cyr))
                    if t_accn:
                        bkey = (t_accn, ck, cnum, cyr, s_accn)
                        if bkey not in seen_blanket:
                            seen_blanket.add(bkey)
                            blanket_by_lbk[(t_accn, ck, cnum, cyr)].append({
                                "saving_accn": s_accn,
                                "saving_short": s_short,
                                "snippet": sm.group(0)[:280],
                            })
                    continue

                if "§" in span:
                    # Reuse our deterministic preamble clause parser on "I medfør af <span> fastsættes:"
                    parsed_cls = extract_preamble_clauses(f"I medfør af {span} fastsættes:")
                    # Also handle "i loven" / "i denne lov" referencing the saving Act itself
                    if not parsed_cls:
                        m_self = re.match(r"^(§§?\s*\d+.*?)\s+i\s+(?:denne\s+lov|loven)\b", span, re.I)
                        if m_self:
                            for pk, sn, _ in parse_para_list(m_self.group(1)):
                                key = (s_accn, pk, sn, s_accn)
                                if key not in seen_para:
                                    seen_para.add(key)
                                    by_para[(s_accn, pk)].append({
                                        "saving_accn": s_accn,
                                        "saving_short": s_short,
                                        "saved_stk": sn,
                                        "snippet": sm.group(0)[:280],
                                    })
                    for cl in parsed_cls:
                        cited_kny = None
                        if cl["cited_kind"] and cl["cited_num"] and cl["cited_date"]:
                            cited_kny = (cl["cited_kind"], cl["cited_num"], int(cl["cited_date"][:4]))
                        lp = cl["law_phrase"]
                        if lp.lower() in ("loven", "denne lov"):
                            t_accn = s_accn
                        else:
                            t_accn, _ = resolve_law_phrase(lp, registry, cited_kny)
                        if not t_accn:
                            continue
                        for pr in cl["para_refs"]:
                            pk, sn = pr["para"], pr["stk"]
                            key = (t_accn, pk, sn, s_accn)
                            if key not in seen_para:
                                seen_para.add(key)
                                by_para[(t_accn, pk)].append({
                                    "saving_accn": s_accn,
                                    "saving_short": s_short,
                                    "saved_stk": sn,
                                    "snippet": sm.group(0)[:280],
                                })

    return {"by_para": by_para, "blanket_by_lbk": blanket_by_lbk}


# ---------------------------------------------------------------------------
# Lean 4 Kernel Proof Generator (Isolated Core Lean 4 v4.33.1 Project)
# ---------------------------------------------------------------------------

def lean_str(s: str) -> str:
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"').replace("\n", "\\n") + '"'


def build_balanced_bst(items: list[tuple[str, dict]]) -> str:
    """Build a strictly sorted balanced DkHjemmel.BST ParaInfo term in Lean 4."""
    if not items:
        return ".leaf"
    mid = len(items) // 2
    k, info = items[mid]
    left = build_balanced_bst(items[:mid])
    right = build_balanced_bst(items[mid + 1:])
    rep_list = "[" + ", ".join(str(x) for x in info.get("repealedStks", [])) + "]"
    status_ctor = ".repealed" if info["status"] == "repealed" else ".active"
    val = f"⟨{status_ctor}, {info['maxStk']}, {rep_list}⟩"
    return f"(.node {left} {lean_str(k)} {val} {right})"


def generate_lean_project(audit_flags: list[dict], doc_by_accn: dict[str, dict]) -> dict:
    """
    Generate the isolated Core Lean 4 (leanprover/lean4:v4.33.1, zero Mathlib)
    modules inside `DkHjemmel/` that kernel-prove every flagged enabling fault
    (missing_para, repealed_para, repealed_stk, stk_out_of_range) using
    hardened `DkHjemmel/Basic.lean` (closed `ParaStatus`, strict `targetAccn` check,
    sorted BST soundness & negative completeness).
    """
    LEAN_DIR.mkdir(parents=True, exist_ok=True)
    (LEAN_DIR / "DkHjemmel").mkdir(parents=True, exist_ok=True)
    acts_dir = LEAN_DIR / "DkHjemmel" / "Acts"
    acts_dir.mkdir(parents=True, exist_ok=True)
    for old in acts_dir.glob("*.lean"):
        old.unlink()

    if not (LEAN_DIR / "DkHjemmel" / "Basic.lean").is_file():
        raise FileNotFoundError(f"Missing hardened DkHjemmel/Basic.lean at {LEAN_DIR / 'DkHjemmel' / 'Basic.lean'}")

    (LEAN_DIR / "lean-toolchain").write_text("leanprover/lean4:v4.33.1\n", encoding="utf-8")
    (LEAN_DIR / "lakefile.toml").write_text(
        'name = "dk_hjemmel"\n'
        'version = "0.1.0"\n'
        'defaultTargets = ["DkHjemmel"]\n\n'
        '[[lean_lib]]\n'
        'name = "DkHjemmel"\n',
        encoding="utf-8",
    )

    # Group flags by target enabling Act
    by_target: dict[str, list[dict]] = defaultdict(list)
    for fl in audit_flags:
        by_target[fl["target_accn"]].append(fl)

    act_modules = []
    theorem_count = 0
    reason_counts = Counter()

    for target_accn in sorted(by_target.keys()):
        tdoc = doc_by_accn[target_accn]
        mod_name = f"Act_{target_accn}"
        act_modules.append(mod_name)
        sorted_paras = sorted(tdoc["paras"].items(), key=lambda kv: kv[0])
        bst_expr = build_balanced_bst(sorted_paras)

        lines = [
            "import DkHjemmel.Basic",
            "open DkHjemmel",
            "",
            f"namespace DkHjemmel.Acts.{mod_name}",
            "",
            f"/-- Layer 1 structural paragraph BST for {tdoc['shortName']} ({target_accn}). --/",
            "def paras : BST ParaInfo :=",
            f"  {bst_expr}",
            "",
            "theorem paras_sorted : paras.isSorted = true := by",
            "  decide +kernel",
            "",
        ]

        # Deduplicate exact (bek_accn, site, target_para, target_stk, reason) checks
        seen_t = set()
        for idx, fl in enumerate(by_target[target_accn]):
            key = (fl["bek_accn"], fl["site"], fl["target_para"], fl["target_stk"], fl["fault_reason"])
            if key in seen_t:
                continue
            seen_t.add(key)
            reason = fl["fault_reason"]
            reason_counts[reason] += 1
            theorem_count += 1
            site_s = lean_str(f"{fl['bek_accn']} {fl['site']}")
            pfx_s = lean_str(f"{target_accn} ")
            tp_s = lean_str(fl["target_para"])
            ts = fl["target_stk"]
            tname = f"fault_{idx}_{fl['bek_accn']}"

            if reason == "missing_para":
                lines += [
                    f"/-- {fl['bek_short']} -> {tdoc['shortName']} § {fl['target_para']}: mathematically absent from sorted BST. --/",
                    f"theorem {tname}_check :",
                    f"    checkOnePara paras {site_s} {pfx_s} {tp_s} {ts} =",
                    f"    some ⟨{site_s}, {lean_str(target_accn + ' § ' + fl['target_para'])}, \"missing_para\"⟩ := by",
                    "  decide +kernel",
                    "",
                    f"theorem {tname}_not_mem : ∀ info, ¬ paras.mem {tp_s} info :=",
                    f"  checkOnePara_missing_complete paras_sorted {tname}_check rfl",
                    "",
                ]
            elif reason == "repealed_para":
                lines += [
                    f"/-- {fl['bek_short']} -> {tdoc['shortName']} § {fl['target_para']}: repealed placeholder in BST. --/",
                    f"theorem {tname}_check :",
                    f"    checkOnePara paras {site_s} {pfx_s} {tp_s} {ts} =",
                    f"    some ⟨{site_s}, {lean_str(target_accn + ' § ' + fl['target_para'])}, \"repealed_para\"⟩ := by",
                    "  decide +kernel",
                    "",
                    f"theorem {tname}_repealed : ∃ info, paras.mem {tp_s} info ∧ info.status = ParaStatus.repealed :=",
                    f"  checkOnePara_repealed_sound {tname}_check rfl",
                    "",
                ]
            elif reason == "repealed_stk":
                tgt_lbl = f"{target_accn} § {fl['target_para']}, stk. {ts}"
                lines += [
                    f"/-- {fl['bek_short']} -> {tdoc['shortName']} § {fl['target_para']}, stk. {ts}: repealed stk in BST. --/",
                    f"theorem {tname}_check :",
                    f"    checkOnePara paras {site_s} {pfx_s} {tp_s} {ts} =",
                    f"    some ⟨{site_s}, {lean_str(tgt_lbl)}, \"repealed_stk\"⟩ := by",
                    "  decide +kernel",
                    "",
                    f"theorem {tname}_repealed_stk :",
                    f"    ∃ info, paras.mem {tp_s} info ∧ info.status = ParaStatus.active ∧ {ts} > 0 ∧ info.repealedStks.contains {ts} = true :=",
                    f"  checkOnePara_repealed_stk_sound {tname}_check rfl",
                    "",
                ]
            elif reason == "stk_out_of_range":
                tgt_lbl = f"{target_accn} § {fl['target_para']}, stk. {ts}"
                lines += [
                    f"/-- {fl['bek_short']} -> {tdoc['shortName']} § {fl['target_para']}, stk. {ts}: stk exceeds maxStk in BST. --/",
                    f"theorem {tname}_check :",
                    f"    checkOnePara paras {site_s} {pfx_s} {tp_s} {ts} =",
                    f"    some ⟨{site_s}, {lean_str(tgt_lbl)}, \"stk_out_of_range\"⟩ := by",
                    "  decide +kernel",
                    "",
                    f"theorem {tname}_stk_oob :",
                    f"    ∃ info, paras.mem {tp_s} info ∧ info.status = ParaStatus.active ∧ {ts} > 0 ∧ info.maxStk > 0 ∧ {ts} > info.maxStk :=",
                    f"  checkOnePara_stk_oob_sound {tname}_check rfl",
                    "",
                ]

        lines.append(f"end DkHjemmel.Acts.{mod_name}")
        (LEAN_DIR / "DkHjemmel" / "Acts" / f"{mod_name}.lean").write_text("\n".join(lines) + "\n", encoding="utf-8")

    # Root DkHjemmel.lean importing all act modules
    root_lines = ["import DkHjemmel.Basic"]
    for mod in act_modules:
        root_lines.append(f"import DkHjemmel.Acts.{mod}")
    root_lines.append("")
    (LEAN_DIR / "DkHjemmel.lean").write_text("\n".join(root_lines) + "\n", encoding="utf-8")

    return {
        "lean_dir": "DkHjemmel",
        "target_act_modules": len(act_modules),
        "kernel_proved_faults": theorem_count,
        "by_reason": dict(reason_counts),
    }


# ---------------------------------------------------------------------------
# Main Audit Pipeline
# ---------------------------------------------------------------------------

def run_audit(generate_lean: bool = True) -> dict:
    OUT_DIR.mkdir(parents=True, exist_ok=True)

    manifest = json.loads(MANIFEST_PATH.read_text(encoding="utf-8"))
    parsed = json.loads(PARSED_PATH.read_text(encoding="utf-8"))
    realm_map = common.load_realm_partition_map()

    fmeta_by_accn = {f["accn"]: f for f in manifest["files"]}
    doc_by_accn = {d["accn"]: d for d in parsed["documents"]}
    date_by_accn = {d["accn"]: parse_shortname_date(d["shortName"]) for d in parsed["documents"]}

    registry = build_law_registry(parsed["documents"], realm_map=realm_map)
    savings_index = build_corpus_savings_index(manifest["files"], doc_by_accn, registry)

    bek_files = [f for f in manifest["files"] if f["documentTypeEliCode"] == "BEKH"]

    summary_stats = Counter()
    summary_stats["total_bekh_in_corpus"] = len(bek_files)

    penal_bek_records = []
    all_faults = []
    skew_excluded = []
    successor_act_excluded = []
    deferred_commencement_excluded = []
    transitional_saved_or_renumbered = []
    absent_law_records = []
    target_text_cache: dict[str, dict[str, dict[int, str]]] = {}
    target_meta_cache: dict[str, dict] = {}
    bek_commence_cache: dict[str, date | None] = {}

    def get_target_texts(taccn: str) -> dict[str, dict[int, str]]:
        if taccn not in target_text_cache:
            target_text_cache[taccn] = load_target_para_texts(taccn, fmeta_by_accn[taccn])
        return target_text_cache[taccn]

    def get_target_meta(taccn: str) -> dict:
        if taccn not in target_meta_cache:
            target_meta_cache[taccn] = load_target_xml_metadata(taccn, fmeta_by_accn.get(taccn, {}))
        return target_meta_cache[taccn]

    def get_bek_commence(baccn: str) -> date | None:
        if baccn not in bek_commence_cache:
            bek_commence_cache[baccn] = extract_bek_commencement_date(fmeta_by_accn[baccn])
        return bek_commence_cache[baccn]

    def lookup_para_with_range_expansion(tdoc: dict, taccn: str, p_key: str) -> dict | None:
        pinfo = tdoc["paras"].get(p_key)
        if pinfo is not None:
            return pinfo
        tmeta = get_target_meta(taccn)
        pk_ord = para_order_key(p_key)
        if pk_ord is not None:
            for k1, k2, exp_txt in tmeta["repealed_ranges"]:
                if k1 <= pk_ord <= k2:
                    expanded = {
                        "status": "repealed",
                        "maxStk": 0,
                        "repealedStks": [],
                        "fromRepealedRange": exp_txt,
                    }
                    # Materialize locally in memory so Lean 4 BST matches raw XML truthfully
                    tdoc["paras"][p_key] = expanded
                    summary_stats["alphanumeric_repealed_range_expansions"] += 1
                    return expanded
        return None

    for fmeta in bek_files:
        accn = fmeta["accn"]
        pdoc = doc_by_accn.get(accn)
        if not pdoc:
            continue

        preamble, penal_provs = extract_bek_penal_and_preamble(fmeta, pdoc)
        if not penal_provs:
            continue

        summary_stats["penal_bekh_total"] += 1
        summary_stats[f"penal_bekh_mode_{pdoc['parseMode']}"] += 1
        bek_dt = date_by_accn.get(accn)

        # Canonical Track 8 realm guard: Greenland / Faroe Islands BEKs operate under territorial decrees/acts
        if realm_map.get(accn) != "DK":
            summary_stats["penal_bekh_territorial_gl_fo_skipped"] += 1
            continue

        # Layer 1 official <Meta> concerns_* and change_* links
        meta_concerns = [
            {
                "refId": m["refId"],
                "targetAccn": m["targetAccn"],
                "refText": m.get("refText", ""),
                "inCorpus": m["targetAccn"] in doc_by_accn,
            }
            for m in pdoc.get("metaRefs", [])
            if m.get("refId", "").startswith("concerns_")
        ]
        concerns_in_corpus = [m["targetAccn"] for m in meta_concerns if m["inCorpus"]]
        meta_changes = [
            {
                "refId": m["refId"],
                "targetAccn": m["targetAccn"],
                "refText": m.get("refText", ""),
            }
            for m in pdoc.get("metaRefs", [])
            if m.get("refId", "").startswith("change_")
        ]

        # Step 2B: Parse 'I medfør af' preamble clauses
        clauses = extract_preamble_clauses(preamble)
        if preamble:
            summary_stats["penal_bekh_with_preamble"] += 1
        if clauses:
            summary_stats["penal_bekh_with_parsed_clauses"] += 1

        resolved_parent_accns = set()
        clause_results = []
        bek_ok_refs = []
        bek_active_penal_deleg_hits = 0

        for cl in clauses:
            summary_stats["preamble_clauses_total"] += 1
            if cl["is_bek_subdelegation"]:
                summary_stats["preamble_clauses_subdelegation_bek_skipped"] += 1
                continue
            if cl["is_territorial"]:
                summary_stats["preamble_clauses_territorial_skipped"] += 1
                continue
            if cl.get("is_amending_act"):
                summary_stats["preamble_clauses_amending_act_skipped"] += 1
                continue

            cited_kny = None
            if cl["cited_kind"] and cl["cited_num"] and cl["cited_date"]:
                cited_kny = (cl["cited_kind"], cl["cited_num"], int(cl["cited_date"][:4]))

            target_accn, res_method = resolve_law_phrase(cl["law_phrase"], registry, cited_kny)

            # Conservative Layer 1 disambiguation ONLY when BEK has a single in-corpus concern
            # AND the normalized law phrase closely matches the concern's title (>= 0.75 token overlap
            # or substring match) — preventing predecessor-act mismatches like skibes sikkerhed -> sikkerhed til søs.
            if target_accn is None and len(concerns_in_corpus) == 1:
                cand_doc = doc_by_accn[concerns_in_corpus[0]]
                if cand_doc["docType"] in ("LOVH", "LBKH", "DSKH") and realm_map.get(cand_doc["accn"]) == "DK":
                    cand_low = (cand_doc["title"] + " " + cand_doc["popularTitle"]).lower()
                    if "grønland" not in cand_low and "færø" not in cand_low:
                        lp_clean = re.sub(r"^lov\s+(?:nr\.?\s*\d+\s+)?af\s+\d+\.?\s*[a-zæøå]+\.?\s+\d{4}\s+", "lov ", cl["law_phrase"].lower())
                        lp_clean = re.sub(r"\s+m\.?(?:v|m|fl)\.?$", "", lp_clean).strip()
                        ct_clean = re.sub(r"^(?:bekendtgørelse|lovbekendtgørelse)\s+af\s+", "", cand_doc["title"].lower())
                        ct_clean = re.sub(r"\s+m\.?(?:v|m|fl)\.?$", "", ct_clean).strip()
                        stop = {"lov", "loven", "lovens", "om", "af", "til", "for", "og", "ved", "den", "det", "samt", "bekendtgørelse", "visse", "andre", "m"}
                        lp_toks = {w for w in re.findall(r"[a-zæøå]{3,}", lp_clean) if w not in stop}
                        ct_toks = {w for w in re.findall(r"[a-zæøå]{3,}", ct_clean) if w not in stop}
                        overlap = len(lp_toks & ct_toks) / max(1, min(len(lp_toks), len(ct_toks))) if lp_toks and ct_toks else 0.0
                        if (len(lp_clean) >= 12 and lp_clean in ct_clean) or (len(lp_toks) >= 2 and overlap >= 0.75):
                            target_accn = cand_doc["accn"]
                            res_method = "layer1_meta_concerns_match"

            if target_accn is None:
                summary_stats["preamble_clauses_enabling_law_absent_or_unresolved"] += 1
                absent_law_records.append({
                    "bek_accn": accn,
                    "bek_short": pdoc["shortName"],
                    "bek_eli": pdoc["eli"],
                    "bek_title": pdoc["title"],
                    "law_phrase": cl["law_phrase"],
                    "cited_kind": cl["cited_kind"],
                    "cited_num": cl["cited_num"],
                    "cited_date": cl["cited_date"],
                    "para_count": len(cl["para_refs"]),
                    "meta_concerns": meta_concerns,
                    "bek_has_unconsolidated_amendments": bool(meta_changes),
                    "bek_change_count": len(meta_changes),
                    "raw_clause": cl["raw_clause"],
                })
                continue

            resolved_parent_accns.add(target_accn)
            tdoc = doc_by_accn[target_accn]
            tdt = date_by_accn.get(target_accn)

            if tdoc["parseMode"] not in ("xml", "html_fallback") or not tdoc["paras"]:
                summary_stats["preamble_clauses_target_unparsed_skipped"] += 1
                continue

            # Determine temporal / consolidation relationship between BEK clause and corpus target T
            cited_dt = date.fromisoformat(cl["cited_date"]) if cl["cited_date"] else None
            amend_dates = [date.fromisoformat(a["date"]) for a in cl["amendments"] if a.get("date")]

            is_post_corpus_amendment = False
            if tdt is not None:
                if any(ad > tdt for ad in amend_dates):
                    is_post_corpus_amendment = True
                elif cl["has_amendment_clause"] and (bek_dt is not None and bek_dt > tdt) and (cited_dt is None or cited_dt <= tdt):
                    is_post_corpus_amendment = True
                elif tdoc["docType"] == "LOVH" and bek_dt is not None and bek_dt > tdt and cl["has_amendment_clause"]:
                    is_post_corpus_amendment = True

            is_successor_lovh = (
                tdoc["docType"] == "LOVH"
                and tdt is not None
                and bek_dt is not None
                and tdt > bek_dt
            )
            is_same_version = (
                cited_kny is not None
                and registry["by_num_year"].get(cited_kny) == target_accn
                and not is_post_corpus_amendment
            )

            # Check each (para, stk) in the enabling clause against target BST (expanding §§ ranges!)
            t_texts = get_target_texts(target_accn) if tdoc["parseMode"] == "xml" else {}

            expanded_refs: list[tuple[str, int, bool]] = []
            for pref in cl["para_refs"]:
                expanded_refs.extend(expand_para_ref_against_target(pref, tdoc["paras"]))

            for p_key, s_num, is_rng in expanded_refs:
                summary_stats["preamble_para_refs_checked"] += 1
                pinfo = lookup_para_with_range_expansion(tdoc, target_accn, p_key)

                fault_reason = None
                if pinfo is None:
                    fault_reason = "missing_para"
                elif pinfo["status"] == "repealed":
                    fault_reason = "repealed_para"
                elif s_num > 0 and s_num in pinfo.get("repealedStks", []):
                    fault_reason = "repealed_stk"
                elif s_num > 0 and pinfo.get("maxStk", 0) > 0 and s_num > pinfo["maxStk"]:
                    fault_reason = "stk_out_of_range"

                if fault_reason is None:
                    summary_stats["preamble_para_refs_ok"] += 1
                    # Check if this active enabling §/stk contains penal delegation language
                    pt_map = t_texts.get(p_key, {})
                    pt_txt = pt_map.get(s_num, pt_map.get(0, "")) if s_num > 0 else pt_map.get(0, "")
                    has_penal_deleg = bool(pt_txt and RE_STATUTE_PENAL_DELEG.search(pt_txt))
                    if has_penal_deleg:
                        bek_active_penal_deleg_hits += 1
                    bek_ok_refs.append({
                        "target_accn": target_accn,
                        "target_para": p_key,
                        "target_stk": s_num,
                        "has_penal_deleg_text": has_penal_deleg,
                    })
                else:
                    tmeta = get_target_meta(target_accn)
                    bek_comm_dt = get_bek_commence(accn)
                    orig_dt = tmeta["original_commencement_date"]
                    preds = tmeta["repealed_predecessors"]
                    def_amends = tmeta["deferred_amendments"]

                    # Check consolidated successor LBKH / carve-out (Fix 2)
                    successor_subtype = None
                    successor_evidence = None
                    if is_successor_lovh:
                        successor_subtype = "successor_lovh"
                        successor_evidence = f"Replacement LOVH {tdoc['shortName']} enacted after BEK {pdoc['shortName']}"
                    elif tdoc["docType"] == "LBKH":
                        exact_pred = next(
                            (pr for pr in preds if cited_kny is not None and (pr["kind"], pr["num"], pr["year"]) == cited_kny),
                            None,
                        )
                        pre_orig_bek = (orig_dt is not None and bek_dt is not None and (orig_dt - bek_dt).days > 365)
                        pre_orig_lbk_cite = (orig_dt is not None and cited_dt is not None and cl["cited_kind"] == "LBK" and cited_dt < orig_dt)
                        pre_orig_lov_cite = (orig_dt is not None and cited_dt is not None and cl["cited_kind"] == "LOV" and (orig_dt - cited_dt).days > 400)
                        pre_pred_dt_hit = next(
                            (
                                pr for pr in preds
                                if pr["date"] is not None and (
                                    (bek_dt is not None and bek_dt <= date.fromisoformat(pr["date"]))
                                    or (cited_dt is not None and cited_dt <= date.fromisoformat(pr["date"]))
                                )
                            ),
                            None,
                        )
                        if exact_pred is not None:
                            successor_subtype = "carved_out_predecessor_lbkh" if exact_pred["is_carveout"] else "consolidated_successor_lbkh"
                            successor_evidence = exact_pred["snippet"]
                        elif pre_orig_bek or pre_orig_lbk_cite or pre_orig_lov_cite or pre_pred_dt_hit is not None:
                            successor_subtype = "consolidated_successor_lbkh"
                            if orig_dt is not None:
                                successor_evidence = f"Consolidated replacement Act originally commenced {orig_dt.isoformat()}"
                            elif pre_pred_dt_hit is not None:
                                successor_evidence = pre_pred_dt_hit["snippet"]

                    # Check deferred-commencement skew from target <Indledning> "er ikke indarbejdet" (Fix 3)
                    deferred_evidence = None
                    is_preamble_citation_omission = False
                    if def_amends:
                        bek_am_keys = {(a["num"], a["date"]) for a in cl["amendments"]}
                        bek_am_nums = {a["num"] for a in cl["amendments"]}
                        for da in def_amends:
                            am_cited = (da["num"], da["date"]) in bek_am_keys or (da["date"] is None and da["num"] in bek_am_nums)
                            fut_dts = [date.fromisoformat(d) for d in da["future_commence_dates"]]
                            # Verify temporal consistency: if the deferred amendment has explicit future commencement date(s),
                            # an older BEK that already took effect years earlier is NOT explained by a later-commencing part.
                            temporally_consistent = (
                                da["ministerial_commencement"]
                                or not fut_dts
                                or (bek_comm_dt is not None and bek_comm_dt >= min(fut_dts))
                                or (bek_comm_dt is None and bek_dt is not None and tdt is not None and (tdt - bek_dt).days <= 365)
                            )
                            if am_cited and temporally_consistent:
                                deferred_evidence = da["snippet"]
                                break
                            if (
                                bek_comm_dt is not None
                                and tdt is not None
                                and bek_comm_dt > tdt
                                and bek_comm_dt.isoformat() in da["future_commence_dates"]
                            ):
                                deferred_evidence = da["snippet"]
                                break
                        if (
                            deferred_evidence is None
                            and is_same_version
                            and bek_dt is not None
                            and tdt is not None
                            and bek_dt > tdt
                            and fault_reason == "missing_para"
                        ):
                            deferred_evidence = def_amends[0]["snippet"]
                            is_preamble_citation_omission = True

                    # Check explicit transitional savings clauses ("forbliver i kraft", same-Act & cross-Act) (Fix 4)
                    savings_hits = []
                    for se in savings_index["by_para"].get((target_accn, p_key), []):
                        if se["saved_stk"] == 0 or s_num == 0 or se["saved_stk"] == s_num:
                            savings_hits.append(se)
                    if not savings_hits and cited_kny is not None:
                        bkey = (target_accn, cited_kny[0], cited_kny[1], cited_kny[2])
                        for bse in savings_index["blanket_by_lbk"].get(bkey, []):
                            savings_hits.append(bse)

                    # Check explicit stk. renumbering notes in target <Ikraft> (Fix 4)
                    renum_hits = []
                    if fault_reason == "stk_out_of_range":
                        for rn in tmeta["stk_renumberings"].get(p_key, []):
                            if rn["old_start"] <= s_num <= rn["old_end"]:
                                renum_hits.append(rn)

                    # Final classification (strict exclusion of skew, successor Acts, deferred commencement, saved/renumbered)
                    if is_post_corpus_amendment:
                        skew_cat = "post_corpus_amendment_skew"
                    elif deferred_evidence is not None:
                        skew_cat = "deferred_commencement_skew"
                    elif successor_subtype is not None:
                        skew_cat = "successor_act_replacement"
                    elif savings_hits:
                        skew_cat = "saved_by_transitional_clause"
                    elif renum_hits:
                        skew_cat = "stk_renumbered_in_ikraft"
                    elif is_same_version:
                        skew_cat = "same_version_defect"
                    else:
                        skew_cat = "post_enactment_repeal_or_shift"

                    rec = {
                        "source_layer": "Layer2_Preamble_I_Medfoer_Af",
                        "site": "Indledning (I medfør af)",
                        "bek_accn": accn,
                        "bek_short": pdoc["shortName"],
                        "bek_eli": pdoc["eli"],
                        "bek_title": pdoc["title"],
                        "bek_date": bek_dt.isoformat() if bek_dt else None,
                        "bek_commencement_date": bek_comm_dt.isoformat() if bek_comm_dt else None,
                        "bek_parse_mode": pdoc["parseMode"],
                        "bek_has_unconsolidated_amendments": bool(meta_changes),
                        "bek_change_count": len(meta_changes),
                        "bek_change_refs": meta_changes,
                        "bek_penal_snippet": penal_provs[0]["text"][:260],
                        "law_phrase": cl["law_phrase"],
                        "resolution_method": res_method,
                        "target_accn": target_accn,
                        "target_doc_type": tdoc["docType"],
                        "target_short": tdoc["shortName"],
                        "target_eli": tdoc["eli"],
                        "target_title": tdoc["title"],
                        "target_date": tdt.isoformat() if tdt else None,
                        "target_original_commencement_date": orig_dt.isoformat() if orig_dt else None,
                        "target_parse_mode": tdoc["parseMode"],
                        "target_para": p_key,
                        "target_stk": s_num,
                        "target_para_info": pinfo,
                        "is_range": is_rng,
                        "fault_reason": fault_reason,
                        "temporal_category": skew_cat,
                        "successor_subtype": successor_subtype,
                        "successor_evidence": successor_evidence,
                        "deferred_evidence": deferred_evidence,
                        "is_preamble_citation_omission": is_preamble_citation_omission,
                        "transitional_savings": savings_hits[:3],
                        "stk_renumberings": renum_hits[:3],
                        "cited_kind": cl["cited_kind"],
                        "cited_num": cl["cited_num"],
                        "cited_date": cl["cited_date"],
                        "amendments": cl["amendments"],
                        "layer1_meta_concerns_match": target_accn in concerns_in_corpus,
                        "raw_clause": cl["raw_clause"],
                    }
                    summary_stats[f"fault_total_{fault_reason}"] += 1
                    summary_stats[f"fault_cat_{skew_cat}"] += 1

                    if skew_cat == "post_corpus_amendment_skew":
                        skew_excluded.append(rec)
                    elif skew_cat == "deferred_commencement_skew":
                        deferred_commencement_excluded.append(rec)
                    elif skew_cat == "successor_act_replacement":
                        successor_act_excluded.append(rec)
                    elif skew_cat in ("saved_by_transitional_clause", "stk_renumbered_in_ikraft"):
                        transitional_saved_or_renumbered.append(rec)
                    else:
                        all_faults.append(rec)

            clause_results.append({
                "law_phrase": cl["law_phrase"],
                "target_accn": target_accn,
                "resolution_method": res_method,
                "para_count": len(cl["para_refs"]),
            })

        # Step 2C: Explicit statutory § citations INSIDE penal provisions
        single_parent = next(iter(resolved_parent_accns)) if len(resolved_parent_accns) == 1 else None
        penal_ext_refs = extract_penal_clause_statute_refs(penal_provs, single_parent, registry)
        for pr in penal_ext_refs:
            taccn = pr["target_accn"]
            if not taccn or taccn not in doc_by_accn:
                summary_stats["penal_clause_ext_refs_unresolved"] += 1
                continue
            tdoc = doc_by_accn[taccn]
            if tdoc["parseMode"] not in ("xml", "html_fallback") or not tdoc["paras"]:
                continue
            summary_stats["penal_clause_ext_refs_checked"] += 1
            pinfo = lookup_para_with_range_expansion(tdoc, taccn, pr["target_para"])
            fault_reason = None
            if pinfo is None:
                fault_reason = "missing_para"
            elif pinfo["status"] == "repealed":
                fault_reason = "repealed_para"
            elif pr["target_stk"] > 0 and pr["target_stk"] in pinfo.get("repealedStks", []):
                fault_reason = "repealed_stk"
            elif pr["target_stk"] > 0 and pinfo.get("maxStk", 0) > 0 and pr["target_stk"] > pinfo["maxStk"]:
                fault_reason = "stk_out_of_range"

            if fault_reason is None:
                summary_stats["penal_clause_ext_refs_ok"] += 1
            else:
                tdt = date_by_accn.get(taccn)
                is_succ = (tdoc["docType"] == "LOVH" and tdt is not None and bek_dt is not None and tdt > bek_dt)
                skew_cat = "successor_act_replacement" if is_succ else "post_enactment_repeal_or_shift"
                rec = {
                    "source_layer": "Layer2_PenalClause_ExplicitRef",
                    "site": pr["site"],
                    "bek_accn": accn,
                    "bek_short": pdoc["shortName"],
                    "bek_eli": pdoc["eli"],
                    "bek_title": pdoc["title"],
                    "bek_date": bek_dt.isoformat() if bek_dt else None,
                    "bek_commencement_date": None,
                    "bek_parse_mode": pdoc["parseMode"],
                    "bek_has_unconsolidated_amendments": bool(meta_changes),
                    "bek_change_count": len(meta_changes),
                    "bek_change_refs": meta_changes,
                    "bek_penal_snippet": pr["snippet"],
                    "law_phrase": pr["law_phrase"],
                    "resolution_method": pr["resolution_method"],
                    "target_accn": taccn,
                    "target_doc_type": tdoc["docType"],
                    "target_short": tdoc["shortName"],
                    "target_eli": tdoc["eli"],
                    "target_title": tdoc["title"],
                    "target_date": tdt.isoformat() if tdt else None,
                    "target_original_commencement_date": None,
                    "target_parse_mode": tdoc["parseMode"],
                    "target_para": pr["target_para"],
                    "target_stk": pr["target_stk"],
                    "target_para_info": pinfo,
                    "is_range": pr["is_range"],
                    "fault_reason": fault_reason,
                    "temporal_category": skew_cat,
                    "successor_subtype": "successor_lovh" if is_succ else None,
                    "successor_evidence": None,
                    "deferred_evidence": None,
                    "is_preamble_citation_omission": False,
                    "transitional_savings": [],
                    "stk_renumberings": [],
                    "cited_kind": None,
                    "cited_num": None,
                    "cited_date": None,
                    "amendments": [],
                    "layer1_meta_concerns_match": taccn in concerns_in_corpus,
                    "raw_clause": pr["snippet"],
                }
                summary_stats[f"penal_clause_fault_{fault_reason}"] += 1
                if is_succ:
                    successor_act_excluded.append(rec)
                else:
                    all_faults.append(rec)

        penal_bek_records.append({
            "bek_accn": accn,
            "bek_short": pdoc["shortName"],
            "bek_eli": pdoc["eli"],
            "bek_title": pdoc["title"],
            "parse_mode": pdoc["parseMode"],
            "meta_concerns": meta_concerns,
            "bek_has_unconsolidated_amendments": bool(meta_changes),
            "bek_change_count": len(meta_changes),
            "penal_provision_count": len(penal_provs),
            "parsed_clause_count": len(clause_results),
            "ok_ref_count": len(bek_ok_refs),
            "active_penal_deleg_hits": bek_active_penal_deleg_hits,
        })

    # Attach BEK-level penal-delegation status & explicit non-penal admin stk shift flag to every fault
    penal_hit_by_bek = {r["bek_accn"]: r["active_penal_deleg_hits"] for r in penal_bek_records}
    for bucket in (all_faults, skew_excluded, successor_act_excluded, deferred_commencement_excluded, transitional_saved_or_renumbered):
        for fl in bucket:
            fl["bek_has_other_active_penal_deleg_para"] = penal_hit_by_bek.get(fl["bek_accn"], 0) > 0
            fl["is_nonpenal_admin_stk_shift"] = bool(
                fl["target_accn"] == "A20240023029"
                and fl["target_para"] == "7"
                and fl["target_stk"] == 4
                and fl["fault_reason"] == "stk_out_of_range"
                and fl["bek_has_other_active_penal_deleg_para"]
            )

    summary_stats["actionable_faults_count"] = len(all_faults)
    summary_stats["actionable_distinct_beks"] = len({f["bek_accn"] for f in all_faults})
    summary_stats["actionable_distinct_targets"] = len({f["target_accn"] for f in all_faults})
    summary_stats["actionable_unamended_faults_count"] = sum(
        1 for f in all_faults if not f["bek_has_unconsolidated_amendments"]
    )
    summary_stats["actionable_unamended_distinct_beks"] = len(
        {f["bek_accn"] for f in all_faults if not f["bek_has_unconsolidated_amendments"]}
    )
    summary_stats["actionable_with_change_refs_faults_count"] = sum(
        1 for f in all_faults if f["bek_has_unconsolidated_amendments"]
    )
    summary_stats["actionable_with_change_refs_distinct_beks"] = len(
        {f["bek_accn"] for f in all_faults if f["bek_has_unconsolidated_amendments"]}
    )
    summary_stats["actionable_no_other_penal_deleg_para_faults"] = sum(
        1 for f in all_faults if not f["bek_has_other_active_penal_deleg_para"]
    )
    summary_stats["actionable_no_other_penal_deleg_unamended_faults"] = sum(
        1 for f in all_faults
        if not f["bek_has_other_active_penal_deleg_para"] and not f["bek_has_unconsolidated_amendments"]
    )
    summary_stats["actionable_nonpenal_admin_stk_shift_count"] = sum(
        1 for f in all_faults if f["is_nonpenal_admin_stk_shift"]
    )
    summary_stats["actionable_excluding_nonpenal_admin_stk_shift_count"] = sum(
        1 for f in all_faults if not f["is_nonpenal_admin_stk_shift"]
    )
    summary_stats["skew_excluded_count"] = len(skew_excluded)
    summary_stats["skew_excluded_distinct_beks"] = len({f["bek_accn"] for f in skew_excluded})
    summary_stats["successor_act_excluded_count"] = len(successor_act_excluded)
    summary_stats["successor_act_excluded_distinct_beks"] = len({f["bek_accn"] for f in successor_act_excluded})
    summary_stats["successor_act_excluded_lovh_count"] = sum(
        1 for f in successor_act_excluded if f["successor_subtype"] == "successor_lovh"
    )
    summary_stats["successor_act_excluded_lbkh_count"] = sum(
        1 for f in successor_act_excluded if f["successor_subtype"] != "successor_lovh"
    )
    summary_stats["deferred_commencement_excluded_count"] = len(deferred_commencement_excluded)
    summary_stats["deferred_commencement_excluded_distinct_beks"] = len(
        {f["bek_accn"] for f in deferred_commencement_excluded}
    )
    summary_stats["transitional_saved_or_renumbered_count"] = len(transitional_saved_or_renumbered)
    summary_stats["transitional_saved_or_renumbered_distinct_beks"] = len(
        {f["bek_accn"] for f in transitional_saved_or_renumbered}
    )
    summary_stats["absent_enabling_law_clauses"] = len(absent_law_records)

    lean_info = {}
    if generate_lean:
        lean_info = generate_lean_project(all_faults, doc_by_accn)

    result = {
        "summary": dict(summary_stats),
        "lean_generation": lean_info,
        "actionable_faults": all_faults,
        "skew_excluded_faults": skew_excluded,
        "successor_act_excluded_faults": successor_act_excluded,
        "deferred_commencement_excluded_faults": deferred_commencement_excluded,
        "transitional_saved_or_renumbered_faults": transitional_saved_or_renumbered,
        "absent_enabling_laws": absent_law_records,
    }
    AUDIT_JSON_PATH.write_text(
        json.dumps(result, indent=2, ensure_ascii=False) + "\n", encoding="utf-8"
    )
    print(json.dumps({"summary": dict(summary_stats), "lean_generation": lean_info}, indent=2, ensure_ascii=False))
    return result


def main() -> None:
    ap = argparse.ArgumentParser(description="Track 9 Kernel-Proved Structural Hjemmelskontrol Audit")
    ap.add_argument("--no-lean", action="store_true", help="Skip generating Lean 4 project")
    args = ap.parse_args()
    run_audit(generate_lean=not args.no_lean)


if __name__ == "__main__":
    main()
