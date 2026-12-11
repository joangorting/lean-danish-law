#!/usr/bin/env python3
"""
Track 10 — Nationalt Definitionsatlas (v2.0.0 Integrated & Hardened)
====================================================================
Deterministic structural extraction of Danish statutory legal definitions
across all 10,142 in-force Lex Dania XML (+ pre-2008 HTML fallback) documents
in `data/`.

Strict epistemic boundary:
  - Layer 1 (official data): AccessionNumber, ELI URL, DocumentType, Ressort,
    Paragraf/Stk/Indentatio structural hierarchy from Retsinformation.dk XML
    and `data/manifest_tier2.json`, plus Track 8's kernel-verified `DK / GL / FO`
    realm partition (`results/v2/realm_partition_map.json`).
  - Layer 2 (deterministic parser & divergence metrics): Rule-based extraction
    of statutory definition clauses ('I denne lov/bekendtgørelse forstås ved...',
    'Ved X forstås...'), conservative idempotent Danish term normalization,
    canonical Track 8 realm alignment (`DK` / `GL` / `FO`), active-first
    cross-version deduplication (preventing superseded LOVH/BEKH editions from
    double-counting frequencies), red-team exclusions (dormant chapters,
    future-dated acts, temporary COVID-19 compensation schemes, repealed-in-snapshot
    acts, document-local shorthand aliases, pure citation forwarding), and
    deterministic Jaccard/containment token overlap & length-delta scoring.
  - Zero LLM scoring. All divergence candidates are labeled
    'kræver juridisk review'.
"""
from __future__ import annotations

import argparse
import csv
import hashlib
import html as html_lib
import json
import math
import re
import sys
import xml.etree.ElementTree as ET
from collections import Counter, defaultdict
from itertools import combinations
from pathlib import Path
from typing import Any

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))
import common  # noqa: E402

REPO_ROOT = common.REPO_ROOT
DATA_DIR = common.DATA_DIR
MANIFEST_PATH = common.MANIFEST_TIER2_PATH
XML_DIR = common.XML_CACHE_DIR
HTML_DIR = common.HTML_FALLBACK_DIR
RESULTS_V2_DIR = common.RESULTS_V2_DIR
DEFAULT_ATLAS_PATH = DATA_DIR / "definitions_atlas.json"

_REALM_MAP_CACHE: dict[str, str] | None = None


def get_canonical_realm_map() -> dict[str, str]:
    global _REALM_MAP_CACHE
    if _REALM_MAP_CACHE is None:
        _REALM_MAP_CACHE = common.load_realm_partition_map()
    return _REALM_MAP_CACHE

# ---------------------------------------------------------------------------
# Layer 1 XML helpers (aligned with tools/parse_xml.py)
# ---------------------------------------------------------------------------

EXCLUDED_XML_ANCESTORS = {"Ikraft", "Bilag", "AendringNyTekst", "Aendring", "Nota"}

RE_INVISIBLE = re.compile(r"[\u200b\u200c\u200d\ufeff\u00ad]")
RE_WS = re.compile(r"\s+")
RE_PARA_SINGLE = re.compile(r"^§§?\s*(\d+)\s*([a-zæøå])?(?:\s*[\.,:;])?$", re.I)
RE_PARA_RANGE = re.compile(
    r"^§§?\s*(\d+)\s*([a-z])?\s*[-–—]\s*(\d+)\s*([a-z])?(?:\s*[\.,:;])?$", re.I
)
RE_PARA_PAIR = re.compile(
    r"^§§?\s*(\d+)\s*([a-z])?\s+og\s+(?:§\s*)?(\d+)\s*([a-z])?(?:\s*[\.,:;])?$", re.I
)
RE_STK_EXP = re.compile(r"^Stk\.\s*(\d+)(?:\s*[-–—]\s*(\d+))?\.?$", re.I)
RE_REPEALED_TEXT = re.compile(
    r"^(?:Stk\.\s*\d+(?:\s*[-–—]\s*\d+)?\.?\s*)?\((?:Ophævet|Udeladt|Bortfaldet)\)\.?$",
    re.I,
)


def norm_ws(s: str) -> str:
    s = RE_INVISIBLE.sub("", s)
    return RE_WS.sub(" ", s.replace("\xa0", " ")).strip()


def has_soft_hyphen(s: str) -> bool:
    return "\u00ad" in s


def norm_para_key(num: str, letter: str | None = None) -> str:
    n = str(int(num))
    return f"{n} {letter.lower()}" if letter else n


def expand_para_header(exp_text: str) -> list[str]:
    s = norm_ws(exp_text).rstrip(".,:;")
    m = RE_PARA_SINGLE.match(s)
    if m:
        return [norm_para_key(m.group(1), m.group(2))]
    m = RE_PARA_PAIR.match(s)
    if m:
        return [norm_para_key(m.group(1), m.group(2)), norm_para_key(m.group(3), m.group(4))]
    m = RE_PARA_RANGE.match(s)
    if m:
        return [norm_para_key(m.group(1), m.group(2))]
    m2 = re.match(r"^§§?\s*(\d+)\s*([a-z])?\b", s, re.I)
    if m2:
        return [norm_para_key(m2.group(1), m2.group(2))]
    return []


def text_without_nota(el: ET.Element) -> str:
    """Recursively extract element text while excluding <Nota> footnotes."""
    parts: list[str] = []
    if el.tag == "Nota":
        return ""
    if el.text:
        parts.append(el.text)
    for child in el:
        if child.tag != "Nota":
            parts.append(text_without_nota(child))
        if child.tail:
            parts.append(child.tail)
    return "".join(parts)


def text_of_element_lines(el: ET.Element) -> str:
    """Extract readable text from an element inserting spaces between Linea/Exitus blocks."""
    if el.tag == "Nota":
        return ""
    if el.tag in ("Linea", "Exitus", "Indentatio"):
        parts: list[str] = []
        if el.text and el.text.strip():
            parts.append(el.text)
        for ch in el:
            if ch.tag == "Nota":
                continue
            sub = text_of_element_lines(ch)
            if sub:
                parts.append(sub)
            if ch.tail and ch.tail.strip():
                parts.append(ch.tail)
        return " ".join(parts)
    return text_without_nota(el)


def is_repealed_body(text: str) -> bool:
    t = norm_ws(text)
    if not t:
        return False
    if RE_REPEALED_TEXT.match(t):
        return True
    tl = t.lower()
    return tl in (
        "(ophævet)", "(ophævet).", "(udeladt)", "(udeladt).", "(bortfaldet)", "(bortfaldet)."
    )


# ---------------------------------------------------------------------------
# Canonical Ressort Map (Red-team guard against cabinet rename inflation)
# ---------------------------------------------------------------------------

CANONICAL_RESSORT_MAP: dict[str, str] = {
    "Socialministeriet": "Social- og Boligministeriet",
    "Børne-, Ældre- og Boligministeriet": "Social- og Boligministeriet",
    "Ministeriet for Børn, Ligestilling, Integration og Sociale Forhold": "Social- og Boligministeriet",
    "Beskæftigelsesministeriet": "Beskæftigelses- og Ligestillingsministeriet",
    "Undervisningsministeriet": "Børne- og Undervisningsministeriet",
    "Erhvervs- og Vækstministeriet": "Erhvervsministeriet",
    "Fødevareministeriet": "Ministeriet for Fødevarer, Landbrug og Fiskeri",
    "Ministeriet for Sundhed og Forebyggelse": "Sundheds- og Kirkeministeriet",
    "Transportministeriet": "By-, Land- og Transportministeriet",
    "By-, Land- og Kirkeministeriet": "By-, Land- og Transportministeriet",
}


def canonicalize_ressort(ressort_raw: str) -> str:
    r = norm_ws(ressort_raw)
    if not r:
        return "Ukendt ressort"
    return CANONICAL_RESSORT_MAP.get(r, r)


# ---------------------------------------------------------------------------
# Phase C Red-Team Filters: Territorial Realm, Temporal Status, Crisis Schemes,
# Dormant Chapters, Repealed-in-Snapshot, Shorthand Aliases
# ---------------------------------------------------------------------------

RE_EXPLICIT_DK_SCOPE = re.compile(
    r"\b(?:for\s+danmark|i\s+danmark|her\s+i\s+landet|til\s+danmark|mellem\s+danmark"
    r"|på\s+dansk\s+og\s+(?:grønlandsk|færøsk)|i\s+dansk\s+og\s+(?:grønlandsk|færøsk))\b",
    re.I,
)
RE_REALM_GL = re.compile(
    r"\b(?:(?:for|i|ved|på)\s+grønland|(?:for|i)\s+(?:det\s+)?grønlandske"
    r"|(?:ikrafttræden|sat\s+i\s+kraft)\s+for\s+grønland"
    r"|grønlands\s+(?:hjemmestyre|selvstyre|landsstyre|landsting|landskasse))\b",
    re.I,
)
RE_REALM_FO = re.compile(
    r"\b(?:(?:for|i|ved|på)\s+færøerne|(?:for|i)\s+(?:det\s+)?færøske"
    r"|(?:ikrafttræden|sat\s+i\s+kraft)\s+for\s+færøerne"
    r"|færøernes\s+(?:hjemmestyre|lagting|landsstyre))\b",
    re.I,
)


def detect_territorial_realm(doc_meta: dict[str, Any], realm_map: dict[str, str] | None = None) -> str:
    """
    Canonical territorial realm classification within Rigsfællesskabet:
      1. If `doc_meta['accn']` is in Track 8's kernel-verified `DK / GL / FO`
         partition (`results/v2/realm_partition_map.json`), return that exact
         authoritative realm (single source of truth across all v2 tracks).
      2. Regex fallback ONLY for synthetic/out-of-corpus unit-test inputs.
    """
    accn = doc_meta.get("accn") or ""
    rmap = realm_map if realm_map is not None else get_canonical_realm_map()
    if accn and accn in rmap:
        return rmap[accn]

    text = f"{doc_meta.get('title', '')} {doc_meta.get('popularTitle', '')}"
    if RE_EXPLICIT_DK_SCOPE.search(text):
        return "DK"
    is_gl = bool(RE_REALM_GL.search(text))
    is_fo = bool(RE_REALM_FO.search(text))
    if is_gl and is_fo:
        return "GL+FO"
    if is_gl:
        return "GL"
    if is_fo:
        return "FO"
    return "DK"


def norm_instrument_family_title(title: str) -> str:
    """Normalize an instrument title for active-DK cross-version deduplication."""
    s = norm_ws(title).lower()
    s = re.sub(r"^(?:bekendtgørelse|lovbekendtgørelse|datasammenskrivning)\s+af\s+", "", s)
    s = re.sub(r"\(\*\s*\d+\)", "", s)
    s = re.sub(r"[.,;:]+$", "", s)
    return norm_ws(s)


def _edition_rank_key(doc_meta: dict[str, Any]) -> tuple[str, int, str]:
    """Deterministic preference key for selecting the latest active edition within a title family."""
    sk = parse_short_name_key(doc_meta.get("shortName", ""))
    iso_date = sk[2] if sk else "0000-00-00"
    eli_code = (doc_meta.get("documentTypeEliCode") or "").upper()
    type_prio = {"LBKH": 3, "DSKH": 2, "LOVH": 1, "BEKH": 1, "ANDH": 0}.get(eli_code, 0)
    return (iso_date, type_prio, doc_meta.get("accn", ""))


def identify_superseded_active_editions(
    files: list[dict[str, Any]],
    *,
    future_accns: set[str],
    repealed_accns: set[str],
    realm_map: dict[str, str],
) -> dict[str, str]:
    """
    Reconcile multi-version active-DK instrument families (e.g. original LOVH + consolidated
    LBKH, or multiple reissued BEKH editions with identical normalized titles).
    Operates strictly on active DK docs (non-future, non-repealed, non-COVID) so future-dated
    ordinances can NEVER evict currently-in-force editions.
    Returns {superseded_accn: winning_accn}.
    """
    by_family: dict[str, list[dict[str, Any]]] = defaultdict(list)
    for f in files:
        accn = f["accn"]
        if realm_map.get(accn) != "DK":
            continue
        if accn in future_accns or accn in repealed_accns or is_temporary_crisis_scheme(f):
            continue
        nt = norm_instrument_family_title(f.get("title", ""))
        if not nt:
            continue
        by_family[nt].append(f)

    superseded: dict[str, str] = {}
    for nt, group in by_family.items():
        if len(group) <= 1:
            continue
        ordered = sorted(group, key=_edition_rank_key)
        winner = ordered[-1]
        for older in ordered[:-1]:
            superseded[older["accn"]] = winner["accn"]
    return superseded


RE_COVID_CRISIS_SCHEME = re.compile(
    r"(?:"
    r"(?:midlertidig\s+)?(?:løn)?kompensationsordning"
    r"|kompensation\s+for\s+(?:faste\s+omkostninger|tab\s+ved\s+aflysning|faktiske\s+omkostninger|selvstændige|freelancere|sæsonafhængige|arrangører)"
    r"|(?:nødpulje|aktivitetspulje|omstillingspulje|hjælpepakke)"
    r").*(?:covid-?19|coronavirus|coronakris)"
    r"|(?:covid-?19|coronavirus|coronakris).*(?:"
    r"(?:midlertidig\s+)?(?:løn)?kompensationsordning"
    r"|kompensation\s+for\s+(?:faste\s+omkostninger|tab|faktiske\s+omkostninger)"
    r"|nødpulje|aktivitetspulje|omstillingspulje|hjælpepakke"
    r")",
    re.I,
)
RE_COVID_GENERIC_TEMP_AID = re.compile(
    r"\b(?:kompensation|kompensationsordning|lønkompensation|tilskudspulje|nødpulje|garantiordning)\b.*\b(?:covid-?19|coronavirus)\b"
    r"|\b(?:covid-?19|coronavirus)\b.*\b(?:kompensation|kompensationsordning|lønkompensation|tilskudspulje|nødpulje|garantiordning)\b",
    re.I,
)


def is_temporary_crisis_scheme(doc_meta: dict[str, Any]) -> bool:
    """Detect defunct temporary COVID-19 compensation/aid ordinances retained only for slutafregning."""
    title = norm_ws(f"{doc_meta.get('title', '')} {doc_meta.get('popularTitle', '')}")
    return bool(RE_COVID_CRISIS_SCHEME.search(title) or RE_COVID_GENERIC_TEMP_AID.search(title))


DANISH_MONTHS: dict[str, int] = {
    "januar": 1, "februar": 2, "marts": 3, "april": 4, "maj": 5, "juni": 6,
    "juli": 7, "august": 8, "september": 9, "oktober": 10, "november": 11, "december": 12,
}

RE_COMMENCE_DATE = re.compile(
    r"\b(?:Bekendtgørelsen|Loven|Anordningen)\s+træder\s+i\s+kraft\s+(?:den\s+)?"
    r"(\d{1,2})\.\s*(januar|februar|marts|april|maj|juni|juli|august|september|oktober|november|december)\s+(\d{4})\b",
    re.I,
)

RE_REPEAL_CLAUSE = re.compile(
    r"\b(lovbekendtgørelse|bekendtgørelse|lov)\s+nr\.\s*(\d+)\s+af\s+"
    r"(\d{1,2})\.\s*(januar|februar|marts|april|maj|juni|juli|august|september|oktober|november|december)\s+(\d{4})"
    r"(?:,\s*som\s+ændret[^.,;]{0,80})?\s*,?\s*ophæves\b",
    re.I,
)

RE_DORMANT_CHAPTER_HEADER = re.compile(r"\((?:Udelades|Ophævet|Bortfaldet)\)", re.I)

# Document-local shorthand aliases (e.g., "Forordning: EU-forordning 536/2014")
# Excluded from conceptual fragmentation rankings and ressort_matrix.csv.
SHORTHAND_ALIAS_TERMS: set[str] = {
    "lov",
    "loven",
    "forordning",
    "forordningen",
    "forordninger",
    "eu-forordning",
    "eu-forordningen",
    "grundforordning",
    "grundforordningen",
    "gennemførelsesforordning",
    "gennemførelsesforordningen",
    "direktiv",
    "direktivet",
    "rammedirektiv",
    "rammedirektivet",
    "konvention",
    "konventionen",
    "bekendtgørelse",
    "bekendtgørelsen",
    "anordning",
    "anordningen",
    "traktat",
    "traktaten",
    "styrelsen",
    "ministeren",
    "tilsynet",
    "nævnet",
    "agenturet",
    "kommissionen",
    "rådet",
}


def extract_commencement_date(root: ET.Element, doc_type: str) -> str:
    """
    For primary acts (Lov, Bekendtgørelse, Anordning — NOT Lovbekendtgørelse whose
    <Ikraft> embeds amending acts), extract primary commencement date YYYY-MM-DD
    from the final paragraphs of <DokumentIndhold>.
    """
    if doc_type == "Lovbekendtgørelse":
        return ""
    body = root.find("DokumentIndhold")
    if body is None:
        return ""
    parent_map = {c: p for p in body.iter() for c in p}
    pars = []
    for p in body.findall(".//Paragraf"):
        cur = p
        excluded = False
        while cur in parent_map:
            cur = parent_map[cur]
            if cur.tag in EXCLUDED_XML_ANCESTORS:
                excluded = True
                break
        if not excluded:
            pars.append(p)
    for p in pars[-8:]:
        txt = norm_ws("".join(p.itertext()))
        m = RE_COMMENCE_DATE.search(txt)
        if m:
            d = int(m.group(1))
            mon = DANISH_MONTHS[m.group(2).lower()]
            y = int(m.group(3))
            return f"{y:04d}-{mon:02d}-{d:02d}"
    return ""


def parse_short_name_key(short_name: str) -> tuple[str, int, str] | None:
    """Normalize shortName like 'LBK nr 261 af 20/03/2007' to ('LBK', 261, '2007-03-20')."""
    m = re.match(r"^(LBK|BEK|LOV|ANO)\s+nr\s+(\d+)\s+af\s+(\d{2})/(\d{2})/(\d{4})$", norm_ws(short_name), re.I)
    if not m:
        return None
    return (m.group(1).upper(), int(m.group(2)), f"{m.group(5)}-{m.group(4)}-{m.group(3)}")


def extract_repealed_keys(root: ET.Element) -> list[tuple[str, int, str]]:
    """Extract (code, nr, YYYY-MM-DD) tuples for full acts explicitly repealed ('ophæves') in final paragraphs."""
    body = root.find("DokumentIndhold")
    if body is None:
        return []
    parent_map = {c: p for p in body.iter() for c in p}
    pars = []
    for p in body.findall(".//Paragraf"):
        cur = p
        excluded = False
        while cur in parent_map:
            cur = parent_map[cur]
            if cur.tag in EXCLUDED_XML_ANCESTORS:
                excluded = True
                break
        if not excluded:
            pars.append(p)
    code_map = {"lovbekendtgørelse": "LBK", "bekendtgørelse": "BEK", "lov": "LOV"}
    out: list[tuple[str, int, str]] = []
    for p in pars[-8:]:
        for stk in p.findall("Stk") or [p]:
            txt = norm_ws("".join(stk.itertext()))
            txt = re.sub(r"^(?:§\s*\d+[a-z]?\.?\s*)?(?:Stk\.\s*\d+\.?\s*)?", "", txt, flags=re.I)
            if "ophæves" not in txt.lower():
                continue
            for m in RE_REPEAL_CLAUSE.finditer(txt):
                pre = txt[:m.start()].lower().strip()
                post = txt[m.end():].lower().strip()
                # Skip partial section/chapter repeals and partial-survival repeals
                if pre.startswith("i ") or re.search(r"§|stk\.|kapitel|bilag|bestemmelserne\s+i|foretages\s+følgende\s+ændring", pre):
                    continue
                if post.startswith("med undtagelse af"):
                    continue
                code = code_map[m.group(1).lower()]
                nr = int(m.group(2))
                d = int(m.group(3))
                mon = DANISH_MONTHS[m.group(4).lower()]
                y = int(m.group(5))
                out.append((code, nr, f"{y:04d}-{mon:02d}-{d:02d}"))
    return out


def is_in_dormant_chapter(el: ET.Element, parent_map: dict[ET.Element, ET.Element]) -> bool:
    """Return True if el lies inside a <Kapitel> or <Afsnit> marked (Udelades)/(Ophævet)."""
    cur = el
    while cur in parent_map:
        cur = parent_map[cur]
        if cur.tag in ("Kapitel", "Afsnit"):
            hdr_parts = []
            for tag in ("Explicatus", "Rubrica"):
                for sub in cur.findall(tag):
                    hdr_parts.append(norm_ws("".join(sub.itertext())))
            hdr = " ".join(hdr_parts)
            if hdr and RE_DORMANT_CHAPTER_HEADER.search(hdr):
                return True
    return False


# ---------------------------------------------------------------------------
# Layer 2: Deterministic Definition Extraction Patterns
# ---------------------------------------------------------------------------

# 1. Lead-ins for structured <Index>/<Indentatio> definition lists
RE_LIST_LEAD_IN = re.compile(
    r"^(?:"
    r"(?:I\s+denne\s+(?:lov|bekendtgørelse|anordning|bestemmelse|paragraf|forskrift|vejledning)"
    r"(?:\s+og\s+(?:i\s+)?regler\s+udstedt\s+i\s+medfør\s+(?:heraf|af\s+loven))?)"
    r"|(?:I\s+dette\s+(?:kapitel|afsnit|bilag|regelsæt))"
    r"|(?:I\s+(?:loven|bekendtgørelsen|anordningen|kapitlet|afsnittet|reglerne|det\s+følgende))"
    r"|(?:Efter\s+(?:denne\s+(?:lov|bekendtgørelse|anordning|bestemmelse)|dette\s+(?:kapitel|afsnit)|stk\.\s*\d+|§\s*\d+[a-z]?))"
    r"|(?:Ved\s+anvendelsen?\s+af\s+[^:]{3,110})"
    r"|(?:For\s+så\s+vidt\s+angår\s+[^:]{3,110})"
    r"|(?:\d+\.\s*I\s+denne\s+(?:lov|bekendtgørelse|anordning|bestemmelse))"
    r")\s*,?\s*(?:skal\s+)?forstås\s+ved(?:\s+følgende(?:\s+begreber|\s+udtryk)?)?\s*:?\s*$",
    re.I,
)

# 2. Single-term list lead-in: "Ved <TERM> forstås (i denne lov) ... :" + <Index>
RE_SINGLE_TERM_LIST_VED = re.compile(
    r"^(?:[^.]{0,120}\.\s+)?Ved\s+"
    r"(?:»(?P<q1>[^»]{1,90})«|\"(?P<q2>[^\"]{1,90})\"|(?P<plain>[A-ZÆØÅa-zæøå0-9][^.,;:()»\"]{1,85}?))\s+"
    r"(?:(?:i\s+denne\s+(?:lov|bekendtgørelse|anordning|bestemmelse)|i\s+dette\s+(?:kapitel|afsnit)"
    r"|i\s+(?:loven|bekendtgørelsen|stk\.\s*\d+)|efter\s+(?:denne\s+(?:lov|bekendtgørelse|anordning)|stk\.\s*\d+|§\s*\d+[a-z]?))\s+)?"
    r"(?:skal\s+)?forstås\b(?P<tail>.*)$",
    re.I,
)

RE_SINGLE_TERM_LIST_FORSTAAS_VED = re.compile(
    r"^(?:I\s+denne\s+(?:lov|bekendtgørelse|anordning|bestemmelse)|I\s+dette\s+(?:kapitel|afsnit)"
    r"|I\s+(?:loven|bekendtgørelsen)|Efter\s+denne\s+(?:lov|bekendtgørelse))\s+"
    r"(?:skal\s+)?forstås\s+ved\s+"
    r"(?:»(?P<q1>[^»]{1,90})«|\"(?P<q2>[^\"]{1,90})\"|(?P<plain>[A-ZÆØÅa-zæøå0-9][^\.,;:()»\"]{1,75}?))"
    r"(?P<tail>\s*(?::|en\s+|et\s+|den\s+|det\s+|de\s+|følgende|alle\s+|personer|virksomheder|enhver|ethvert).*)$",
    re.I,
)

# 3. Delegation / non-definition guardrails (MUST NOT be extracted as definitions)
RE_DELEGATION_GUARD = re.compile(
    r"\b(?:hvad\s+der(?:\s+[^.;]{0,50})?\s+(?:skal\s+)?forstås\s+ved"
    r"|hvorved\s+forstås"
    r"|kan\s+(?:fastsætte|bestemme|udstede)\s+[^.;]{0,120}\bforstås\s+ved"
    r"|fastsætter\s+nærmere\s+regler\s+om[^.;]{0,120}\bforstås\s+ved"
    r"|bestemmes\s+ved\s+[^.;]{0,60}hvad\s+der)\b",
    re.I,
)

# 4. Prose pattern: "Ved X forstås ..."
RE_PROSE_VED_FORSTAAS = re.compile(
    r"(?:^|(?<=\.\s))Ved\s+"
    r"(?:»(?P<q1>[^»]{1,90})«|\"(?P<q2>[^\"]{1,90})\"|(?P<plain>[A-ZÆØÅa-zæøå0-9][^.,;:()»\"]{1,85}?))\s+"
    r"(?:(?:i\s+denne\s+(?:lov|bekendtgørelse|anordning|bestemmelse)|i\s+dette\s+(?:kapitel|afsnit)"
    r"|i\s+(?:loven|bekendtgørelsen|stk\.\s*\d+|§\s*\d+[a-z]?)"
    r"|efter\s+(?:denne\s+(?:lov|bekendtgørelse|anordning|bestemmelse)|dette\s+(?:kapitel|afsnit)|stk\.\s*\d+|§\s*\d+[a-z]?)"
    r"|i\s+henhold\s+til\s+[^,.;]{3,60})\s+)?"
    r"(?:skal\s+)?forstås\s+"
    r"(?:(?P<scope_post>(?:i\s+denne\s+(?:lov|bekendtgørelse|anordning|bestemmelse)"
    r"|i\s+dette\s+(?:kapitel|afsnit)|i\s+(?:loven|bekendtgørelsen|stk\.\s*\d+|§\s*\d+[a-z]?)"
    r"|efter\s+(?:denne\s+(?:lov|bekendtgørelse|anordning|bestemmelse)|dette\s+(?:kapitel|afsnit)|stk\.\s*\d+|§\s*\d+[a-z]?)"
    r"|herved|i\s+overensstemmelse\s+med\s+[^,.;]{3,80})),?\s+)?"
    r"(?P<body>.+)$",
    re.I,
)

# 5. Prose pattern: "I denne lov/bekendtgørelse/... forstås ved X ..."
RE_PROSE_FORSTAAS_VED_COLON = re.compile(
    r"(?:^|(?<=\.\s))(?P<lead>(?:I\s+denne\s+(?:lov|bekendtgørelse|anordning|bestemmelse)"
    r"|I\s+dette\s+(?:kapitel|afsnit)|I\s+(?:loven|bekendtgørelsen|anordningen|reglerne)"
    r"|Ved\s+anvendelsen?\s+af\s+[^,.;:]{3,90}|Efter\s+denne\s+(?:lov|bekendtgørelse|anordning))"
    r"(?:,\s*[^,.;:]{3,60})?)\s*,?\s*(?:skal\s+)?forstås\s+ved\s+"
    r"(?:»(?P<q1>[^»]{1,90})«|\"(?P<q2>[^\"]{1,90})\"|(?P<plain>[A-ZÆØÅa-zæøå0-9][^:,.;()»\"]{1,75}?))\s*:\s*(?P<body>.+)$",
    re.I,
)

RE_PROSE_FORSTAAS_VED_QUOTED = re.compile(
    r"(?:^|(?<=\.\s))(?P<lead>(?:I\s+denne\s+(?:lov|bekendtgørelse|anordning|bestemmelse)"
    r"|I\s+dette\s+(?:kapitel|afsnit)|I\s+(?:loven|bekendtgørelsen|anordningen|reglerne)"
    r"|Ved\s+anvendelsen?\s+af\s+[^,.;:]{3,90}|Efter\s+denne\s+(?:lov|bekendtgørelse|anordning)))\s*,?\s*"
    r"(?:skal\s+)?forstås\s+ved\s+"
    r"(?:»(?P<q1>[^»]{1,90})«|\"(?P<q2>[^\"]{1,90})\")\s*,?\s*(?P<body>.+)$",
    re.I,
)

RE_PROSE_FORSTAAS_VED_UNQUOTED = re.compile(
    r"(?:^|(?<=\.\s))(?P<lead>(?:I\s+denne\s+(?:lov|bekendtgørelse|anordning|bestemmelse)"
    r"|I\s+dette\s+(?:kapitel|afsnit)|I\s+(?:loven|bekendtgørelsen|anordningen)"
    r"|Ved\s+anvendelsen?\s+af\s+[^,.;:]{3,90}|Efter\s+denne\s+(?:lov|bekendtgørelse|anordning)))\s*,?\s*"
    r"(?:skal\s+)?forstås\s+ved\s+"
    r"(?P<plain>(?:en\s+|et\s+|den\s+|det\s+|de\s+)?[a-zæøåA-ZÆØÅ0-9][a-zæøåA-ZÆØÅ0-9\-/]*(?:\s+[a-zæøåA-ZÆØÅ0-9\-/]+){0,3}?)"
    r"\s+(?P<body>(?:en|et|den|det|de|enhver|ethvert|alle|at|personer|fysiske|juridiske|virksomheder|selskaber|myndigheder|oplysninger|aftaler|ydelser|midler|varer|tjenesteydelser|arbejde|forhold|enhver|også|ikke|som\s+defineret)\b.+)$",
    re.I,
)

# Procedural non-term prefixes in "Ved <X> forstås..."
BAD_TERM_PREFIXES = (
    "anvendelse af",
    "anvendelsen af",
    "afgørelsen af",
    "afgørelse af",
    "vurdering af",
    "vurderingen af",
    "opgørelsen af",
    "opgørelse af",
    "beregningen af",
    "beregning af",
    "fastsættelsen af",
    "fastsættelse af",
    "fortolkningen af",
    "fortolkning af",
    "overtrædelse af",
    "gennemførelse af",
    "indberetning af",
    "udøvelse af",
    "udstedelse af",
    "anmeldelse af",
    "ansøgning om",
    "hvad der",
    "hvilken",
    "hvilke",
    "hvis",
    "når",
    "såfremt",
    "stk.",
    "§",
)

BAD_TERM_CONTAINS = (
    "forstås",
    "hvorved",
    "fastsætter",
    "kan ministeren",
    "lov nr.",
    "bekendtgørelse nr.",
    "træder i kraft",
)


def detect_scope_kind(context_text: str) -> str:
    low = context_text.lower()
    if re.search(r"\bi\s+denne\s+bekendtgørelse\b|\bi\s+bekendtgørelsen\b|\befter\s+denne\s+bekendtgørelse\b", low):
        return "local_bek"
    if re.search(r"\bi\s+denne\s+lov\b|\bi\s+loven\b|\befter\s+denne\s+lov\b", low):
        return "local_lov"
    if re.search(r"\bi\s+denne\s+anordning\b|\bi\s+anordningen\b", low):
        return "local_anordning"
    if re.search(r"\bi\s+dette\s+(?:kapitel|afsnit)\b|\bi\s+denne\s+(?:bestemmelse|paragraf)\b|\bi\s+stk\.\s*\d+|\befter\s+stk\.\s*\d+|\befter\s+§\s*\d+", low):
        return "local_section"
    return "syntactically_unqualified"


def detect_clause_modality(body_text: str) -> str:
    b = body_text.strip().lower()
    if re.match(r"^(?:også|tillige|endvidere|herudover|desuden)\b", b):
        return "extension"
    if re.match(r"^(?:ikke|alene\s+ikke)\b", b):
        return "exclusion"
    return "definition"


RE_CITATION_FORWARD_STRONG = re.compile(
    r"\b(?:som\s+defineret\s+i"
    r"|definition(?:en|erne)?\s+(?:i|som\s+fastsat\s+i|efter)\s+(?:artikel|art\.|§\s*\d+|bilag|kommissionens|europa-parlamentets|rådets|lov|bekendtgørelse)"
    r"|har\s+samme\s+betydning\s+som\s+i"
    r"|som\s+omhandlet\s+i"
    r"|som\s+nævnt\s+i"
    r"|som\s+fastsat\s+i"
    r"|som\s+angivet\s+i"
    r"|jf\.\s+(?:artikel|art\.|§\s*\d+|bilag|europa-parlamentets|rådets|kommissionens|lov\s+om|bekendtgørelse\s+om)"
    r"|i\s+henhold\s+til\s+(?:artikel|art\.|europa-parlamentets|rådets|kommissionens|direktiv|forordning|henstilling)"
    r"|i\s+overensstemmelse\s+med\s+(?:artikel|art\.|direktiv|forordning|henstilling)"
    r"|som\s+anført\s+i)\b",
    re.I,
)


def classify_citation_forwarding(body_text: str) -> tuple[bool, bool]:
    """
    Returns (has_citation_ref, is_pure_citation_forwarding).
    Pure citation forwarding = the definition body delegates meaning to another
    statute/EU directive/article rather than stating substantive criteria itself.
    """
    has_ref = bool(RE_CITATION_FORWARD_STRONG.search(body_text))
    if not has_ref:
        return False, False
    # Strip parenthetical Official Journal citations first so internal dots ('nr.') don't truncate the match
    stripped = re.sub(r"\(EU-Tidende[^)]*\)", " ", body_text, flags=re.I)
    stripped = re.sub(
        r"(?:Europa-Parlamentets\s+og\s+Rådets\s+|Kommissionens\s+|Rådets\s+)?"
        r"(?:forordning|direktiv|afgørelse|beslutning|henstilling|meddelelse|retningslinjer)\s*(?:\([^)]+\)\s*)?"
        r"(?:nr\.\s*)?[\d/]+(?:/[A-ZÆØÅ]+)?(?:\s+af\s+\d+\.\s+[a-zæøå]+\s+\d{4})?"
        r"(?:\s+om\s+[^.;]{1,220})?",
        " ",
        stripped,
        flags=re.I,
    )
    stripped = re.sub(
        r"\b(?:som\s+defineret\s+i|definition(?:en|erne)?\s+i|har\s+samme\s+betydning\s+som\s+i|som\s+omhandlet\s+i"
        r"|som\s+nævnt\s+i|som\s+fastsat\s+i|som\s+angivet\s+i|jf\.|artikel|art\.|stk\.|nr\.|litra|bilag|§+\s*\d+[a-z]?|gber|eu|ef|eøf)\b",
        " ",
        stripped,
        flags=re.I,
    )
    rem_tokens = content_tokens(stripped)
    # If very few substantive content tokens remain outside the reference, it's pure forwarding
    is_pure = len(rem_tokens) <= 5 or (
        len(body_text) < 220
        and bool(
            re.match(
                r"^(?:(?:en|et|den|det|de)\s+[a-zæøå\-]+(?:\s+[a-zæøå\-]+){0,3}\s+|definition(?:en|erne)?\s+i\s+)?(?:som\s+defineret|som\s+omhandlet|som\s+nævnt|som\s+fastsat|har\s+samme\s+betydning|jf\.|artikel|art\.)",
                body_text.strip(),
                re.I,
            )
        )
    )
    return True, is_pure


def clean_raw_term(raw_term: str) -> str:
    t = norm_ws(raw_term)
    # Strip leading numbered list prefixes such as '1) Bruttosubventionsækvivalent'
    t = re.sub(r"^\d+\)\s*", "", t)
    # Strip surrounding quotes/guillemets
    t = t.strip("»«\"'“”‘’")
    t = t.rstrip(":.,;–—-")
    t = t.strip("»«\"'“”‘’")
    t = norm_ws(t)
    return t


def is_valid_term(term: str) -> bool:
    if not term or len(term) < 2 or len(term) > 90:
        return False
    words = term.split()
    if len(words) > 9:
        return False
    low = term.lower()
    if not re.search(r"[a-zæøå]", low):
        return False
    for p in BAD_TERM_PREFIXES:
        if low.startswith(p):
            return False
    for c in BAD_TERM_CONTAINS:
        if c in low:
            return False
    # Reject terms that look like numeric list headers or section refs
    if re.match(r"^(?:\d+[\.)]?|stk\.\s*\d+|kapitel\s+\d+|bilag\s+\d+)$", low):
        return False
    # Reject terms containing sentence breaks
    if ". " in term or "; " in term:
        return False
    # Reject terms ending with Danish verbs / prepositions typical of misparsed clauses
    if re.search(r"\b(?:skal|kan|må|vil|er|var|bliver|blev|har|havde|hvis|når|som|der|at|og|eller)$", low):
        return False
    return True


def extract_indentatio_term_body(ind: ET.Element) -> tuple[str, str, list[str]]:
    """
    Extract (raw_term, definition_body, noise_flags) from a Lex Dania <Indentatio>
    element inside a definition list <Index>.
    """
    noise_flags: list[str] = []
    raw_full_parts: list[str] = []
    for ch in ind:
        if ch.tag in ("Explicatus", "Nota"):
            continue
        raw_full_parts.append(text_of_element_lines(ch))
    raw_full = " ".join(raw_full_parts)
    if has_soft_hyphen(raw_full):
        noise_flags.append("soft_hyphen_cleaned")
    full_txt = norm_ws(raw_full)
    if not full_txt:
        return "", "", noise_flags

    # Strategy 1: First <Exitus> -> first <Linea> ends with ':' (standard Lex Dania)
    exituses = [ch for ch in ind if ch.tag == "Exitus"]
    if exituses:
        first_ex = exituses[0]
        lineas = [ch for ch in first_ex if ch.tag == "Linea"]
        if lineas:
            first_linea_txt = norm_ws(text_without_nota(lineas[0]))
            # Case 1a: entire first Linea is "Term:"
            if first_linea_txt.endswith(":") and len(first_linea_txt) <= 95:
                cand_term = clean_raw_term(first_linea_txt[:-1])
                if is_valid_term(cand_term):
                    # Body is remaining Lineas of first_ex + remaining Exituses
                    body_parts: list[str] = []
                    for ln in lineas[1:]:
                        body_parts.append(text_without_nota(ln))
                    for ex in exituses[1:]:
                        body_parts.append(text_of_element_lines(ex))
                    body = norm_ws(" ".join(body_parts))
                    if body:
                        return cand_term, body, noise_flags
            # Case 1b: first <Char formaChar="Italic"> ends with ':'
            chars = list(lineas[0].findall("Char"))
            if chars:
                c0 = norm_ws(text_without_nota(chars[0]))
                if c0.endswith(":") and len(c0) <= 95:
                    cand_term = clean_raw_term(c0[:-1])
                    if is_valid_term(cand_term):
                        idx = full_txt.find(c0)
                        if idx != -1:
                            body = norm_ws(full_txt[idx + len(c0):])
                            if body:
                                return cand_term, body, noise_flags

    # Strategy 2: Split full_txt on first colon ':' outside parentheses
    colon_idx = -1
    paren_depth = 0
    for i, ch in enumerate(full_txt):
        if ch == "(":
            paren_depth += 1
        elif ch == ")" and paren_depth > 0:
            paren_depth -= 1
        elif ch == ":" and paren_depth == 0:
            colon_idx = i
            break
    if 1 < colon_idx <= 95:
        left = full_txt[:colon_idx]
        right = full_txt[colon_idx + 1:]
        if right and not right.startswith(" "):
            noise_flags.append("missing_space_after_colon")
        cand_term = clean_raw_term(left)
        body = norm_ws(right)
        if is_valid_term(cand_term) and body:
            return cand_term, body, noise_flags

    return "", "", noise_flags


def extract_from_xml_doc(
    doc_meta: dict[str, Any],
    xml_path: Path,
    freeze_date: str = "2026-12-10",
) -> tuple[list[dict[str, Any]], dict[str, Any]]:
    """Extract all statutory definitions from a Lex Dania XML document."""
    raw = xml_path.read_text(encoding="utf-8", errors="replace")
    stats: dict[str, Any] = {
        "xml_parse_error": False,
        "xml_ministry": "",
        "year": "",
        "commencement_date": "",
        "is_future_dated": False,
        "repealed_keys": [],
    }
    try:
        root = ET.fromstring(raw)
    except ET.ParseError:
        stats["xml_parse_error"] = True
        return [], stats

    meta = root.find("Meta")
    if meta is not None:
        stats["xml_ministry"] = norm_ws(meta.findtext("Ministry") or "")
        stats["year"] = norm_ws(meta.findtext("Year") or "")

    commence = extract_commencement_date(root, doc_meta.get("documentType", ""))
    stats["commencement_date"] = commence
    stats["is_future_dated"] = bool(commence and freeze_date and commence > freeze_date)
    if not stats["is_future_dated"] and "ophæves" in raw.lower():
        stats["repealed_keys"] = extract_repealed_keys(root)

    body = root.find("DokumentIndhold")
    if body is None:
        return [], stats

    # Fast pre-filter: if "forstås" never appears in DokumentIndhold, skip tree walk
    if "forstås" not in raw.lower():
        return [], stats

    parent_map = {c: p for p in body.iter() for c in p}
    defs: list[dict[str, Any]] = []

    for par in body.findall(".//Paragraf"):
        cur = par
        skip = False
        while cur in parent_map:
            cur = parent_map[cur]
            if cur.tag in EXCLUDED_XML_ANCESTORS:
                skip = True
                break
        if skip:
            continue

        dormant_ch = is_in_dormant_chapter(par, parent_map)
        par_base_flags = ["dormant_chapter"] if dormant_ch else []

        exp = par.find("Explicatus")
        exp_txt = norm_ws("".join(exp.itertext())) if exp is not None else ""
        keys = expand_para_header(exp_txt)
        if not keys:
            continue
        para_key = keys[0]

        stks = par.findall("Stk")
        if not stks:
            # Bare paragraph without <Stk>
            raw_txt = text_of_element_lines(par)
            p_txt = norm_ws(raw_txt)
            if exp_txt and p_txt.startswith(exp_txt):
                p_txt = p_txt[len(exp_txt):].strip()
            if not p_txt or is_repealed_body(p_txt) or "forstås" not in p_txt.lower():
                continue
            noise = list(par_base_flags) + (["soft_hyphen_cleaned"] if has_soft_hyphen(raw_txt) else [])
            defs.extend(
                extract_prose_definitions(
                    p_txt, doc_meta, stats, para_key, 1, f"§ {para_key}", "lex_dania_xml", noise
                )
            )
            continue

        max_stk = 0
        for idx, stk in enumerate(stks):
            se = stk.find("Explicatus")
            se_txt = norm_ws("".join(se.itertext())) if se is not None else ""
            if se_txt.startswith("»"):
                continue
            if idx == 0 and not se_txt:
                stk_num = 1
            else:
                m_stk = RE_STK_EXP.match(se_txt)
                if m_stk:
                    stk_num = int(m_stk.group(1))
                else:
                    stk_num = max_stk + 1
            max_stk = max(max_stk, stk_num)

            raw_stk_txt = text_of_element_lines(stk)
            if "forstås" not in raw_stk_txt.lower():
                continue

            # Check repealed
            stk_body_parts = [text_of_element_lines(ch) for ch in stk if ch.tag not in ("Explicatus", "Nota")]
            stk_body_txt = norm_ws(" ".join(stk_body_parts))
            if is_repealed_body(stk_body_txt):
                continue

            site = f"§ {para_key}" if len(stks) == 1 else f"§ {para_key}, stk. {stk_num}"
            exituses = [ch for ch in stk if ch.tag == "Exitus"]
            has_index = any(ex.find("Index") is not None for ex in exituses)

            if has_index:
                # Walk direct Exitus children to pair lead-in with Index
                lead_parts: list[str] = []
                extracted_in_stk = False
                for ex in exituses:
                    idx_el = ex.find("Index")
                    if idx_el is None:
                        t = norm_ws(text_of_element_lines(ex))
                        if t:
                            lead_parts.append(t)
                        continue
                    # Also check if there is text before <Index> inside the same <Exitus>
                    pre_txt_parts = []
                    for ch in ex:
                        if ch is idx_el:
                            break
                        if ch.tag != "Nota":
                            pre_txt_parts.append(text_of_element_lines(ch))
                    pre_txt = norm_ws(" ".join(pre_txt_parts))
                    if pre_txt:
                        lead_parts.append(pre_txt)
                    lead_txt = norm_ws(" ".join(lead_parts))
                    lead_parts = []

                    if not lead_txt or "forstås" not in lead_txt.lower():
                        continue
                    if RE_DELEGATION_GUARD.search(lead_txt):
                        continue

                    # Case A: Multi-term definition list ("I denne lov forstås ved:")
                    if RE_LIST_LEAD_IN.match(lead_txt):
                        scope_kind = detect_scope_kind(lead_txt)
                        for ind in idx_el.findall("Indentatio"):
                            ind_exp = ind.find("Explicatus")
                            nr_label = norm_ws("".join(ind_exp.itertext())) if ind_exp is not None else ""
                            raw_term, def_body, nflags = extract_indentatio_term_body(ind)
                            if raw_term and def_body:
                                item_site = f"{site}, nr. {nr_label.rstrip(').')}" if nr_label else site
                                defs.append(
                                    build_definition_record(
                                        doc_meta=doc_meta,
                                        xml_stats=stats,
                                        para=para_key,
                                        stk=stk_num,
                                        nr=nr_label,
                                        site=item_site,
                                        pattern="xml_list_index",
                                        source_format="lex_dania_xml",
                                        raw_term=raw_term,
                                        definition_text=def_body,
                                        lead_in=lead_txt,
                                        scope_kind=scope_kind,
                                        noise_flags=list(par_base_flags) + nflags,
                                    )
                                )
                                extracted_in_stk = True
                        continue

                    # Case B: Single-term list definition ("Ved <TERM> forstås i denne lov:" + <Index>)
                    m_sv = RE_SINGLE_TERM_LIST_VED.match(lead_txt)
                    m_sf = RE_SINGLE_TERM_LIST_FORSTAAS_VED.match(lead_txt) if not m_sv else None
                    m_single = m_sv or m_sf
                    if m_single:
                        raw_term = clean_raw_term(
                            m_single.group("q1") or m_single.group("q2") or m_single.group("plain") or ""
                        )
                        tail = norm_ws(m_single.group("tail") or "")
                        if m_sv and tail.lower().startswith("ved "):
                            # Actually a 'Ved anvendelsen af ... forstås ved X' pattern, not single-term Ved X
                            raw_term = ""
                        if is_valid_term(raw_term):
                            items_txt: list[str] = []
                            for ind in idx_el.findall("Indentatio"):
                                ind_txt = norm_ws(text_of_element_lines(ind))
                                if ind_txt:
                                    items_txt.append(ind_txt)
                            clean_tail = re.sub(
                                r"^(?:i\s+denne\s+(?:lov|bekendtgørelse|anordning|bestemmelse)|i\s+dette\s+(?:kapitel|afsnit)|i\s+(?:loven|bekendtgørelsen)|efter\s+denne\s+(?:lov|bekendtgørelse))\s*",
                                "",
                                tail,
                                flags=re.I,
                            ).lstrip(":").strip()
                            full_body = norm_ws(
                                (clean_tail + " " if clean_tail else "")
                                + " ".join(items_txt)
                            )
                            if full_body:
                                nflags = list(par_base_flags) + (["soft_hyphen_cleaned"] if has_soft_hyphen(raw_stk_txt) else [])
                                defs.append(
                                    build_definition_record(
                                        doc_meta=doc_meta,
                                        xml_stats=stats,
                                        para=para_key,
                                        stk=stk_num,
                                        nr="",
                                        site=site,
                                        pattern="xml_single_term_list",
                                        source_format="lex_dania_xml",
                                        raw_term=raw_term,
                                        definition_text=full_body,
                                        lead_in=lead_txt,
                                        scope_kind=detect_scope_kind(lead_txt),
                                        noise_flags=nflags,
                                    )
                                )
                                extracted_in_stk = True
                if not extracted_in_stk and lead_parts:
                    # Fallback to prose inside a stk whose index was unrelated
                    prose_txt = norm_ws(" ".join(lead_parts))
                    if "forstås" in prose_txt.lower():
                        nflags = list(par_base_flags) + (["soft_hyphen_cleaned"] if has_soft_hyphen(raw_stk_txt) else [])
                        defs.extend(
                            extract_prose_definitions(
                                prose_txt, doc_meta, stats, para_key, stk_num, site, "lex_dania_xml", nflags
                            )
                        )
            else:
                nflags = list(par_base_flags) + (["soft_hyphen_cleaned"] if has_soft_hyphen(raw_stk_txt) else [])
                defs.extend(
                    extract_prose_definitions(
                        stk_body_txt, doc_meta, stats, para_key, stk_num, site, "lex_dania_xml", nflags
                    )
                )

    return defs, stats


def split_sentences_conservative(text: str) -> list[str]:
    """Split a Stk into definition-bearing chunks without breaking on 'stk. 1', 'nr. 2', 'jf.', 'm.v.'."""
    # Protect common Danish legal abbreviations
    protected = re.sub(
        r"\b(stk|nr|jf|pkt|litra|art|kap|afs|bl\.a|f\.eks|m\.v|m\.m|mv|hhv|dvs|ca|kl|kgl|min)\.",
        r"\1<DOT>",
        text,
        flags=re.I,
    )
    protected = re.sub(r"§\s*(\d+)\.", r"§ \1<DOT>", protected)
    parts = re.split(r"(?<=[.!?])\s+(?=(?:Ved\s|I\s+denne\s|I\s+dette\s|I\s+loven|I\s+bekendtgørelsen|Efter\s+denne\s))", protected)
    return [p.replace("<DOT>", ".").strip() for p in parts if p.strip()]


def extract_prose_definitions(
    stk_text: str,
    doc_meta: dict[str, Any],
    xml_stats: dict[str, Any],
    para_key: str,
    stk_num: int,
    site: str,
    source_format: str,
    base_noise_flags: list[str],
) -> list[dict[str, Any]]:
    """Extract inline prose statutory definitions from a <Stk> text."""
    results: list[dict[str, Any]] = []
    if "forstås" not in stk_text.lower():
        return results

    chunks = split_sentences_conservative(stk_text)
    for chunk in chunks:
        if "forstås" not in chunk.lower():
            continue
        if RE_DELEGATION_GUARD.search(chunk):
            continue

        # Pattern 4a: "I denne lov ... forstås ved X: ..."
        m = RE_PROSE_FORSTAAS_VED_COLON.match(chunk)
        if m:
            raw_term = clean_raw_term(m.group("q1") or m.group("q2") or m.group("plain") or "")
            body = norm_ws(m.group("body"))
            if is_valid_term(raw_term) and body:
                results.append(
                    build_definition_record(
                        doc_meta=doc_meta,
                        xml_stats=xml_stats,
                        para=para_key,
                        stk=stk_num,
                        nr="",
                        site=site,
                        pattern="prose_forstaas_ved_colon",
                        source_format=source_format,
                        raw_term=raw_term,
                        definition_text=body,
                        lead_in=m.group("lead"),
                        scope_kind=detect_scope_kind(chunk),
                        noise_flags=list(base_noise_flags),
                    )
                )
            continue

        # Pattern 4b: "I denne lov ... forstås ved »X« ..."
        m = RE_PROSE_FORSTAAS_VED_QUOTED.match(chunk)
        if m:
            raw_term = clean_raw_term(m.group("q1") or m.group("q2") or "")
            body = norm_ws(m.group("body"))
            if is_valid_term(raw_term) and body:
                results.append(
                    build_definition_record(
                        doc_meta=doc_meta,
                        xml_stats=xml_stats,
                        para=para_key,
                        stk=stk_num,
                        nr="",
                        site=site,
                        pattern="prose_forstaas_ved_quoted",
                        source_format=source_format,
                        raw_term=raw_term,
                        definition_text=body,
                        lead_in=m.group("lead"),
                        scope_kind=detect_scope_kind(chunk),
                        noise_flags=list(base_noise_flags),
                    )
                )
            continue

        # Pattern 4c: "I denne lov ... forstås ved <term> en/et/den/det/..."
        m = RE_PROSE_FORSTAAS_VED_UNQUOTED.match(chunk)
        if m:
            raw_term = clean_raw_term(m.group("plain") or "")
            body = norm_ws(m.group("body"))
            if is_valid_term(raw_term) and body:
                results.append(
                    build_definition_record(
                        doc_meta=doc_meta,
                        xml_stats=xml_stats,
                        para=para_key,
                        stk=stk_num,
                        nr="",
                        site=site,
                        pattern="prose_forstaas_ved_unquoted",
                        source_format=source_format,
                        raw_term=raw_term,
                        definition_text=body,
                        lead_in=m.group("lead"),
                        scope_kind=detect_scope_kind(chunk),
                        noise_flags=list(base_noise_flags),
                    )
                )
            continue

        # Pattern 3: "Ved X forstås ..."
        m = RE_PROSE_VED_FORSTAAS.match(chunk)
        if m:
            raw_term = clean_raw_term(m.group("q1") or m.group("q2") or m.group("plain") or "")
            body = norm_ws(m.group("body"))
            if body.lower().startswith("ved "):
                continue
            if is_valid_term(raw_term) and body:
                results.append(
                    build_definition_record(
                        doc_meta=doc_meta,
                        xml_stats=xml_stats,
                        para=para_key,
                        stk=stk_num,
                        nr="",
                        site=site,
                        pattern="prose_ved_forstaas",
                        source_format=source_format,
                        raw_term=raw_term,
                        definition_text=body,
                        lead_in="",
                        scope_kind=detect_scope_kind(chunk),
                        noise_flags=list(base_noise_flags),
                    )
                )
            continue

    return results


def extract_from_html_fallback(doc_meta: dict[str, Any], fb_path: Path, xml_path: Path) -> tuple[list[dict[str, Any]], dict[str, Any]]:
    """Extract definitions from pre-2008 HTML fallback documents."""
    stats: dict[str, Any] = {
        "xml_parse_error": False,
        "xml_ministry": "",
        "year": "",
        "commencement_date": "",
        "is_future_dated": False,
        "repealed_keys": [],
    }
    # Still read XML <Meta> for official Ministry / Year
    if xml_path.exists():
        try:
            root = ET.fromstring(xml_path.read_text(encoding="utf-8", errors="replace"))
            meta = root.find("Meta")
            if meta is not None:
                stats["xml_ministry"] = norm_ws(meta.findtext("Ministry") or "")
                stats["year"] = norm_ws(meta.findtext("Year") or "")
        except ET.ParseError:
            pass

    data = json.loads(fb_path.read_text(encoding="utf-8", errors="replace"))
    if isinstance(data, list) and data:
        data = data[0]
    raw_html = data.get("documentHtml", "") or ""
    if not raw_html or "forstås" not in raw_html.lower():
        return [], stats

    low_head = raw_html[:1200].lower()
    if "ikke indlagt i retsinformation.dk" in low_head or "ikke tilgængeligt på retsinformation.dk" in low_head:
        return [], stats

    idx_indhold = raw_html.find('ID="INDHOLD"')
    if idx_indhold == -1:
        idx_indhold = raw_html.find('id="INDHOLD"')
    content = raw_html[idx_indhold:] if idx_indhold != -1 else raw_html
    content = content.replace("&nbsp;", " ").replace("&#160;", " ").replace("\xa0", " ")

    for cutoff_pat in [
        r'<div[^>]+class=["\']?bjelke["\']?[^>]*>\s*(?:Officielle noter|Noter|Bilag)',
        r'<DIV[^>]+CLASS=["\']?BILAG["\']?',
        r'<A\s+NAME=["\']?B1["\']?\s*>',
        r'Givet på [A-ZÆØÅ]',
        r'Under Vor Kongelige Hånd',
    ]:
        m_cut = re.search(cutoff_pat, content, re.I)
        if m_cut:
            content = content[: m_cut.start()]

    para_header_re = re.compile(
        r"(?:<(?:B|STRONG)>\s*(?:<[^>]+>\s*)*(§§?\s*\d+(?:\s*[a-z])?(?:\s*(?:[-–—]|og)\s*(?:§\s*)?\d+(?:\s*[a-z])?)?\s*\.?)\s*(?:</[^>]+>\s*)*</(?:B|STRONG)>)",
        re.I,
    )
    matches = list(para_header_re.finditer(content))
    if not matches:
        return [], stats

    defs: list[dict[str, Any]] = []
    for i, m in enumerate(matches):
        header = norm_ws(html_lib.unescape(m.group(1)))
        keys = expand_para_header(header)
        if not keys:
            continue
        para_key = keys[0]
        start = m.end()
        end = matches[i + 1].start() if i + 1 < len(matches) else len(content)
        seg_html = content[start:end]
        seg_txt = re.sub(r"<(br|p|/p|div|/div|li|/li)[^>]*>", "\n", seg_html, flags=re.I)
        seg_txt = re.sub(r"<[^>]+>", " ", seg_txt)
        seg_txt = html_lib.unescape(seg_txt).replace("\xa0", " ")

        stk_split = re.split(r"(?=(?:^|\n)\s*Stk\.\s*\d+(?:\s*[-–—]\s*\d+)?\.)", seg_txt)
        max_stk = 0
        for chunk in stk_split:
            raw_c = chunk.strip()
            if not raw_c or "forstås" not in raw_c.lower():
                continue
            c = norm_ws(raw_c)
            m_st = re.match(r"^Stk\.\s*(\d+)(?:\s*[-–—]\s*(\d+))?\.?\s*(.*)$", c, re.I)
            if m_st:
                stk_num = int(m_st.group(1))
                body_c = m_st.group(3).strip()
            else:
                stk_num = 1 if max_stk == 0 else max_stk + 1
                body_c = c
            max_stk = max(max_stk, stk_num)
            if is_repealed_body(body_c):
                continue
            site = f"§ {para_key}, stk. {stk_num}"

            # Check for numbered list inside HTML stk
            lines = [norm_ws(ln) for ln in raw_c.splitlines() if norm_ws(ln)]
            if lines:
                first_line = re.sub(r"^Stk\.\s*\d+\.?\s*", "", lines[0], flags=re.I).strip()
                if RE_LIST_LEAD_IN.match(first_line) and len(lines) > 1:
                    scope_kind = detect_scope_kind(first_line)
                    for ln in lines[1:]:
                        m_item = re.match(r"^(\d+\)|[a-z]\))\s*(.+)$", ln)
                        if not m_item:
                            continue
                        nr_lbl, rest = m_item.group(1), m_item.group(2)
                        cidx = rest.find(":")
                        if 1 < cidx <= 95:
                            rt = clean_raw_term(rest[:cidx])
                            bd = norm_ws(rest[cidx + 1:])
                            if is_valid_term(rt) and bd:
                                defs.append(
                                    build_definition_record(
                                        doc_meta=doc_meta,
                                        xml_stats=stats,
                                        para=para_key,
                                        stk=stk_num,
                                        nr=nr_lbl,
                                        site=f"{site}, nr. {nr_lbl.rstrip(')')}",
                                        pattern="html_list_index",
                                        source_format="html_fallback",
                                        raw_term=rt,
                                        definition_text=bd,
                                        lead_in=first_line,
                                        scope_kind=scope_kind,
                                        noise_flags=["html_fallback_pre2008"],
                                    )
                                )
                    continue

            defs.extend(
                extract_prose_definitions(
                    body_c,
                    doc_meta,
                    stats,
                    para_key,
                    stk_num,
                    site,
                    "html_fallback",
                    ["html_fallback_pre2008"],
                )
            )

    return defs, stats


# ---------------------------------------------------------------------------
# Tokenization & Term Normalization (Deterministic, Auditable)
# ---------------------------------------------------------------------------

DANISH_STOPWORDS = {
    "og", "i", "af", "til", "der", "som", "en", "et", "den", "det", "de",
    "er", "for", "med", "på", "ved", "om", "eller", "har", "kan", "skal",
    "være", "efter", "fra", "under", "over", "denne", "dette", "disse",
    "samt", "mv", "jf", "stk", "nr", "bl", "fx", "at", "ikke", "også",
    "kun", "hvor", "når", "hvis", "end", "vil", "blev", "bliver", "var",
    "vedrørende", "herunder", "heraf", "herved", "lov", "loven", "lovens",
    "bekendtgørelse", "bekendtgørelsen", "bekendtgørelsens", "kapitel",
    "afsnit", "paragraf", "litra", "punkt", "pkt", "enhver", "ethvert",
    "alle", "andre", "anden", "andet", "samme", "sådan", "sådanne",
    "fysisk", "fysiske", "juridisk", "juridiske", "person", "personer",
}
# Note: keep 'fysisk', 'juridisk', 'person' OUT of stopwords! Wait — they ARE legally
# substantive (distinguishing natural person vs legal entity vs authority vs enterprise)!
DANISH_STOPWORDS -= {"fysisk", "fysiske", "juridisk", "juridiske", "person", "personer"}

RE_TOKEN = re.compile(r"[a-zæøå0-9]+", re.I)


def content_tokens(text: str) -> set[str]:
    """Extract normalized Danish content tokens for deterministic overlap scoring."""
    toks = RE_TOKEN.findall(text.lower())
    return {t for t in toks if len(t) >= 2 and t not in DANISH_STOPWORDS and not t.isdigit()}


# Explicit safe Danish legal noun inflection rules (singularization & article stripping)
LEADING_ARTICLES = ("en ", "et ", "den ", "det ", "de ")

# Explicit irregular / common Danish legal noun inflections (100% auditable)
EXPLICIT_TERM_LEMMA: dict[str, str] = {
    "børn": "barn",
    "barnet": "barn",
    "børnene": "barn",
    "forældre": "forælder",
    "forældrene": "forælder",
    "virksomheder": "virksomhed",
    "virksomheden": "virksomhed",
    "virksomhederne": "virksomhed",
    "myndigheder": "myndighed",
    "myndigheden": "myndighed",
    "myndighederne": "myndighed",
    "offentlige myndigheder": "offentlig myndighed",
    "tjenesteydelser": "tjenesteydelse",
    "tjenesteydelsen": "tjenesteydelse",
    "tjenester": "tjeneste",
    "ydelser": "ydelse",
    "lønmodtagere": "lønmodtager",
    "lønmodtageren": "lønmodtager",
    "arbejdstagere": "arbejdstager",
    "arbejdsgivere": "arbejdsgiver",
    "arbejdsgiveren": "arbejdsgiver",
    "forbrugere": "forbruger",
    "forbrugeren": "forbruger",
    "erhvervsdrivende": "erhvervsdrivende",
    "samlevere": "samlever",
    "husstande": "husstand",
    "husstanden": "husstand",
    "ejendomme": "ejendom",
    "ejendommen": "ejendom",
    "bygninger": "bygning",
    "bygningen": "bygning",
    "køretøjer": "køretøj",
    "køretøjet": "køretøj",
    "produkter": "produkt",
    "produktet": "produkt",
    "dokumenter": "dokument",
    "dokumentet": "dokument",
    "selskaber": "selskab",
    "selskabet": "selskab",
    "foreninger": "forening",
    "personer": "person",
    "personen": "person",
    "ansatte": "ansat",
    "elever": "elev",
    "patienter": "patient",
    "borgere": "borger",
    "kontrakter": "kontrakt",
    "aftaler": "aftale",
    "rammeaftaler": "rammeaftale",
    "oplysninger": "oplysning",
    "personoplysninger": "personoplysning",
    "midler": "middel",
    "stoffer": "stof",
    "varer": "vare",
    "tjenesteydere": "tjenesteyder",
    "leverandører": "leverandør",
    "operatører": "operatør",
    "brugere": "bruger",
    "ejere": "ejer",
    "kunder": "kunde",
    "købere": "køber",
    "sælgere": "sælger",
    "lejere": "lejer",
    "udlejere": "udlejer",
    "indehavere": "indehaver",
    "udbydere": "udbyder",
    "deltagere": "deltager",
    "modtagere": "modtager",
    "betalere": "betaler",
    "klagere": "klager",
    "medarbejdere": "medarbejder",
    "medlemmer": "medlem",
    "funktionærer": "funktionær",
    "flygtninge": "flygtning",
    "udlændinge": "udlænding",
    "institutioner": "institution",
    "organisationer": "organisation",
    "fonde": "fond",
    "kommuner": "kommune",
    "regioner": "region",
    "stater": "stat",
    "tredjelande": "tredjeland",
    "medlemsstater": "medlemsstat",
    "boliger": "bolig",
    "erhvervssygdomme": "erhvervssygdom",
    "arbejdsskader": "arbejdsskade",
    "byggeskader": "byggeskade",
    "skader": "skade",
    "ulykker": "ulykke",
    "hændelser": "hændelse",
    "anlæg": "anlæg",
    "fartøjer": "fartøj",
    "skibe": "skib",
    "luftfartøjer": "luftfartøj",
    "motorcykler": "motorcykel",
    "biler": "bil",
    "dyr": "dyr",
    "planter": "plante",
    "fødevarer": "fødevare",
    "lægemidler": "lægemiddel",
    "hjælpemidler": "hjælpemiddel",
    "kemikalier": "kemikalie",
    "data": "data",
    "registre": "register",
    "systemer": "system",
    "netværk": "netværk",
    "platforme": "platform",
    "tjenesteudbydere": "tjenesteudbyder",
    "offentlige ordregivere": "offentlig ordregiver",
    "ordregivere": "ordregiver",
    "entreprenører": "entreprenør",
    "rådgivere": "rådgiver",
    "revisorer": "revisor",
    "advokater": "advokat",
    "læger": "læge",
    "sundhedspersoner": "sundhedsperson",
    "indtægter": "indtægt",
    "indtægten": "indtægt",
    "indtægterne": "indtægt",
    "certifikater": "certifikat",
    "certifikatet": "certifikat",
    "derivater": "derivat",
    "emissioner": "emission",
    "indkvarteringssteder": "indkvarteringssted",
    "koncerner": "koncern",
    "landbrugsarealer": "landbrugsareal",
    "ledsagedokumenter": "ledsagedokument",
    "overdragelse af arealer": "overdragelse af areal",
    "pesticider": "pesticid",
    "restprodukter": "restprodukt",
    "småbiotoper": "småbiotop",
    "tobakssurrogater": "tobakssurrogat",
    "kriseramte virksomheder": "kriseramt virksomhed",
    "kompetente myndighed": "kompetent myndighed",
    "kompetente myndigheder": "kompetent myndighed",
    "bygge- og anlægsarbejder": "bygge- og anlægsarbejde",
    "grupper": "gruppe",
    "prøver": "prøve",
    "mistankeprøver": "mistankeprøve",
    "vareprøver": "vareprøve",
    "materialer": "materiale",
    "oprensnings- og uddybningsmaterialer": "oprensnings- og uddybningsmateriale",
    "råvarer": "råvare",
    "celler": "celle",
    "bybaner": "bybane",
    "golfbaner": "golfbane",
    "skydebaner": "skydebane",
    "forsamlingslokaler": "forsamlingslokale",
    "embedsdyrlæger": "embedsdyrlæge",
    "mikroorganismer": "mikroorganisme",
    "søulykker": "søulykke",
    "kvier": "kvie",
    "vedvarende energikilder": "vedvarende energikilde",
    "nærtstående personer": "nærtstående",
    "nær pårørende": "nærtstående",  # Wait: keep 'nær pårørende' separate! Removing below.
}
# Keep 'nær pårørende' and 'nærtstående' strictly separate (distinct legal terms!)
EXPLICIT_TERM_LEMMA.pop("nær pårørende", None)
EXPLICIT_TERM_LEMMA.pop("nærtstående personer", None)

# Lexical nouns ending in -et (never strip -et from these loanwords/stems)
BLOCKED_ET_LEXICAL_STEMS: set[str] = {
    "cigaret", "raket", "billet", "paket", "toilet", "kabinet", "budget",
    "blanket", "etiket", "kasket", "kuvert", "buket", "komet", "planet",
    "magnet", "sonet", "stafet", "sekret", "dekreter",
}


def base_clean_term(raw_term: str) -> str:
    """Casefold, strip articles and parenthetical abbreviations, normalize whitespace."""
    t = clean_raw_term(raw_term).lower()
    # Strip trailing parenthetical alias like "persondata (oplysninger)" only if short
    # Actually keep parentheticals unless it's "(i det følgende ...)"
    t = re.sub(r"\s*\((?:i\s+det\s+følgende|herefter)\b[^)]*\)", "", t).strip()
    for art in LEADING_ARTICLES:
        if t.startswith(art) and len(t) > len(art) + 2:
            t = t[len(art):].strip()
            break
    # Strip leading "en eller flere " / "et eller flere "
    t = re.sub(r"^(?:en|et)\s+eller\s+flere\s+", "", t).strip()
    return norm_ws(t)


def _conservative_suffix_lemma_step(term: str, attested_terms: set[str]) -> str:
    """Single step of conservative Danish inflectional normalization."""
    if term in EXPLICIT_TERM_LEMMA:
        return EXPLICIT_TERM_LEMMA[term]

    parts = term.split()
    last = parts[-1]
    prefix = " ".join(parts[:-1])

    def rejoin(new_last: str) -> str:
        return f"{prefix} {new_last}".strip() if prefix else new_last

    # Safe unambiguous Danish derivational plural/definite suffixes
    safe_suffix_pairs = [
        ("hederne", "hed"), ("heder", "hed"), ("heden", "hed"),
        ("elserne", "else"), ("elser", "else"), ("elsen", "else"),
        ("ningerne", "ning"), ("ninger", "ning"), ("ningen", "ning"),
        ("skaberne", "skab"), ("skaber", "skab"), ("skabet", "skab"),
        ("tionerne", "tion"), ("tioner", "tion"), ("tionen", "tion"),
        ("iteterne", "itet"), ("iteter", "itet"), ("iteten", "itet"),
        ("ørerne", "ør"), ("ører", "ør"), ("øren", "ør"),
        ("isterne", "ist"), ("ister", "ist"), ("isten", "ist"),
        ("erne", "er"), ("ere", "er"),
    ]
    for suf, repl in safe_suffix_pairs:
        if last.endswith(suf) and len(last) - len(suf) + len(repl) >= 4:
            cand = rejoin(last[:-len(suf)] + repl)
            if cand in attested_terms:
                return cand

    # Corpus-attested simple definite/plural (-ene, -ne, -en, -et, -e) ONLY when stem is attested.
    # Phase C guards:
    #   1. NEVER strip '-r' from '-er' words (prevents agentive traps:
    #      'reder' -> 'rede', 'natarbejder' -> 'natarbejde', 'skifteholdsarbejder' -> 'skifteholdsarbejde').
    #   2. Block lexical '-et' stems (e.g. 'cigaret' -> 'cigar') and require stem >= 6 chars for '-et'.
    #   3. Do not strip '-e' from participles ending in '-ende' ('nærtstående', 'erhvervsdrivende').
    for suf in ("ene", "ne", "en", "et", "e", "r"):
        min_stem = 6 if suf == "et" else 4
        if last.endswith(suf) and len(last) - len(suf) >= min_stem:
            if suf == "r" and last.endswith("er"):
                continue
            if suf == "et" and (last in BLOCKED_ET_LEXICAL_STEMS or any(last.endswith(b) for b in BLOCKED_ET_LEXICAL_STEMS)):
                continue
            if suf == "e" and last.endswith("ende"):
                continue
            cand = rejoin(last[:-len(suf)])
            if cand in attested_terms and cand != term:
                return cand

    # Multi-word definite/plural adjective-noun normalization:
    # e.g. 'kompetente myndighed' -> 'kompetent myndighed', 'faste anlæg' -> 'fast anlæg'
    if len(parts) >= 2 and parts[0].endswith("e") and not parts[0].endswith("ende") and len(parts[0]) >= 5:
        cand_adj = parts[0][:-1] + " " + " ".join(parts[1:])
        if cand_adj in attested_terms:
            return cand_adj

    return term


def conservative_suffix_lemma(term: str, attested_terms: set[str]) -> str:
    """
    Idempotent (fixed-point) conservative Danish inflectional normalization.
    Guarantees lemma(lemma(t)) == lemma(t) for all terms t.
    """
    cur = term
    for _ in range(5):
        nxt = _conservative_suffix_lemma_step(cur, attested_terms)
        if nxt == cur:
            break
        cur = nxt
    return cur


def build_definition_record(
    doc_meta: dict[str, Any],
    xml_stats: dict[str, Any],
    para: str,
    stk: int,
    nr: str,
    site: str,
    pattern: str,
    source_format: str,
    raw_term: str,
    definition_text: str,
    lead_in: str,
    scope_kind: str,
    noise_flags: list[str],
) -> dict[str, Any]:
    body = norm_ws(definition_text)
    flags = list(noise_flags)
    if len(body) < 25:
        flags.append("short_body")
    if re.search(r"[\ufffd\x00-\x08\x0b\x0c\x0e-\x1f]", body):
        flags.append("encoding_or_ocr_artifact")

    modality = detect_clause_modality(body)
    if modality != "definition":
        flags.append(f"modality_{modality}")

    has_cit_ref, is_pure_cit = classify_citation_forwarding(body)
    if is_pure_cit:
        flags.append("pure_citation_forwarding")
    elif has_cit_ref:
        flags.append("contains_citation_ref")

    realm = detect_territorial_realm(doc_meta)
    if realm != "DK":
        flags.append(f"non_dk_realm_{realm}")
    is_dormant = "dormant_chapter" in flags
    commence_date = xml_stats.get("commencement_date", "")
    is_future = bool(xml_stats.get("is_future_dated", False))
    if is_future:
        flags.append("future_dated_commencement")
    is_temp_crisis = is_temporary_crisis_scheme(doc_meta)
    if is_temp_crisis:
        flags.append("temporary_crisis_scheme")

    ressort_raw = norm_ws(doc_meta.get("ressortName") or xml_stats.get("xml_ministry") or "")
    ressort_canon = canonicalize_ressort(ressort_raw)
    eli_path = doc_meta.get("retsinfoLink") or ""
    eli_url = f"https://www.retsinformation.dk{eli_path}" if eli_path.startswith("/") else eli_path
    clean_t = base_clean_term(raw_term)

    return {
        # Layer 1 (official XML / Retsinformation metadata & structure)
        "accn": doc_meta["accn"],
        "short_name": doc_meta.get("shortName", ""),
        "title": doc_meta.get("title", ""),
        "popular_title": doc_meta.get("popularTitle", ""),
        "document_type": doc_meta.get("documentType", ""),
        "document_type_eli": doc_meta.get("documentTypeEliCode", ""),
        "year": xml_stats.get("year") or "",
        "eli_url": eli_url,
        "ressort_raw": ressort_raw,
        "xml_ministry": xml_stats.get("xml_ministry", ""),
        "ressort_canonical": ressort_canon,
        "realm": realm,
        "commencement_date": commence_date,
        "para": para,
        "stk": stk,
        "nr": nr,
        "site": site,
        "source_format": source_format,
        # Layer 2 (deterministic parser output)
        "layer": "L2_deterministic_parser",
        "pattern": pattern,
        "raw_term": raw_term,
        "clean_term": clean_t,
        "normalized_term": clean_t,  # populated in pass 2
        "lead_in": lead_in,
        "definition_text": body,
        "char_len": len(body),
        "token_count": len(content_tokens(body)),
        "scope_kind": scope_kind,
        "clause_modality": modality,
        "has_citation_ref": has_cit_ref,
        "is_pure_citation_forwarding": is_pure_cit,
        "is_dormant_chapter": is_dormant,
        "is_future_dated": is_future,
        "is_temporary_crisis_scheme": is_temp_crisis,
        "is_repealed_in_snapshot": False,  # populated in pipeline pass
        "is_superseded_edition": False,    # populated in pipeline cross-version dedup pass
        "noise_flags": sorted(set(flags)),
    }


# ---------------------------------------------------------------------------
# Divergence Scoring (Deterministic, Zero LLM)
# ---------------------------------------------------------------------------

def jaccard_and_containment(t1: set[str], t2: set[str]) -> tuple[float, float, int, int]:
    if not t1 and not t2:
        return 1.0, 1.0, 0, 0
    inter = len(t1 & t2)
    union = len(t1 | t2)
    m = min(len(t1), len(t2))
    jacc = inter / union if union else 0.0
    cont = inter / m if m else 0.0
    return jacc, cont, inter, union


def is_active_dk_substantive(e: dict[str, Any]) -> bool:
    """
    Hardened active DK-only substantive eligibility predicate:
      - Territorial realm is Denmark ('DK') per Track 8's canonical partition
      - True definition modality (excludes 'også'/'ikke' extensions/exclusions)
      - Not pure citation-forwarding ('som defineret i...')
      - Not inside a dormant chapter ('Kapitel X (Udelades)/(Ophævet)')
      - Not future-dated beyond the corpus freeze date
      - Not a defunct temporary COVID-19 crisis compensation ordinance
      - Not explicitly repealed by an active replacement act in the same snapshot
      - Not a superseded earlier LOVH/BEKH edition within the same normalized-title family
      - >= 6 Danish content tokens
    """
    return (
        e.get("realm", "DK") == "DK"
        and e["clause_modality"] == "definition"
        and not e["is_pure_citation_forwarding"]
        and not e.get("is_dormant_chapter", False)
        and not e.get("is_future_dated", False)
        and not e.get("is_temporary_crisis_scheme", False)
        and not e.get("is_repealed_in_snapshot", False)
        and not e.get("is_superseded_edition", False)
        and e["token_count"] >= 6
    )


def score_term_cluster(term: str, entries: list[dict[str, Any]]) -> dict[str, Any]:
    """Compute deterministic active DK-only cross-ressort divergence metrics for one normalized term."""
    # Deduplicate identical (accn, site, definition_text) if any
    seen_keys = set()
    uniq_entries: list[dict[str, Any]] = []
    for e in entries:
        k = (e["accn"], e["site"], e["definition_text"])
        if k not in seen_keys:
            seen_keys.add(k)
            uniq_entries.append(e)

    docs = {e["accn"] for e in uniq_entries}
    dk_docs = {e["accn"] for e in uniq_entries if e.get("realm", "DK") == "DK"}
    realm_counts = Counter(e.get("realm", "DK") for e in uniq_entries)
    ressorts_canon = sorted({e["ressort_canonical"] for e in uniq_entries})
    ressorts_raw = sorted({e["ressort_raw"] for e in uniq_entries})
    doc_types = Counter(e["document_type"] for e in uniq_entries)
    is_alias = term in SHORTHAND_ALIAS_TERMS

    # Active DK-only substantive definitions (Phase C hardened)
    substantive = [e for e in uniq_entries if is_active_dk_substantive(e)]
    sub_ressorts = sorted({e["ressort_canonical"] for e in substantive})

    # Pre-tokenize
    tok_cache = [content_tokens(e["definition_text"]) for e in substantive]

    # Pick one representative per (accn, ressort) to avoid within-doc duplicate inflation,
    # keeping the longest substantive definition per document
    best_by_doc: dict[str, tuple[dict[str, Any], set[str]]] = {}
    for e, toks in zip(substantive, tok_cache):
        prev = best_by_doc.get(e["accn"])
        if prev is None or e["char_len"] > prev[0]["char_len"]:
            best_by_doc[e["accn"]] = (e, toks)

    rep_items = list(best_by_doc.values())
    # Cap pairwise comparisons deterministically if a mega-term has > 120 docs
    # by taking up to 8 longest/primary-statute docs per ressort (sorted deterministically)
    if len(rep_items) > 120:
        by_r: dict[str, list[tuple[dict[str, Any], set[str]]]] = defaultdict(list)
        for item in rep_items:
            by_r[item[0]["ressort_canonical"]].append(item)
        capped: list[tuple[dict[str, Any], set[str]]] = []
        for r in sorted(by_r):
            # Prefer Lov/Lovbekendtgørelse first, then longer defs, then accn
            s_list = sorted(
                by_r[r],
                key=lambda x: (
                    0 if x[0]["document_type"] in ("Lov", "Lovbekendtgørelse") else 1,
                    -x[0]["char_len"],
                    x[0]["accn"],
                ),
            )
            capped.extend(s_list[:8])
        pair_items = capped
    else:
        pair_items = sorted(rep_items, key=lambda x: (x[0]["ressort_canonical"], x[0]["accn"]))

    cross_pairs_total = 0
    low_overlap_pairs = 0
    jacc_sum = 0.0
    min_jacc = 1.0
    max_len_delta = 0
    best_divergent_pair: dict[str, Any] | None = None
    best_divergent_primary_pair: dict[str, Any] | None = None
    ressort_pair_flags: Counter[tuple[str, str]] = Counter()

    for (e1, t1), (e2, t2) in combinations(pair_items, 2):
        if e1["ressort_canonical"] == e2["ressort_canonical"]:
            continue
        cross_pairs_total += 1
        jacc, cont, inter, union = jaccard_and_containment(t1, t2)
        ldelta = abs(e1["char_len"] - e2["char_len"])
        lratio = max(e1["char_len"], e2["char_len"]) / max(1, min(e1["char_len"], e2["char_len"]))
        jacc_sum += jacc
        if jacc < min_jacc:
            min_jacc = jacc
        if ldelta > max_len_delta:
            max_len_delta = ldelta

        is_low = (jacc <= 0.15 and cont <= 0.25)
        if is_low:
            low_overlap_pairs += 1
            rpair = tuple(sorted((e1["ressort_canonical"], e2["ressort_canonical"])))
            ressort_pair_flags[rpair] += 1

            pair_obj = {
                "jaccard": round(jacc, 4),
                "containment": round(cont, 4),
                "shared_tokens": inter,
                "union_tokens": union,
                "length_delta_chars": ldelta,
                "length_ratio": round(lratio, 2),
                "review_status": "kræver juridisk review",
                "a": {
                    "accn": e1["accn"],
                    "short_name": e1["short_name"],
                    "title": e1["title"],
                    "document_type": e1["document_type"],
                    "realm": e1.get("realm", "DK"),
                    "ressort_canonical": e1["ressort_canonical"],
                    "ressort_raw": e1["ressort_raw"],
                    "site": e1["site"],
                    "eli_url": e1["eli_url"],
                    "raw_term": e1["raw_term"],
                    "scope_kind": e1["scope_kind"],
                    "definition_text": e1["definition_text"],
                },
                "b": {
                    "accn": e2["accn"],
                    "short_name": e2["short_name"],
                    "title": e2["title"],
                    "document_type": e2["document_type"],
                    "realm": e2.get("realm", "DK"),
                    "ressort_canonical": e2["ressort_canonical"],
                    "ressort_raw": e2["ressort_raw"],
                    "site": e2["site"],
                    "eli_url": e2["eli_url"],
                    "raw_term": e2["raw_term"],
                    "scope_kind": e2["scope_kind"],
                    "definition_text": e2["definition_text"],
                },
            }

            if best_divergent_pair is None or (
                (jacc, -min(e1["char_len"], e2["char_len"]), -ldelta)
                < (
                    best_divergent_pair["jaccard"],
                    -min(len(best_divergent_pair["a"]["definition_text"]), len(best_divergent_pair["b"]["definition_text"])),
                    -best_divergent_pair["length_delta_chars"],
                )
            ):
                best_divergent_pair = pair_obj

            both_primary = (
                e1["document_type"] in ("Lov", "Lovbekendtgørelse")
                and e2["document_type"] in ("Lov", "Lovbekendtgørelse")
            )
            if both_primary:
                if best_divergent_primary_pair is None or (
                    (jacc, -min(e1["char_len"], e2["char_len"]), -ldelta)
                    < (
                        best_divergent_primary_pair["jaccard"],
                        -min(
                            len(best_divergent_primary_pair["a"]["definition_text"]),
                            len(best_divergent_primary_pair["b"]["definition_text"]),
                        ),
                        -best_divergent_primary_pair["length_delta_chars"],
                    )
                ):
                    best_divergent_primary_pair = pair_obj

    mean_jacc = (jacc_sum / cross_pairs_total) if cross_pairs_total > 0 else 1.0
    low_ratio = (low_overlap_pairs / cross_pairs_total) if cross_pairs_total > 0 else 0.0

    # Composite deterministic fragmentation index (0 for document-local shorthand aliases):
    frag_index = 0.0
    if not is_alias and len(sub_ressorts) >= 2 and low_overlap_pairs > 0:
        frag_index = round(
            len(sub_ressorts) * math.log2(1 + len(best_by_doc)) * (1.0 - mean_jacc) * (0.5 + 0.5 * low_ratio),
            4,
        )

    if is_alias:
        review_status = "udeladt_shorthand_alias"
    elif low_overlap_pairs > 0:
        review_status = "kræver juridisk review"
    else:
        review_status = "ingen_lav_overlap_flag"

    return {
        "normalized_term": term,
        "is_shorthand_alias": is_alias,
        "definition_count": len(uniq_entries),
        "doc_count": len(docs),
        "dk_doc_count": len(dk_docs),
        "realm_counts": dict(realm_counts),
        "substantive_doc_count": len(best_by_doc),
        "ressort_count_canonical": len(ressorts_canon),
        "ressort_count_raw": len(ressorts_raw),
        "substantive_ressort_count": len(sub_ressorts),
        "ressorts_canonical": ressorts_canon,
        "substantive_ressorts": sub_ressorts,
        "doc_types": dict(doc_types),
        "raw_term_variants": sorted({e["raw_term"] for e in uniq_entries}),
        "cross_ressort_pairs_evaluated": cross_pairs_total,
        "low_overlap_pair_count": low_overlap_pairs,
        "low_overlap_pair_ratio": round(low_ratio, 4),
        "mean_cross_ressort_jaccard": round(mean_jacc, 4),
        "min_cross_ressort_jaccard": round(min_jacc, 4) if cross_pairs_total > 0 else None,
        "max_length_delta_chars": max_len_delta,
        "fragmentation_index": frag_index,
        "review_status": review_status,
        "most_divergent_pair": best_divergent_pair,
        "most_divergent_primary_statute_pair": best_divergent_primary_pair,
        "ressort_pair_low_overlap_counts": {f"{a} || {b}": c for (a, b), c in ressort_pair_flags.items()},
        "entries": uniq_entries,
    }


# ---------------------------------------------------------------------------
# Main Pipeline
# ---------------------------------------------------------------------------

def run_pipeline(
    manifest_path: Path = MANIFEST_PATH,
    xml_dir: Path = XML_DIR,
    html_dir: Path = HTML_DIR,
    out_dir: Path = RESULTS_V2_DIR,
    atlas_out_path: Path = DEFAULT_ATLAS_PATH,
    limit: int | None = None,
) -> dict[str, Any]:
    man = json.loads(manifest_path.read_text(encoding="utf-8"))
    freeze_date = (man.get("updated_utc") or "2026-12-10")[:10]
    files = man["files"][:limit] if limit else man["files"]
    realm_map = get_canonical_realm_map()

    # Map normalized shortName -> accn for deterministic repealed-in-snapshot detection
    short_key_to_accn: dict[tuple[str, int, str], str] = {}
    for f in files:
        sk = parse_short_name_key(f.get("shortName", ""))
        if sk:
            short_key_to_accn[sk] = f["accn"]

    all_defs: list[dict[str, Any]] = []
    repealed_accns: dict[str, str] = {}  # repealed_accn -> repealing_accn
    future_accns: set[str] = set()
    corpus_stats = {
        "corpus_freeze_date": freeze_date,
        "total_docs_scanned": len(files),
        "xml_body_docs": 0,
        "html_fallback_docs": 0,
        "xml_parse_errors": 0,
        "docs_with_definitions": 0,
        "docs_with_definitions_xml": 0,
        "docs_with_definitions_html": 0,
        "realm_doc_counts": Counter(),
        "realm_def_counts": Counter(),
        "pattern_counts": Counter(),
        "scope_counts": Counter(),
        "modality_counts": Counter(),
        "noise_flag_counts": Counter(),
        "doc_type_def_counts": Counter(),
        "ressort_def_counts": Counter(),
    }

    for f in files:
        realm = detect_territorial_realm(f, realm_map=realm_map)
        corpus_stats["realm_doc_counts"][realm] += 1
        xml_path = xml_dir / f["filename"]
        doc_defs: list[dict[str, Any]] = []
        if f.get("has_xml_body") and xml_path.exists():
            corpus_stats["xml_body_docs"] += 1
            doc_defs, st = extract_from_xml_doc(f, xml_path, freeze_date=freeze_date)
            if st["xml_parse_error"]:
                corpus_stats["xml_parse_errors"] += 1
            if st.get("is_future_dated", False):
                future_accns.add(f["accn"])
            if realm == "DK" and not st.get("is_future_dated", False):
                for rk in st.get("repealed_keys", []):
                    target_accn = short_key_to_accn.get(rk)
                    if target_accn and target_accn != f["accn"]:
                        repealed_accns[target_accn] = f["accn"]
            if doc_defs:
                corpus_stats["docs_with_definitions_xml"] += 1
        else:
            corpus_stats["html_fallback_docs"] += 1
            fb = f.get("html_fallback")
            if fb and (html_dir / fb).exists():
                doc_defs, _ = extract_from_html_fallback(f, html_dir / fb, xml_path)
                if doc_defs:
                    corpus_stats["docs_with_definitions_html"] += 1

        if doc_defs:
            corpus_stats["docs_with_definitions"] += 1
            all_defs.extend(doc_defs)

    # Active-first cross-version deduplication across normalized DK instrument families (Astra #5 fix)
    superseded_accns = identify_superseded_active_editions(
        files,
        future_accns=future_accns,
        repealed_accns=set(repealed_accns.keys()),
        realm_map=realm_map,
    )

    # Mark definitions belonging to acts explicitly repealed OR superseded earlier editions
    for d in all_defs:
        if d["accn"] in repealed_accns:
            d["is_repealed_in_snapshot"] = True
            d["repealed_by_accn"] = repealed_accns[d["accn"]]
            if "repealed_in_snapshot" not in d["noise_flags"]:
                d["noise_flags"] = sorted(set(d["noise_flags"]) | {"repealed_in_snapshot"})
        if d["accn"] in superseded_accns:
            d["is_superseded_edition"] = True
            d["superseded_by_accn"] = superseded_accns[d["accn"]]
            if "superseded_edition" not in d["noise_flags"]:
                d["noise_flags"] = sorted(set(d["noise_flags"]) | {"superseded_edition"})

    # Pass 2: Corpus-anchored idempotent conservative Danish term normalization
    attested_clean_terms = {d["clean_term"] for d in all_defs}
    norm_merges: dict[str, set[str]] = defaultdict(set)
    for d in all_defs:
        ct = d["clean_term"]
        nt = conservative_suffix_lemma(ct, attested_clean_terms)
        d["normalized_term"] = nt
        if nt != ct:
            norm_merges[nt].add(ct)

    # Update summary counters
    for d in all_defs:
        corpus_stats["realm_def_counts"][d["realm"]] += 1
        corpus_stats["pattern_counts"][d["pattern"]] += 1
        corpus_stats["scope_counts"][d["scope_kind"]] += 1
        corpus_stats["modality_counts"][d["clause_modality"]] += 1
        corpus_stats["doc_type_def_counts"][d["document_type"]] += 1
        corpus_stats["ressort_def_counts"][d["ressort_canonical"]] += 1
        for nf in d["noise_flags"]:
            corpus_stats["noise_flag_counts"][nf] += 1

    # Cluster by normalized_term
    by_term: dict[str, list[dict[str, Any]]] = defaultdict(list)
    for d in all_defs:
        by_term[d["normalized_term"]].append(d)

    # Score clusters (default: active DK-only within-realm; shorthand aliases excluded from rankings & matrix)
    term_clusters: dict[str, dict[str, Any]] = {}
    ressort_matrix_terms: Counter[tuple[str, str]] = Counter()
    ressort_matrix_pairs: Counter[tuple[str, str]] = Counter()
    excluded_shorthand_aliases_found: list[dict[str, Any]] = []

    for term in sorted(by_term.keys()):
        cl = score_term_cluster(term, by_term[term])
        term_clusters[term] = cl
        if cl["is_shorthand_alias"]:
            if cl["low_overlap_pair_count"] > 0:
                excluded_shorthand_aliases_found.append({
                    "normalized_term": term,
                    "substantive_doc_count": cl["substantive_doc_count"],
                    "substantive_ressort_count": cl["substantive_ressort_count"],
                    "low_overlap_pair_count": cl["low_overlap_pair_count"],
                })
            continue
        if cl["low_overlap_pair_count"] > 0:
            for rpair_key, cnt in cl["ressort_pair_low_overlap_counts"].items():
                r1, r2 = rpair_key.split(" || ")
                ressort_matrix_terms[(r1, r2)] += 1
                ressort_matrix_pairs[(r1, r2)] += cnt

    # Non-DK realm summary (Track 8 canonical GL / FO partition, reported separately for full transparency)
    non_dk_realm_stats: dict[str, Any] = {}
    for rlm in ("GL", "FO"):
        r_defs = [d for d in all_defs if d["realm"] == rlm]
        r_docs = {d["accn"] for d in r_defs}
        r_terms = {d["normalized_term"] for d in r_defs}
        non_dk_realm_stats[rlm] = {
            "total_docs_in_manifest": corpus_stats["realm_doc_counts"].get(rlm, 0),
            "docs_with_definitions": len(r_docs),
            "definitions_extracted": len(r_defs),
            "unique_normalized_terms": len(r_terms),
        }

    # Rank fragmented conceptual terms (active DK-only, excluding shorthand aliases)
    multi_ressort_terms = [
        cl for cl in term_clusters.values()
        if not cl["is_shorthand_alias"] and cl["substantive_ressort_count"] >= 2
    ]
    divergent_terms = [
        cl for cl in multi_ressort_terms if cl["low_overlap_pair_count"] > 0
    ]
    high_freq_divergent_terms = [
        cl for cl in divergent_terms if cl["substantive_doc_count"] >= 5 and cl["substantive_ressort_count"] >= 2
    ]

    ranked_divergent = sorted(
        divergent_terms,
        key=lambda x: (-x["fragmentation_index"], -x["substantive_ressort_count"], -x["substantive_doc_count"], x["normalized_term"]),
    )

    summary = {
        "schema_version": "track10_definitionsatlas_v2.0_integrated",
        "realm_partition_source": "Track 8 RealmPartition (9,217 DK / 537 GL / 388 FO)",
        "corpus_stats": {
            **{k: (dict(v) if isinstance(v, Counter) else v) for k, v in corpus_stats.items()},
            "total_definitions_extracted": len(all_defs),
            "dk_definitions_extracted": sum(1 for d in all_defs if d["realm"] == "DK"),
            "non_dk_definitions_extracted": sum(1 for d in all_defs if d["realm"] != "DK"),
            "unique_clean_terms": len(attested_clean_terms),
            "unique_normalized_terms": len(term_clusters),
            "normalized_merge_groups": len(norm_merges),
            "substantive_definitions": sum(1 for d in all_defs if is_active_dk_substantive(d)),
            "pure_citation_forwarding_definitions": sum(1 for d in all_defs if d["is_pure_citation_forwarding"]),
            "extension_or_exclusion_clauses": sum(1 for d in all_defs if d["clause_modality"] != "definition"),
            "dormant_chapter_definitions": sum(1 for d in all_defs if d["is_dormant_chapter"]),
            "future_dated_definitions": sum(1 for d in all_defs if d["is_future_dated"]),
            "temporary_crisis_scheme_definitions": sum(1 for d in all_defs if d["is_temporary_crisis_scheme"]),
            "repealed_in_snapshot_definitions": sum(1 for d in all_defs if d["is_repealed_in_snapshot"]),
            "repealed_in_snapshot_accns": dict(sorted(repealed_accns.items())),
            "superseded_edition_definitions": sum(1 for d in all_defs if d.get("is_superseded_edition", False)),
            "superseded_edition_accns": dict(sorted(superseded_accns.items())),
            "excluded_shorthand_alias_divergent_terms": excluded_shorthand_aliases_found,
            "terms_in_ge2_ressorts_all": sum(1 for cl in term_clusters.values() if cl["ressort_count_canonical"] >= 2),
            "terms_in_ge2_ressorts_substantive": len(multi_ressort_terms),
            "terms_with_cross_ressort_low_overlap": len(divergent_terms),
            "high_freq_terms_with_cross_ressort_low_overlap_ge5docs": len(high_freq_divergent_terms),
            "terms_with_primary_statute_divergence_lov_lbk": sum(
                1 for cl in divergent_terms if cl["most_divergent_primary_statute_pair"] is not None
            ),
        },
        "non_dk_realm_stats": non_dk_realm_stats,
        "canonical_ressort_map": CANONICAL_RESSORT_MAP,
        "shorthand_alias_terms_filter": sorted(SHORTHAND_ALIAS_TERMS),
        "normalization_merges_sample": {k: sorted(v) for k, v in sorted(norm_merges.items())},
        "top_50_fragmented_terms": [
            {k: v for k, v in cl.items() if k != "entries"}
            for cl in ranked_divergent[:50]
        ],
        "top_100_fragmented_terms_csv_rows": [
            {
                "rank": i,
                "normalized_term": cl["normalized_term"],
                "fragmentation_index": cl["fragmentation_index"],
                "substantive_doc_count": cl["substantive_doc_count"],
                "substantive_ressort_count": cl["substantive_ressort_count"],
                "low_overlap_pair_count": cl["low_overlap_pair_count"],
                "low_overlap_pair_ratio": cl["low_overlap_pair_ratio"],
                "mean_cross_ressort_jaccard": cl["mean_cross_ressort_jaccard"],
                "min_cross_ressort_jaccard": cl["min_cross_ressort_jaccard"],
                "max_length_delta_chars": cl["max_length_delta_chars"],
                "review_status": cl["review_status"],
                "ressorts": "; ".join(cl["substantive_ressorts"]),
            }
            for i, cl in enumerate(ranked_divergent[:100], 1)
        ],
        "ressort_matrix_top_pairs": [
            {
                "ressort_a": r1,
                "ressort_b": r2,
                "divergent_term_count": tcnt,
                "low_overlap_pair_count": ressort_matrix_pairs[(r1, r2)],
            }
            for (r1, r2), tcnt in ressort_matrix_terms.most_common(50)
        ],
        "ressort_matrix_all_pairs": [
            {
                "ressort_a": r1,
                "ressort_b": r2,
                "divergent_term_count": tcnt,
                "low_overlap_pair_count": ressort_matrix_pairs[(r1, r2)],
            }
            for (r1, r2), tcnt in ressort_matrix_terms.most_common()
        ],
    }

    # Build full atlas.json (written to gitignored data/definitions_atlas.json by default)
    atlas = {
        "schema_version": "track10_definitionsatlas_v2.0_integrated",
        "disclaimer": (
            "Ikke en officiel version af dansk lovgivning. Den bindende kundgørelse sker i Lovtidende "
            "(jf. lovtidendelovens § 3), og det statslige retsinformationssystem er Retsinformation.dk. "
            "Alle divergens-flags er deterministiske Lag 2-metrikker (aktiv DK-kun inden for Track 8's "
            "kerne-verificerede Rigsfællesskabs-partition, med tværversions-deduplikering) og kræver juridisk review."
        ),
        "summary": summary["corpus_stats"],
        "non_dk_realm_stats": non_dk_realm_stats,
        "canonical_ressort_map": CANONICAL_RESSORT_MAP,
        "terms": {
            term: {
                "normalized_term": cl["normalized_term"],
                "is_shorthand_alias": cl["is_shorthand_alias"],
                "definition_count": cl["definition_count"],
                "doc_count": cl["doc_count"],
                "dk_doc_count": cl["dk_doc_count"],
                "realm_counts": cl["realm_counts"],
                "substantive_doc_count": cl["substantive_doc_count"],
                "ressort_count_canonical": cl["ressort_count_canonical"],
                "substantive_ressort_count": cl["substantive_ressort_count"],
                "ressorts_canonical": cl["ressorts_canonical"],
                "mean_cross_ressort_jaccard": cl["mean_cross_ressort_jaccard"],
                "min_cross_ressort_jaccard": cl["min_cross_ressort_jaccard"],
                "low_overlap_pair_count": cl["low_overlap_pair_count"],
                "max_length_delta_chars": cl["max_length_delta_chars"],
                "fragmentation_index": cl["fragmentation_index"],
                "review_status": cl["review_status"],
                "entries": [
                    {
                        "accn": e["accn"],
                        "short_name": e["short_name"],
                        "document_type": e["document_type"],
                        "year": e["year"],
                        "realm": e["realm"],
                        "commencement_date": e["commencement_date"],
                        "eli_url": e["eli_url"],
                        "ressort_canonical": e["ressort_canonical"],
                        "ressort_raw": e["ressort_raw"],
                        "site": e["site"],
                        "pattern": e["pattern"],
                        "source_format": e["source_format"],
                        "raw_term": e["raw_term"],
                        "scope_kind": e["scope_kind"],
                        "clause_modality": e["clause_modality"],
                        "is_pure_citation_forwarding": e["is_pure_citation_forwarding"],
                        "is_dormant_chapter": e["is_dormant_chapter"],
                        "is_future_dated": e["is_future_dated"],
                        "is_temporary_crisis_scheme": e["is_temporary_crisis_scheme"],
                        "is_repealed_in_snapshot": e["is_repealed_in_snapshot"],
                        "is_superseded_edition": e.get("is_superseded_edition", False),
                        "noise_flags": e["noise_flags"],
                        "definition_text": e["definition_text"],
                    }
                    for e in cl["entries"]
                ],
            }
            for term, cl in sorted(term_clusters.items())
        },
    }

    out_dir.mkdir(parents=True, exist_ok=True)
    (out_dir / "definitions_summary_stats.json").write_text(
        json.dumps(summary, ensure_ascii=False, indent=2) + "\n", encoding="utf-8"
    )
    atlas_out_path.parent.mkdir(parents=True, exist_ok=True)
    atlas_out_path.write_text(
        json.dumps(atlas, ensure_ascii=False, separators=(",", ":")), encoding="utf-8"
    )

    # Write definitions_ressort_matrix.csv
    with (out_dir / "definitions_ressort_matrix.csv").open("w", newline="", encoding="utf-8") as fh:
        w = csv.writer(fh)
        w.writerow(["ressort_a", "ressort_b", "divergent_term_count", "low_overlap_pair_count"])
        for (r1, r2), tcnt in ressort_matrix_terms.most_common():
            w.writerow([r1, r2, tcnt, ressort_matrix_pairs[(r1, r2)]])

    # Write definitions_top_fragmented_terms.csv
    with (out_dir / "definitions_top_fragmented_terms.csv").open("w", newline="", encoding="utf-8") as fh:
        w = csv.writer(fh)
        w.writerow([
            "rank", "normalized_term", "fragmentation_index", "substantive_doc_count",
            "substantive_ressort_count", "low_overlap_pair_count", "low_overlap_pair_ratio",
            "mean_cross_ressort_jaccard", "min_cross_ressort_jaccard", "max_length_delta_chars",
            "review_status", "ressorts",
        ])
        for row in summary["top_100_fragmented_terms_csv_rows"]:
            w.writerow([
                row["rank"], row["normalized_term"], row["fragmentation_index"],
                row["substantive_doc_count"], row["substantive_ressort_count"],
                row["low_overlap_pair_count"], row["low_overlap_pair_ratio"],
                row["mean_cross_ressort_jaccard"], row["min_cross_ressort_jaccard"],
                row["max_length_delta_chars"], row["review_status"], row["ressorts"],
            ])

    return summary


def main() -> int:
    ap = argparse.ArgumentParser(description="Track 10: Nationalt Definitionsatlas extractor")
    ap.add_argument("--manifest", type=Path, default=MANIFEST_PATH)
    ap.add_argument("--xml-dir", type=Path, default=XML_DIR)
    ap.add_argument("--html-dir", type=Path, default=HTML_DIR)
    ap.add_argument("--out-dir", type=Path, default=RESULTS_V2_DIR)
    ap.add_argument("--atlas-out", type=Path, default=DEFAULT_ATLAS_PATH)
    ap.add_argument("--limit", type=int, default=None)
    args = ap.parse_args()

    summary = run_pipeline(args.manifest, args.xml_dir, args.html_dir, args.out_dir, args.atlas_out, args.limit)
    cs = summary["corpus_stats"]
    print("=== Track 10: Nationalt Definitionsatlas ===")
    print(f"Docs scanned:                {cs['total_docs_scanned']} (XML: {cs['xml_body_docs']}, HTML fallback: {cs['html_fallback_docs']})")
    print(f"Docs with definitions:       {cs['docs_with_definitions']} (XML: {cs['docs_with_definitions_xml']}, HTML: {cs['docs_with_definitions_html']})")
    print(f"Total definitions extracted: {cs['total_definitions_extracted']}")
    print(f"  Substantive definitions:   {cs['substantive_definitions']}")
    print(f"  Pure citation-forwarding:  {cs['pure_citation_forwarding_definitions']}")
    print(f"  Extension/exclusion:       {cs['extension_or_exclusion_clauses']}")
    print(f"Unique clean terms:          {cs['unique_clean_terms']}")
    print(f"Unique normalized terms:     {cs['unique_normalized_terms']} ({cs['normalized_merge_groups']} merge groups)")
    print(f"Terms in >=2 ressorter:      {cs['terms_in_ge2_ressorts_substantive']} (substantive) / {cs['terms_in_ge2_ressorts_all']} (all)")
    print(f"Cross-ressort divergent:     {cs['terms_with_cross_ressort_low_overlap']} (high-freq >=5 docs: {cs['high_freq_terms_with_cross_ressort_low_overlap_ge5docs']})")
    print(f"Primary-statute (LOV/LBK):   {cs['terms_with_primary_statute_divergence_lov_lbk']} terms with LOV/LBK cross-ressort divergence")
    print("\nTop 20 most fragmented terms:")
    for i, t in enumerate(summary["top_50_fragmented_terms"][:20], 1):
        print(
            f"  {i:2d}. {t['normalized_term']:30s} | frag={t['fragmentation_index']:6.2f} "
            f"| docs={t['substantive_doc_count']:3d} | res={t['substantive_ressort_count']:2d} "
            f"| low_pairs={t['low_overlap_pair_count']:4d} | mean_jacc={t['mean_cross_ressort_jaccard']:.3f}"
        )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
