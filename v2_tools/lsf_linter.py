#!/usr/bin/env python3
"""
lsf_linter.py — Deterministic Pre-Promulgation "Lov-linter" for Live Folketinget Bills (LSF).

Checks any Danish parliamentary bill in Lex Dania 2.1 XML (`LSF`) against the full
10,142-instrument in-force corpus (`data/parsed_tier2.json`):
  1. Internal bill & proposed-text citation integrity + missing-`§` & drafting-syntax typo checks
  2. Amending target existence checks against current `LBKH`/`LOVH` paragraph tables
     (explicitly tracking post-LBK amending clauses & intra-bill insertions/renumberings)
  3. Cross-corpus & intra-statute blast-radius impact reports across all 10,142 in-force
     instruments (`LBKH`, `LOVH`, `BEKH`, `ANDH`, `DSKH`), including stk-shift & act-repeal alerts
  4. Entry-into-force timeline check flagging penal (or general) provisions entering into force
     before the obligation/rule they cite (including fixed-date vs. ministerial-order splits)

Zero external dependencies (Python 3 standard library only). Strictly read-only on `data/`.
"""
from __future__ import annotations

import argparse
import difflib
import json
import re
import sys
import xml.etree.ElementTree as ET
from collections import Counter, defaultdict
from dataclasses import dataclass, field
from datetime import date, datetime, timezone
from pathlib import Path
from typing import Any

ROOT = Path(__file__).resolve().parent.parent
DEFAULT_CORPUS = ROOT / "data" / "parsed_tier2.json"

# ---------------------------------------------------------------------------
# Text & Paragraph Normalization Helpers
# ---------------------------------------------------------------------------

RE_WS = re.compile(r"\s+")
RE_INVISIBLE = re.compile(r"[\u200b\u200c\u200d\ufeff\u00ad]")

MONTHS_DA = {
    "januar": 1, "februar": 2, "marts": 3, "april": 4,
    "maj": 5, "juni": 6, "juli": 7, "august": 8,
    "september": 9, "oktober": 10, "november": 11, "december": 12,
}

RE_DA_DATE = re.compile(
    r"\b(?:den\s+)?(\d{1,2})\.\s*(januar|februar|marts|april|maj|juni|juli|august|september|oktober|november|december)\s+(\d{4})\b",
    re.I,
)


def norm_ws(s: str) -> str:
    s = RE_INVISIBLE.sub("", s)
    return RE_WS.sub(" ", s.replace("\xa0", " ")).strip()


def norm_para_key(num: str, letter: str | None = None) -> str:
    n = str(int(num))
    if letter and letter.strip():
        return f"{n} {letter.strip().lower()}"
    return n


def norm_title(s: str) -> str:
    s = norm_ws(s).lower()
    s = re.sub(r"\(\*\s*\d+\)", "", s)
    s = re.sub(r"\s*\([^)]*\)\s*$", "", s)
    s = re.sub(r"[.,;:]+$", "", s)
    return norm_ws(s)


def text_without_nota(el: ET.Element) -> str:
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


def extract_guillemets(text: str) -> list[str]:
    """Extract all top-level Danish guillemet-quoted spans »...«."""
    spans: list[str] = []
    depth = 0
    buf: list[str] = []
    for ch in text:
        if ch == "»":
            if depth > 0:
                buf.append(ch)
            depth += 1
        elif ch == "«":
            if depth > 0:
                depth -= 1
                if depth == 0:
                    spans.append("".join(buf))
                    buf = []
                else:
                    buf.append(ch)
        elif depth > 0:
            buf.append(ch)
    return spans


def strip_guillemets(text: str) -> str:
    out: list[str] = []
    depth = 0
    for ch in text:
        if ch == "»":
            depth += 1
        elif ch == "«":
            if depth > 0:
                depth -= 1
        elif depth == 0:
            out.append(ch)
    return "".join(out)


def parse_da_date(text: str) -> str | None:
    m = RE_DA_DATE.search(text)
    if not m:
        return None
    d = int(m.group(1))
    mo = MONTHS_DA[m.group(2).lower()]
    y = int(m.group(3))
    try:
        return date(y, mo, d).isoformat()
    except ValueError:
        return None


# ---------------------------------------------------------------------------
# Citation Regexes (adapted cleanly from tools/parse_xml.py v7.1)
# ---------------------------------------------------------------------------

PARA_LETTER = r"(?:[a-zA-Z](?![a-zæøåA-ZÆØÅ])|\s+(?:[a-hj-zA-Z]|i(?!\s+(?!i\s)[a-zæøåA-ZÆØÅ0-9]))(?![a-zæøåA-ZÆØÅ]))"
PARA_NUM = rf"\d+(?!\d|\s*\))(?:{PARA_LETTER})?"
STK_NUM = (
    r"\d+(?!\d|\s*\)|\s*\.\s*(?:pkt|punktum|led|og|eller|[-–—])"
    r"|\s+(?:[a-hj-zA-Z]|i(?!\s+[a-zæøåA-ZÆØÅ0-9]))(?![a-zæøå])|\s*,\s*stk\b"
    r"|\s*(?:kr\.?|pct\.?|%|mio\.?|mia\.?|dage\b|måneder\b|år\b|timer\b|minutter\b|ha\b|km\b|kg\b|ton\b|kWh\b|MWh\b|GWh\b))"
)
STK_ITEM = rf"{STK_NUM}(?:\s*[-–—]\s*{STK_NUM})?"
STK_SPEC = (
    rf"(?:,\s*stk\.\s*{STK_ITEM}"
    rf"(?:(?:\s*,\s*(?:stk\.\s*)?|\s+(?:og|eller)\s+(?:stk\.\s*)?){STK_ITEM})*)*"
)
EXTRA_SUB = (
    r"(?:,\s*(?:"
    r"nr\.\s*\d+(?:\s*(?:[-–—]|og|eller|,)\s*\d+)*|"
    r"litra\s+[a-z](?![a-zæøå])(?:\s*(?:[-–—]|og|eller|,)\s*(?:litra\s+)?(?:[a-hj-z]|i(?!\s+(?:lov|bekendtgørelse|denne|nærværende|anordning|samme|forordning|direktiv|kapitel|afsnit|bilag|medfør|henhold)\b))(?![a-zæøå]))*|"
    r"\d+\.\s*(?:(?:[-–—]|og|eller)\s*\d+\.\s*)*(?:pkt\.|punktum|led)|"
    r"(?:sidste|første|andet|tredje)\s*(?:pkt\.|punktum|led)"
    r"))*"
)
BARE_PARA_ITEM = rf"{PARA_NUM}(?:\s*[-–—]\s*(?:§\s*)?{PARA_NUM})?{STK_SPEC}{EXTRA_SUB}"
ONE_SINGULAR = rf"§\s*{BARE_PARA_ITEM}"
ONE_PLURAL = (
    rf"§§\s*{BARE_PARA_ITEM}"
    rf"(?:(?:\s*,\s*(?:og|eller|samt|henholdsvis)?\s*|\s+(?:og|eller|samt|henholdsvis)\s+)(?:§§?\s*)?{BARE_PARA_ITEM})*"
)
ONE_ENTRY = rf"(?:{ONE_PLURAL}|{ONE_SINGULAR})"
RE_CIT_GROUP = re.compile(
    rf"({ONE_ENTRY}(?:(?:\s*,\s*(?:(?:og|eller|samt|henholdsvis|jfr?\.(?!\s+dog))\s+)?|\s+(?:og|eller|samt|henholdsvis|jfr?\.(?!\s+dog))\s+){ONE_ENTRY})*)"
)

RE_INTRA_STK = re.compile(
    rf"\b(?:efter|jf\.(?:\s+dog)?|jfr\.(?:\s+dog)?|nævnt\s+i|omhandlet\s+i|angivet\s+i|fastsat\s+i|omfattet\s+af|anført\s+i|opregnet\s+i|beskrevet\s+i|bestemt\s+i|henhold\s+til|medfør\s+af|overtrædelse\s+af|de\s+i|den\s+i|det\s+i)\s+"
    rf"(stk\.\s*{STK_ITEM}(?:(?:\s*,\s*(?:stk\.\s*)?|\s+(?:og|eller)\s+(?:stk\.\s*)?){STK_ITEM})*)",
    re.I,
)

RE_PREFIX_POSSESSIVE = re.compile(
    r"(?:^|[\s(,;])("
    r"[a-zæøå][a-zæøå\-]{2,50}lov(?:en)?s|"
    r"[a-zæøå][a-zæøå\-]{2,50}bekendtgørelsens|"
    r"grundlovens|barnets\s+lovs|kriminallovens|"
    r"(?:samme|nævnte|ovennævnte|forannævnte|sidstnævnte|pågældende|vedkommende|tidligere)\s+lovs|"
    r"(?:denne\s+)?bekendtgørelsens|anordningens|lovbekendtgørelsens|vedtægtens|overenskomstens|traktatens|konventionens|forordningens|direktivets"
    r")(?:\s+kapitel\s+(?:\d+|[IVXLCDM]+)(?:\s*(?:[-–—]|,|og|eller)\s*(?:\d+|[IVXLCDM]+))*\s*(?:,|og|eller))?\s*$",
    re.I,
)

EXT_INSTRUMENT_CORE = (
    r"lov\s+om\s+[^.,;:()]+?(?:\s+m\.(?:v|m|fl)\.?)?(?=\s+(?:som|der|hvis|når|med|eller|og\s+(?:i|efter|som|hvis|for|ved|fra|til|af|§)|for\s+så\s+vidt|er\b|skal|kan|må|gælder|finder|omfatter|fastsætter|henlægges|delegeres|udøves|jf\.|jfr\.|nævnte|omhandlede|angivne)|[.,;:()]|$)|"
    r"lov\s+for\s+(?:grønland|færøerne)\s+om\s+[^.,;()]{3,100}|"
    r"[a-zæøå][a-zæøå\-]{2,45}lov\s+for\s+(?:grønland|færøerne)|"
    r"lov\s+nr\.\s*\d+\s+af\s+\d+\.\s*[a-zæøå]+\s+\d{4}|"
    r"lov\s+af\s+\d+\.\s*[a-zæøå]+\s+\d{4}|"
    r"lovbekendtgørelse\s+nr\.\s*\d+\s+af\s+\d+\.\s*[a-zæøå]+\s+\d{4}|"
    r"bekendtgørelsen?\s+(?:om|nr\.)\s+[^.,;()]{3,100}|"
    r"[a-zæøå][a-zæøå\-]{2,45}bekendtgørelsen\b|"
    r"(?:kongelig\s+)?anordning\s+[^.,;()]{3,100}|"
    r"(?:aftale|overenskomst|traktat|konvention|cirkulæreskrivelse|cirkulære)\s+(?:af|nr\.|om)\s+[^.,;()]{3,100}|"
    r"landstingslov\s+[^.,;()]{3,100}|"
    r"inatsisartutlov\s+[^.,;()]{3,100}|"
    r"kriminallov(?:en)?(?:\s+for\s+grønland)?|"
    r"borgerlig\s+straffelov|"
    r"den\s+(?:tidligere|hidtil\s+gældende|dagældende|gamle|oprindelige)\s+[a-zæøå\-\s]{0,30}lov[a-zæøå]*|"
    r"(?:samme|nævnte|ovennævnte|forannævnte|pågældende|vedkommende)\s+lov|"
    r"barnets\s+lov|"
    r"danmarks\s+riges\s+grundlov|"
    r"grundloven|"
    r"[a-zæøå][a-zæøå\-]{2,45}loven\b"
)

RE_POSTFIX_EXT = re.compile(
    rf"^\s*(?:,?\s+om\s+(?:(?!\.\s+[A-ZÆØÅ])[^;()]){{2,75}}?)?,?\s*(?:i|efter)\s+({EXT_INSTRUMENT_CORE})",
    re.I,
)
RE_PREFIX_EXT = re.compile(
    rf"(?:^|[\s(,;])(?:i|efter|jf\.|jfr\.|ved|af)\s+({EXT_INSTRUMENT_CORE})\s*,?\s*$",
    re.I,
)
RE_INTERNAL_PREFIX = re.compile(r"(?:denne\s+lovs|nærværende\s+lovs|(?<![a-zæøå\-])lovens)\s*$", re.I)
RE_INTERNAL_POSTFIX = re.compile(r"^\s*,?\s*i\s+(?:denne\s+lov|nærværende\s+lov|loven)\b", re.I)

DK_ALPHA = "abcdefghijklmnopqrstuvwxyzæøå"

RE_PARA_SINGLE = re.compile(r"^§§?\s*(\d+)\s*([a-zæøå]{1,2})?(?:\s*[\.,:;])?$", re.I)
RE_PARA_RANGE = re.compile(
    r"^§§?\s*(\d+)\s*([a-zæøå])?\s*[-–—]\s*(\d+)\s*([a-zæøå])?(?:\s*[\.,:;])?$", re.I
)
RE_PARA_PAIR = re.compile(
    r"^§§?\s*(\d+)\s*([a-zæøå]{1,2})?\s+og\s+(?:§\s*)?(\d+)\s*([a-zæøå]{1,2})?(?:\s*[\.,:;])?$", re.I
)
RE_STK_EXP = re.compile(r"^Stk\.\s*(\d+)(?:\s*[-–—]\s*(\d+))?\.?$", re.I)


def expand_para_header(exp_text: str) -> list[str]:
    """Expand Danish paragraph header into canonical keys using strict grammar & Danish alphabet.

    Supports single paragraphs (`§ 12`, `§ 12 a`, `§ 12 aa`), pairs (`§§ 12 a og 12 b`),
    and ranges (`§§ 1 æ-1 å`, `§§ 1-2 æ`). Rejects malformed/unsupported identifiers by
    returning `[]` rather than silently truncating or mutating them into another address.
    """
    s = norm_ws(exp_text).rstrip(".,:;")
    m = RE_PARA_SINGLE.match(s)
    if m:
        return [norm_para_key(m.group(1), m.group(2))]
    m = RE_PARA_PAIR.match(s)
    if m:
        return [norm_para_key(m.group(1), m.group(2)), norm_para_key(m.group(3), m.group(4))]
    m = RE_PARA_RANGE.match(s)
    if m:
        n1, l1, n2, l2 = int(m.group(1)), m.group(2), int(m.group(3)), m.group(4)
        l1 = l1.lower() if l1 else None
        l2 = l2.lower() if l2 else None
        if l1 is not None and l1 not in DK_ALPHA:
            return []
        if l2 is not None and l2 not in DK_ALPHA:
            return []
        keys: list[str] = []
        if n1 == n2 and l2 is not None:
            if l1 is None:
                keys.append(str(n1))
                start_idx = 0
            else:
                start_idx = DK_ALPHA.index(l1)
            end_idx = DK_ALPHA.index(l2)
            if start_idx > end_idx:
                return []
            for ch in DK_ALPHA[start_idx : end_idx + 1]:
                keys.append(f"{n1} {ch}")
            return keys
        elif n1 < n2 and (n2 - n1) <= 100:
            if l1 is not None:
                keys.append(f"{n1} {l1}")
                for n in range(n1 + 1, n2 + 1):
                    keys.append(str(n))
            else:
                for n in range(n1, n2 + 1):
                    keys.append(str(n))
            if l2 is not None:
                end_idx = DK_ALPHA.index(l2)
                for ch in DK_ALPHA[: end_idx + 1]:
                    keys.append(f"{n2} {ch}")
            return keys
        return []
    return []


def parse_stk_block(stk_block: str) -> list[int]:
    if not stk_block or "stk." not in stk_block.lower():
        return [0]
    nums: list[int] = []
    cleaned = re.sub(r"stk\.\s*", "", stk_block, flags=re.I)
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


def parse_items_in_group(group_text: str) -> list[tuple[str, int, bool]]:
    clean = re.sub(
        r",\s*(?:"
        r"nr\.\s*\d+(?:\s*(?:[-–—]|og|eller|,)\s*\d+)*|"
        r"litra\s+[a-z](?![a-zæøå])(?:\s*(?:[-–—]|og|eller|,)\s*(?:litra\s+)?(?:[a-hj-z]|i(?!\s+(?:lov|bekendtgørelse|denne|nærværende|anordning|samme|forordning|direktiv|kapitel|afsnit|bilag|medfør|henhold)\b))(?![a-zæøå]))*|"
        r"\d+\.\s*(?:(?:[-–—]|og|eller)\s*\d+\.\s*)*(?:pkt\.|punktum|led)|"
        r"(?:sidste|første|andet|tredje)\s*(?:pkt\.|punktum|led)"
        r")",
        "",
        group_text,
        flags=re.I,
    )
    results: list[tuple[str, int, bool]] = []
    pos = 0
    in_plural = False
    while pos < len(clean):
        m_sep = re.match(r"^[\s,]*(?:(?:og|eller|samt|henholdsvis|jfr?\.(?:\s+dog)?)\s+)?", clean[pos:], re.I)
        if m_sep:
            pos += m_sep.end()
        if pos >= len(clean):
            break
        sub = clean[pos:]
        m_sym = re.match(r"^(§§?)\s*", sub)
        if m_sym:
            in_plural = (m_sym.group(1) == "§§")
            pos += m_sym.end()
            sub = clean[pos:]
        elif not in_plural:
            break
        m_p = re.match(
            rf"^(\d+)(?:({PARA_LETTER}))?(?:\s*([-–—])\s*(?:§\s*)?(\d+)(?:({PARA_LETTER}))?)?",
            sub,
        )
        if not m_p:
            break
        pos += m_p.end()
        p1 = norm_para_key(m_p.group(1), m_p.group(2).strip() if m_p.group(2) else None)
        is_range = bool(m_p.group(3) and m_p.group(4))
        p2 = norm_para_key(m_p.group(4), m_p.group(5).strip() if m_p.group(5) else None) if is_range else None
        m_stk = re.match(
            rf"^((?:,\s*stk\.\s*{STK_ITEM}(?:(?:\s*,\s*(?:stk\.\s*)?|\s+(?:og|eller)\s+(?:stk\.\s*)?){STK_ITEM})*)+)",
            clean[pos:],
            re.I,
        )
        stks = [0]
        if m_stk:
            stk_raw = m_stk.group(1)
            if in_plural:
                p1_int = int(m_p.group(1))
                m_cut = re.search(r"((?:og|eller)\s+(?:stk\.\s*)?\d+(?:\s*[-–—]\s*\d+)?)\s*,\s*\d+", stk_raw, re.I)
                if m_cut:
                    stk_raw = stk_raw[: m_cut.end(1)]
                m_first = re.match(r"^,\s*stk\.\s*(\d+)(?:\s*[-–—]\s*(\d+))?", stk_raw, re.I)
                if m_first:
                    prev_s = int(m_first.group(2) or m_first.group(1))
                    scan_pos = m_first.end()
                    while scan_pos < len(stk_raw):
                        m_nx = re.match(
                            r"^(\s*,\s*(?:stk\.\s*)?|\s+(?:og|eller)\s+(?:stk\.\s*)?)(\d+)(?:\s*[-–—]\s*(\d+))?",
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
            results.append((p1, 0, True))
            results.append((p2, 0, True))
        else:
            for s in stks:
                results.append((p1, s, False))
    return results


# ---------------------------------------------------------------------------
# Corpus Index (10,142 in-force instruments from data/parsed_tier2.json)
# ---------------------------------------------------------------------------

class CorpusIndex:
    def __init__(self, corpus_path: Path = DEFAULT_CORPUS):
        data = json.loads(corpus_path.read_text(encoding="utf-8"))
        self.summary = data.get("summary", {})
        self.docs: list[dict] = data["documents"]
        self.docs_by_accn: dict[str, dict] = {d["accn"]: d for d in self.docs}
        self.registry = self._build_law_registry()
        self.rev_ext_by_para: dict[tuple[str, str], list[dict]] = defaultdict(list)
        self.rev_ext_by_doc: dict[str, list[dict]] = defaultdict(list)
        self.rev_meta_by_doc: dict[str, list[dict]] = defaultdict(list)
        self._build_reverse_indices()

    def _build_law_registry(self) -> dict[str, Any]:
        candidates: dict[str, list[dict]] = defaultdict(list)

        def add_key(key: str, doc: dict) -> None:
            k = norm_title(key)
            if len(k) < 4:
                return
            candidates[k].append(doc)

        for doc in self.docs:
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
                    # Also strip trailing parenthetical only if present in raw title
                    for suf in (" m.v", " m.m", " m.v.", " m.m."):
                        if base.endswith(suf):
                            add_key(base[: -len(suf)].strip(), doc)
                    break
            else:
                if t_norm.startswith(("lov om ", "danmarks riges grundlov", "bekendtgørelse om ", "militær ")):
                    add_key(t_norm, doc)
                    for suf in (" m.v", " m.m", " m.v.", " m.m."):
                        if t_norm.endswith(suf):
                            add_key(t_norm[: -len(suf)].strip(), doc)
            # Also add exact title with parenthetical stripped differently (for titles like
            # "Bekendtgørelse af lov om international fuldbyrdelse ... (internationale børnebortførelser)")
            raw_lower = norm_ws(title).lower()
            for prefix in ("bekendtgørelse af ", "lovbekendtgørelse af "):
                if raw_lower.startswith(prefix):
                    base_full = re.sub(r"[.,;:]+$", "", raw_lower[len(prefix):]).strip()
                    if base_full and base_full != t_norm:
                        candidates[base_full].append(doc)
                    break

        resolved: dict[str, str | None] = {}
        for k, doc_list in candidates.items():
            uniq = {d["accn"]: d for d in doc_list}
            if len(uniq) == 1:
                resolved[k] = next(iter(uniq.keys()))
                continue
            if "grønland" not in k and "færø" not in k:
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
            # Prefer statutes (LBKH/LOVH/DSKH) over BEKH
            statutes = [d for d in uniq.values() if d["docType"] in ("LBKH", "LOVH", "DSKH")]
            if len(statutes) == 1:
                resolved[k] = statutes[0]["accn"]
                continue
            consolidated = [d for d in statutes if d["docType"] in ("LBKH", "DSKH")]
            if len(consolidated) == 1:
                resolved[k] = consolidated[0]["accn"]
                continue
            resolved[k] = None

        by_num_year: dict[tuple[str, int, int], str | None] = {}
        num_year_cands: dict[tuple[str, int, int], list[str]] = defaultdict(list)
        for doc in self.docs:
            sn = doc.get("shortName", "")
            m = re.match(r"^(LOV|LBK|BEK)\s+nr\s+(\d+)\s+af\s+\d+/\d+/(\d{4})", sn, re.I)
            if m:
                key = (m.group(1).upper(), int(m.group(2)), int(m.group(3)))
                num_year_cands[key].append(doc["accn"])
        for key, accns in num_year_cands.items():
            u = set(accns)
            by_num_year[key] = next(iter(u)) if len(u) == 1 else None

        # Precompute statute names (LBKH/LOVH) and official title words for fuzzy typo detection
        statute_names: dict[str, str] = {}
        title_words: set[str] = set()
        for k, accn in resolved.items():
            if accn and self.docs_by_accn[accn]["docType"] in ("LBKH", "LOVH", "DSKH"):
                statute_names[k] = accn
                for w in re.findall(r"[a-zæøå]{5,}", k):
                    title_words.add(w)
        for doc in self.docs:
            if doc["docType"] in ("LBKH", "LOVH", "DSKH"):
                for w in re.findall(r"[a-zæøå]{5,}", norm_title(doc.get("title", ""))):
                    title_words.add(w)

        return {
            "by_name": resolved,
            "by_num_year": by_num_year,
            "statute_names": statute_names,
            "title_words": title_words,
        }

    def resolve_law(self, phrase: str, lbk_hint: tuple[str, int, int] | None = None) -> tuple[str | None, dict]:
        """
        Resolve a Danish law phrase + optional (LBK/LOV, num, year) hint to a corpus accn.
        Returns (accn, diagnostic_info).
        """
        info: dict[str, Any] = {"matched_via": None, "possible_title_typo": None}
        by_name = self.registry["by_name"]
        by_ny = self.registry["by_num_year"]

        # 1. Exact LBK/LOV number+year match first (highest precision when present in corpus)
        if lbk_hint and by_ny.get(lbk_hint):
            accn = by_ny[lbk_hint]
            info["matched_via"] = "exact_num_year"
            # Still check if the name phrase has a spelling error against the official title!
            self._check_title_spelling(phrase, accn, info)
            return accn, info

        # 2. Normalized name lookup
        p = norm_title(phrase)
        for suffix in ("lovens", "lovs", "bekendtgørelsens"):
            if p.endswith(suffix):
                p = p[:-1]
                break
        if p.startswith("bekendtgørelsen om "):
            p = "bekendtgørelse om " + p[len("bekendtgørelsen om "):]

        candidates_to_try = [p]
        for suf in (" m.v", " m.m", " m.v.", " m.m.", " m.fl", " m.fl."):
            if p.endswith(suf):
                candidates_to_try.append(p[: -len(suf)].strip())
            else:
                candidates_to_try.append(p + suf)

        aliases = {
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
            "spiritusafgiftsloven": "lov om afgift af spiritus m.m",
            "lov om haagerbørnebeskyttelseskonventionen": "lov om haagerbørnebeskyttelseskonventionen",
        }
        if p in aliases:
            candidates_to_try.append(aliases[p])

        for cand in candidates_to_try:
            if cand in by_name and by_name[cand]:
                info["matched_via"] = "exact_name"
                return by_name[cand], info

        # 3. Direct num+year embedded in phrase ("lov nr. 774 af 20. juni 2025 om ...")
        m_ny = re.match(
            r"^(lovbekendtgørelse|lov|bekendtgørelse)\s+nr\.\s*(\d+)\s+af\s+\d+\.\s*[a-zæøå]+\s+(\d{4})(?:\s+(om\s+.+))?",
            p,
        )
        if m_ny:
            kind_map = {"lov": "LOV", "lovbekendtgørelse": "LBK", "bekendtgørelse": "BEK"}
            key = (kind_map[m_ny.group(1)], int(m_ny.group(2)), int(m_ny.group(3)))
            if by_ny.get(key):
                info["matched_via"] = "phrase_num_year"
                return by_ny[key], info
            if m_ny.group(4):
                sub_cand = "lov " + m_ny.group(4).strip()
                if sub_cand in by_name and by_name[sub_cand]:
                    info["matched_via"] = "phrase_om_name"
                    return by_name[sub_cand], info

        # 4. High-threshold fuzzy match ONLY for statute names (catches drafting typos like
        # "lov om forbrugslånsvirksomeder" -> "lov om forbrugslånsvirksomheder")
        statute_names = self.registry["statute_names"]
        if len(p) >= 12:
            matches = difflib.get_close_matches(p, statute_names.keys(), n=1, cutoff=0.92)
            if matches:
                best = matches[0]
                ratio = difflib.SequenceMatcher(None, p, best).ratio()
                if ratio >= 0.92 and p != best:
                    accn = statute_names[best]
                    info["matched_via"] = "fuzzy_title"
                    info["possible_title_typo"] = {
                        "bill_phrase": phrase,
                        "normalized_bill_phrase": p,
                        "official_corpus_title": best,
                        "similarity": round(ratio, 4),
                        "target_accn": accn,
                    }
                    return accn, info

        return None, info

    def _check_title_spelling(self, phrase: str, accn: str, info: dict) -> None:
        """Check if a bill's law-name phrase has a small spelling error vs the matched doc's official title."""
        p = norm_title(phrase)
        if not p or len(p) < 12 or p.startswith(("lov nr.", "lovbekendtgørelse nr.")):
            return
        doc = self.docs_by_accn[accn]
        official_candidates = []
        t = norm_title(doc.get("title", ""))
        for pref in ("bekendtgørelse af ", "lovbekendtgørelse af "):
            if t.startswith(pref):
                official_candidates.append(t[len(pref):].strip())
                break
        else:
            official_candidates.append(t)
        pop = norm_title(doc.get("popularTitle", ""))
        if pop:
            official_candidates.append(pop)
            for part in re.split(r"[;/]", pop):
                if len(part.strip()) >= 5:
                    official_candidates.append(part.strip())

        # Exact match (modulo m.v.) -> no typo
        for oc in official_candidates:
            if p == oc or p == oc.removesuffix(" m.v") or (p + " m.v") == oc:
                return
        # Check if very close (0.92 <= ratio < 1.0) to official title -> genuine typo!
        for oc in official_candidates:
            if abs(len(p) - len(oc)) <= 4 and len(oc) >= 12:
                ratio = difflib.SequenceMatcher(None, p, oc).ratio()
                if 0.92 <= ratio < 1.0:
                    if p.removesuffix(" m.v") != oc.removesuffix(" m.v"):
                        info["possible_title_typo"] = {
                            "bill_phrase": phrase,
                            "normalized_bill_phrase": p,
                            "official_corpus_title": oc,
                            "similarity": round(ratio, 4),
                            "target_accn": accn,
                        }
                        return
        # Word-level check against matched act's title words (catches typos even when the act was
        # later renamed by an amending act, e.g. "forbrugslånsvirksomeder" vs "forbrugslånsvirksomheder")
        target_words = set(re.findall(r"[a-zæøå]{8,}", " ".join(official_candidates)))
        all_title_words = self.registry["title_words"]
        for w in re.findall(r"[a-zæøå]{8,}", p):
            if w in all_title_words:
                continue
            close = difflib.get_close_matches(w, target_words, n=1, cutoff=0.92)
            if close and close[0] != w:
                ratio = difflib.SequenceMatcher(None, w, close[0]).ratio()
                info["possible_title_typo"] = {
                    "bill_phrase": phrase,
                    "normalized_bill_phrase": p,
                    "misspelled_word": w,
                    "expected_word": close[0],
                    "official_corpus_title": official_candidates[0],
                    "similarity": round(ratio, 4),
                    "target_accn": accn,
                }
                return

    def _build_reverse_indices(self) -> None:
        for doc in self.docs:
            src_info = {
                "accn": doc["accn"],
                "docType": doc["docType"],
                "shortName": doc["shortName"],
                "title": doc["title"],
                "popularTitle": doc["popularTitle"],
                "ressort": doc["ressort"],
                "eli": doc["eli"],
            }
            for ref in doc.get("extRefs", []):
                t_accn = ref["targetAccn"]
                t_para = ref["targetPara"]
                rec = {
                    **src_info,
                    "site": ref["site"],
                    "targetPara": t_para,
                    "targetStk": ref.get("targetStk", 0),
                    "isRange": ref.get("isRange", False),
                    "phrase": ref.get("phrase", ""),
                    "snippet": ref.get("snippet", ""),
                }
                self.rev_ext_by_para[(t_accn, t_para)].append(rec)
                self.rev_ext_by_doc[t_accn].append(rec)
            for mref in doc.get("metaRefs", []):
                t_accn = mref["targetAccn"]
                self.rev_meta_by_doc[t_accn].append({
                    **src_info,
                    "refId": mref.get("refId", ""),
                    "refText": mref.get("refText", ""),
                })


# ---------------------------------------------------------------------------
# LSF Bill Parser
# ---------------------------------------------------------------------------

RE_EXITUS_TARGET = re.compile(
    r"^\s*I\s+(.+?)(?:,\s*jf\.\s*(lovbekendtgørelse|lov)\s+nr\.\s*(\d+)\s+af\s+\d+\.\s*[a-zæøå]+\s+(\d{4}))?"
    r"(?:,\s*som\s+(?:senest\s+|bl\.a\.\s+)?ændret\b.*)?,?\s*foretages\s+følgende\s+ændring(?:er)?\s*:",
    re.I,
)
RE_EXITUS_REPEAL = re.compile(
    r"^\s*(.+?)(?:,\s*jf\.\s*(lovbekendtgørelse|lov)\s+nr\.\s*(\d+)\s+af\s+\d+\.\s*[a-zæøå]+\s+(\d{4}))?"
    r"(?:,?\s*som\s+(?:senest\s+|bl\.a\.\s+)?ændret\b.*)?,?\s*ophæves\b",
    re.I,
)
RE_LOV_NR_IN_PHRASE = re.compile(
    r"^(lov)\s+nr\.\s*(\d+)\s+af\s+\d+\.\s*[a-zæøå]+\s+(\d{4})\s+(om\s+.+)$",
    re.I,
)

# Guarded paragraph & stk patterns for amendment definitions (never grab "u" of "udgår" or "3. pkt."!)
DEF_PARA_PAT = rf"\d+(?:{PARA_LETTER})?"
DEF_STK_LIST_PAT = rf"{STK_ITEM}(?:\s*(?:,|og|eller)\s*(?:stk\.\s*)?{STK_ITEM})*"

# Amendment Definition Operation Classifiers
RE_DEF_INSERT_AFTER_PARA = re.compile(
    rf"^(?:Efter|Før)\s+§\s*({DEF_PARA_PAT})\s+indsættes\b", re.I
)
RE_DEF_REPEAL_PARAS = re.compile(
    rf"^(§§?\s*{DEF_PARA_PAT}(?:\s*(?:[-–—]|og|,)\s*(?:§\s*)?{DEF_PARA_PAT})*)\s+ophæves\b",
    re.I,
)
RE_DEF_REPEAL_STK = re.compile(
    rf"^§\s*({DEF_PARA_PAT}),\s*stk\.\s*({DEF_STK_LIST_PAT}),\s*(?:der\s+bliver\s+stk\.\s*\d+,\s*)?ophæves\b",
    re.I,
)
RE_DEF_REPLACE_PARA = re.compile(
    rf"^§\s*({DEF_PARA_PAT})\s+affattes\s+således\s*:", re.I
)
RE_DEF_REPLACE_STK = re.compile(
    rf"^§\s*({DEF_PARA_PAT}),\s*stk\.\s*({DEF_STK_LIST_PAT}),\s*(?:der\s+bliver\s+stk\.\s*\d+(?:\s*(?:[-–—]|og)\s*\d+)?,\s*)?affattes\s+således\s*:",
    re.I,
)
RE_DEF_INSERT_STK = re.compile(
    rf"^I\s+§\s*({DEF_PARA_PAT})\s+indsættes\s+(?:efter\s+stk\.\s*(\d+)\s+)?som\s+(?:nyt\s+stykke|nye\s+stykker|stk\.\s*(\d+)(?:\s*(?:og|[-–—])\s*(\d+))?)\s*:",
    re.I,
)
RE_DEF_INSERT_STK_AFTER = re.compile(
    rf"^(?:Efter|Før)\s+§\s*({DEF_PARA_PAT}),\s*stk\.\s*(\d+)(?:,\s*der\s+bliver\s+(?:til\s+)?stk\.\s*(\d+))?,\s*indsættes\s+som\s+(?:nyt\s+stykke|nye\s+stykker|stk\.\s*(\d+)(?:\s*(?:og|[-–—])\s*(\d+))?)\s*:",
    re.I,
)
RE_DEF_AMEND_IN_PLACE = re.compile(
    rf"^I\s+({ONE_ENTRY}(?:(?:\s*,\s*(?:(?:og|eller)\s+)?|\s+(?:og|eller)\s+){ONE_ENTRY})*)"
    rf"(?:,\s*der\s+bliver\s+(?:til\s+)?stk\.\s*(\d+))?",
    re.I,
)
RE_DEF_REPEAL_KAP = re.compile(r"^Kapitel\s+(\d+[a-z]?)\s+ophæves\b", re.I)
RE_DEF_STK_BECOMES = re.compile(
    r"Stk\.\s*(\d+)(?:(?:\s*[-–—]\s*|\s+(?:til|og)\s+)(\d+))?\s+bliver\s+herefter\s+stk\.\s*(\d+)(?:(?:\s*[-–—]\s*|\s+(?:til|og)\s+)(\d+))?",
    re.I,
)
RE_DEF_META_NON_PARA = re.compile(
    r"^(?:Lovens\s+titel|Titlen|Fodnoten|Overskriften|I\s+overskriften|Efter\s+overskriften|"
    r"Før\s+overskriften|Overalt\s+i\s+loven|I\s+fodnoten|Som\s+fodnote|Bilag\s+\d+|I\s+bilag\s+\d+|"
    r"Som\s+bilag|I\s+indledningen|Indledningen|Efter\s+kapitel\s+\d+|Kapitel\s+\d+\s+affattes)",
    re.I,
)

# Bill-internal reference "§ X, nr. Y" (used in Ikraft & transitional clauses)
RE_BILL_NR_REF = re.compile(
    r"§\s*(\d+),\s*nr\.\s*(\d+(?:\s*(?:[-–—]|og|,)\s*\d+)*)",
    re.I,
)

# Penal provision detector
RE_PENAL_TEXT = re.compile(
    r"\b(?:straffes\s+med\s+(?:bøde|fængsel)|med\s+bøde(?:\s+eller\s+fængsel)?\s+straffes|"
    r"bødeforelæg|strafansvar|straf\s+for\s+overtrædelse|pålægges\s+strafansvar|"
    r"kan\s+der\s+fastsættes\s+straf\s+af\s+bøde|overtrædelse\s+af\b.{0,120}\bstraffes|"
    r"tilsidesættelse\s+af\b.{0,120}\bstraffes|undladelse\s+af\b.{0,120}\bstraffes)\b",
    re.I,
)

# Missing-§ typo detector (high-precision syntactic contexts!)
RE_MISSING_PARA_SIGN = re.compile(
    r"\b(efter|jf\.|jfr\.|overtrædelse\s+af|medfør\s+af|henhold\s+til|omfattet\s+af|nævnt\s+i|angivet\s+i|omhandlet\s+i|fastsat\s+i)\s+"
    r"(\d+(?:\s*[a-hj-z])?),\s*(stk\.\s*\d+|nr\.\s*\d+|litra\s+[a-z])\b",
    re.I,
)
# Catch "I 12, stk. 1," / "Efter 12, stk. 1," at start of AendringDefinition or sentence (T1d)
RE_MISSING_PARA_DEF_START = re.compile(
    r"(?:^|(?<=\.\s))(I|Efter|Før)\s+(\d+(?:\s*[a-hj-z])?),\s*(stk\.\s*\d+|nr\.\s*\d+|litra\s+[a-z])\b"
)
# Catch "efter 14 a" / "jf. 14 a" (number + section letter without §, T1e)
RE_MISSING_PARA_NUM_LETTER = re.compile(
    r"\b(efter|jf\.|jfr\.|overtrædelse\s+af|medfør\s+af|henhold\s+til|omfattet\s+af|nævnt\s+i|angivet\s+i|omhandlet\s+i|fastsat\s+i)\s+"
    r"(\d+\s+[a-hj-z])\b(?!\s*(?:kr\.?|pct\.?|%|år\b|dage\b|måneder\b|timer\b|km\b|kg\b|ton\b|ha\b|kWh\b|MWh\b|GWh\b|mio\.?|mia\.?|pkt\.|punktum|led))",
    re.I,
)
# Catch missing § after stk. disjunction/conjunction: "§ 17, stk. 3 eller 20" / "§ 17, stk. 3, eller 20, stk. 1" (T1a-c)
RE_MISSING_PARA_AFTER_STK = re.compile(
    r"§\s*(\d+(?:\s*[a-z])?),\s*stk\.\s*(\d+(?:\s*[-–—]\s*\d+)?)"
    r"(?:(?:\s*,\s*(?:stk\.\s*)?|\s+(?:og|eller)\s+(?:stk\.\s*)?)\d+(?:\s*[-–—]\s*\d+)?)*?"
    r"(?:,\s*(?:eller|og)\s+|\s+(?:eller|og)\s+)(?!stk\.)(\d+(?:\s+[a-hj-z])?)(\s*,\s*stk\.\s*\d+)?\b",
    re.I,
)
# Missing § after possessive law name: "straffelovens 119, stk. 1" / "lovens 14 a" (tightened against prose FPs T1g-j)
RE_MISSING_PARA_POSSESSIVE = re.compile(
    r"\b([a-zæøå][a-zæøå\-]{2,40}lov(?:en)?s|denne\s+lovs|lovens)\s+(\d+(?:\s+[a-hj-z]\b)?)"
    r"(?:"
    r"\s*,\s*(?:stk\.\s*\d+|nr\.\s*\d+|litra\s+[a-z])\b"
    r"|(?<=[a-hj-z])\b"
    r"|(?=(?:[,;:]|\.\s+[A-ZÆØÅ]|\.$|\s+(?:og|eller|samt|jf\.|jfr\.|finder|gælder|omfatter|straffes|kan|skal|må|træder|ophæves)\b|$))"
    r")",
    re.I,
)
# Drafting syntax typos
RE_DOUBLE_LOV_PARA = re.compile(r"\bved\s+lov\s+§\s*\d+\s+i\s+lov\s+nr\.", re.I)
RE_DOUBLE_PARA_SIGN_SPACE = re.compile(r"§\s+§\s*\d+")
RE_DOUBLE_STK = re.compile(r"\bstk\.\s+stk\.\s*\d+", re.I)
RE_STRAY_COLON_AENDRES = re.compile(r"«\s*:\s*ændres\s+til\s*:", re.I)
RE_LEADING_SPACE_REPLACE = re.compile(r"ændres\s+»([^«]+)«\s+til\s*:\s*»(\s+[^«]+)«", re.I)
RE_LEADING_SPACE_INSERT = re.compile(
    r"(?:til|indsættes(?:\s+(?:efter|før)\s+»[^«]*«)?)\s*:\s*»(\s+[a-zæøåA-ZÆØÅ§][^«]*)«",
    re.I,
)
RE_ACT_DATE_MENTION = re.compile(
    r"\b(lovbekendtgørelse|lov)\s+nr\.\s*(\d+)\s+af\s+(\d{1,2}\.\s*(?:januar|februar|marts|april|maj|juni|juli|august|september|oktober|november|december)\s+(\d{4}))\b",
    re.I,
)


def expand_int_list(spec: str) -> list[int]:
    out: list[int] = []
    for part in re.split(r"\s*(?:,|og|eller)\s*", spec.strip()):
        part = part.strip()
        if not part:
            continue
        m = re.match(r"^(\d+)\s*[-–—]\s*(\d+)$", part)
        if m:
            a, b = int(m.group(1)), int(m.group(2))
            if a <= b <= a + 60:
                out.extend(range(a, b + 1))
            else:
                out.extend([a, b])
        elif part.isdigit():
            out.append(int(part))
    return out


def parse_new_text_structure(anyt: ET.Element | None) -> dict[str, Any]:
    """Extract newly inserted <Paragraf> and <Stk> structure from <AendringNyTekst> (including mixed <Exitus> + <Stk> blocks)."""
    if anyt is None:
        return {"text": "", "inserted_paras": {}, "inserted_stks": [], "stk_entries": []}
    full_text = norm_ws(text_without_nota(anyt))
    inserted_paras: dict[str, dict] = {}
    inserted_stks: list[int] = []
    stk_entries: list[dict] = []

    paras_els = anyt.findall(".//Paragraf")
    if paras_els:
        for par in paras_els:
            exp = par.find("Explicatus")
            exp_txt = norm_ws("".join(exp.itertext())) if exp is not None else ""
            keys = expand_para_header(exp_txt)
            if not keys:
                continue
            stks = par.findall("Stk")
            if not stks:
                raw_t = norm_ws(text_without_nota(par))
                body_t = raw_t[len(exp_txt):].strip() if raw_t.startswith(exp_txt) else raw_t
                for k in keys:
                    inserted_paras[k] = {"status": "active", "maxStk": 1, "repealedStks": []}
                stk_entries.append({"para": keys[0], "stk": 1, "text": body_t})
            else:
                max_s = 0
                for idx, stk in enumerate(stks):
                    se = stk.find("Explicatus")
                    se_txt = norm_ws("".join(se.itertext())) if se is not None else ""
                    if idx == 0 and not se_txt:
                        sn = 1
                    else:
                        m_s = RE_STK_EXP.match(se_txt)
                        sn = int(m_s.group(1)) if m_s else (max_s + 1)
                    max_s = max(max_s, sn)
                    parts = []
                    for ch in stk:
                        if ch.tag in ("Explicatus", "Nota"):
                            continue
                        parts.append(text_without_nota(ch))
                    if stk.text and stk.text.strip():
                        parts.insert(0, stk.text)
                    st_t = norm_ws(" ".join(parts))
                    stk_entries.append({"para": keys[0], "stk": sn, "text": st_t})
                for k in keys:
                    inserted_paras[k] = {"status": "active", "maxStk": max(max_s, 1), "repealedStks": []}
    else:
        # Walk direct/nested children in document order handling BOTH <Exitus> paragraph headers and <Stk> blocks!
        cur_p: str | None = None
        cur_max_s = 0
        re_ex_para = re.compile(rf"^(§§?\s*{DEF_PARA_PAT}\.)\s*(.*)$")
        re_ex_stk = re.compile(r"^(Stk\.\s*(\d+)\.)\s*(.*)$", re.I)

        def walk_anyt(node: ET.Element) -> None:
            nonlocal cur_p, cur_max_s
            for ch in node:
                if ch.tag == "Nota":
                    continue
                if ch.tag == "Stk":
                    se = ch.find("Explicatus")
                    se_txt = norm_ws("".join(se.itertext())) if se is not None else ""
                    m_s = RE_STK_EXP.match(se_txt)
                    sn = int(m_s.group(1)) if m_s else (cur_max_s + 1 if cur_p else 0)
                    parts = []
                    for sub in ch:
                        if sub.tag in ("Explicatus", "Nota"):
                            continue
                        parts.append(text_without_nota(sub))
                    if ch.text and ch.text.strip():
                        parts.insert(0, ch.text)
                    body = norm_ws(" ".join(parts))
                    if not se_txt:
                        m_p = re_ex_para.match(body)
                        if m_p:
                            keys = expand_para_header(m_p.group(1))
                            if keys:
                                cur_p = keys[0]
                                cur_max_s = 1
                                for k in keys:
                                    inserted_paras[k] = {"status": "active", "maxStk": 1, "repealedStks": []}
                                stk_entries.append({"para": cur_p, "stk": 1, "text": m_p.group(2)})
                                continue
                    if cur_p:
                        cur_max_s = max(cur_max_s, sn)
                        inserted_paras[cur_p]["maxStk"] = cur_max_s
                        stk_entries.append({"para": cur_p, "stk": sn, "text": body})
                    else:
                        if sn > 0:
                            inserted_stks.append(sn)
                        stk_entries.append({"para": None, "stk": sn, "text": body})
                elif ch.tag == "Exitus":
                    t = norm_ws(text_without_nota(ch))
                    if not t:
                        continue
                    m_p = re_ex_para.match(t)
                    if m_p:
                        keys = expand_para_header(m_p.group(1))
                        if keys:
                            cur_p = keys[0]
                            cur_max_s = 1
                            for k in keys:
                                inserted_paras[k] = {"status": "active", "maxStk": 1, "repealedStks": []}
                            stk_entries.append({"para": cur_p, "stk": 1, "text": m_p.group(2)})
                            continue
                    m_s = re_ex_stk.match(t)
                    if m_s:
                        sn = int(m_s.group(2))
                        if cur_p:
                            cur_max_s = max(cur_max_s, sn)
                            inserted_paras[cur_p]["maxStk"] = cur_max_s
                            stk_entries.append({"para": cur_p, "stk": sn, "text": m_s.group(3)})
                        else:
                            inserted_stks.append(sn)
                            stk_entries.append({"para": None, "stk": sn, "text": m_s.group(3)})
                        continue
                    if cur_p:
                        stk_entries.append({"para": cur_p, "stk": cur_max_s, "text": t})
                else:
                    walk_anyt(ch)

        walk_anyt(anyt)

    return {
        "text": full_text,
        "inserted_paras": inserted_paras,
        "inserted_stks": inserted_stks,
        "stk_entries": stk_entries,
    }


def classify_amendment_def(defn: str, anyt_struct: dict, full_an_text: str = "") -> dict[str, Any]:
    """Deterministically parse a Danish <AendringDefinition> into structured target + operation."""
    d = norm_ws(defn)
    # Check both AendringDefinition and trailing text of AendringsNummer for "Stk. X-Y bliver herefter stk. Z-W."
    stk_shift: dict[str, Any] | None = None
    m_sh = RE_DEF_STK_BECOMES.search(d) or (RE_DEF_STK_BECOMES.search(full_an_text) if full_an_text else None)
    if m_sh:
        old_start = int(m_sh.group(1))
        old_end = int(m_sh.group(2)) if m_sh.group(2) else old_start
        new_start = int(m_sh.group(3))
        new_end = int(m_sh.group(4)) if m_sh.group(4) else new_start
        stk_shift = {
            "old_start": old_start,
            "old_end": old_end,
            "new_start": new_start,
            "new_end": new_end,
            "delta": new_start - old_start,
            "raw": m_sh.group(0),
        }

    # 0. Non-paragraph amendments (title, footnote, chapter heading, global replace, bilag, new chapter!)
    if RE_DEF_META_NON_PARA.match(d):
        m_kap_rep = RE_DEF_REPEAL_KAP.match(d)
        if m_kap_rep:
            return {"op": "REPEAL_CHAPTER", "chapter": m_kap_rep.group(1), "targets": [], "inserted_paras": anyt_struct["inserted_paras"], "stk_shift": stk_shift}
        if anyt_struct["inserted_paras"]:
            return {"op": "INSERT_CHAPTER_OR_PARAS", "targets": [], "inserted_paras": anyt_struct["inserted_paras"], "stk_shift": stk_shift}
        return {"op": "META_OR_HEADING", "targets": [], "inserted_paras": {}, "stk_shift": stk_shift}

    # 1. Insert new paragraph(s) after/before existing § X
    m = RE_DEF_INSERT_AFTER_PARA.match(d)
    if m:
        anchor = norm_para_key(*re.match(r"^(\d+)(?:\s*([a-z]))?$", m.group(1), re.I).groups())
        return {
            "op": "INSERT_PARA",
            "targets": [{"para": anchor, "stk": 0, "role": "anchor"}],
            "inserted_paras": anyt_struct["inserted_paras"],
            "stk_shift": stk_shift,
        }

    # 2. Repeal (or replace-instead) paragraph(s): "§ 5 ophæves." / "§§ 15 a og 15 b ophæves og i stedet indsættes:"
    m = RE_DEF_REPEAL_PARAS.match(d)
    if m and "stk." not in d.split("ophæves")[0].lower():
        is_replace_instead = bool(re.search(r"ophæves,?\s+og\s+i\s+stedet\s+indsættes\s*:", d, re.I))
        items = parse_items_in_group(m.group(1))
        targets = []
        raw_g = m.group(1)
        m_rng = re.match(r"^§§?\s*(\d+)\s*([a-z])?\s*[-–—]\s*(?:§\s*)?(\d+)\s*([a-z])?$", raw_g, re.I)
        ins_paras = anyt_struct["inserted_paras"]
        if m_rng:
            for k in expand_para_header(raw_g):
                role = "replace" if (is_replace_instead and k in ins_paras) else "repeal"
                targets.append({"para": k, "stk": 0, "role": role})
        else:
            for p, s, _ in items:
                role = "replace" if (is_replace_instead and p in ins_paras) else "repeal"
                targets.append({"para": p, "stk": s, "role": role})
        if is_replace_instead:
            return {
                "op": "REPLACE_PARAS",
                "targets": targets,
                "inserted_paras": ins_paras,
                "stk_shift": stk_shift,
            }
        return {"op": "REPEAL_PARA", "targets": targets, "stk_shift": stk_shift}

    # 3. Repeal (or replace-instead) stk: "§ 14, stk. 3, ophæves." / "§ 14, stk. 3, ophæves, og i stedet indsættes:"
    m = RE_DEF_REPEAL_STK.match(d)
    if m:
        is_replace_instead = bool(re.search(r"ophæves,?\s+og\s+i\s+stedet\s+indsættes\s*:", d, re.I))
        p = norm_para_key(*re.match(r"^(\d+)(?:\s*([a-z]))?$", m.group(1), re.I).groups())
        stks = expand_int_list(m.group(2))
        if is_replace_instead:
            targets = [{"para": p, "stk": s, "role": "replace_stk"} for s in stks]
            return {
                "op": "REPLACE_STK",
                "targets": targets,
                "new_stks": anyt_struct["inserted_stks"],
                "stk_shift": stk_shift,
            }
        targets = [{"para": p, "stk": s, "role": "repeal_stk"} for s in stks]
        return {"op": "REPEAL_STK", "targets": targets, "stk_shift": stk_shift}

    # 4. Replace entire paragraph: "§ 7 affattes således:"
    m = RE_DEF_REPLACE_PARA.match(d)
    if m:
        p = norm_para_key(*re.match(r"^(\d+)(?:\s*([a-z]))?$", m.group(1), re.I).groups())
        return {
            "op": "REPLACE_PARA",
            "targets": [{"para": p, "stk": 0, "role": "replace"}],
            "inserted_paras": anyt_struct["inserted_paras"],
            "stk_shift": stk_shift,
        }

    # 5. Replace stk: "§ 7, stk. 2, affattes således:"
    m = RE_DEF_REPLACE_STK.match(d)
    if m:
        p = norm_para_key(*re.match(r"^(\d+)(?:\s*([a-z]))?$", m.group(1), re.I).groups())
        stks = expand_int_list(m.group(2))
        targets = [{"para": p, "stk": s, "role": "replace_stk"} for s in stks]
        return {"op": "REPLACE_STK", "targets": targets, "stk_shift": stk_shift}

    # 6. Insert stk: "I § 86 indsættes efter stk. 1 som nyt stykke:" OR "Efter § 93, stk. 2, indsættes som nyt stykke:"
    m = RE_DEF_INSERT_STK.match(d)
    if m:
        p = norm_para_key(*re.match(r"^(\d+)(?:\s*([a-z]))?$", m.group(1), re.I).groups())
        after_stk = int(m.group(2)) if m.group(2) else 0
        append_stk_start = int(m.group(3)) if m.group(3) else 0
        append_stk_end = int(m.group(4)) if m.group(4) else append_stk_start
        new_stks = anyt_struct["inserted_stks"]
        if not new_stks and append_stk_start:
            new_stks = list(range(append_stk_start, append_stk_end + 1))
        elif not new_stks and after_stk:
            new_stks = [after_stk + 1]
        targets = [{"para": p, "stk": after_stk, "role": "insert_stk_anchor"}]
        return {
            "op": "INSERT_STK",
            "targets": targets,
            "after_stk": after_stk,
            "becomes_stk": None,
            "new_stks": new_stks,
            "stk_shift": stk_shift,
        }
    m = RE_DEF_INSERT_STK_AFTER.match(d)
    if m:
        p = norm_para_key(*re.match(r"^(\d+)(?:\s*([a-z]))?$", m.group(1), re.I).groups())
        after_stk = int(m.group(2))
        becomes_stk = int(m.group(3)) if m.group(3) else None
        append_stk_start = int(m.group(4)) if m.group(4) else 0
        append_stk_end = int(m.group(5)) if m.group(5) else append_stk_start
        new_stks = anyt_struct["inserted_stks"]
        if not new_stks and append_stk_start:
            new_stks = list(range(append_stk_start, append_stk_end + 1))
        elif not new_stks:
            new_stks = [(becomes_stk or after_stk) + 1]
        targets = [{"para": p, "stk": after_stk, "role": "insert_stk_anchor"}]
        return {
            "op": "INSERT_STK",
            "targets": targets,
            "after_stk": after_stk,
            "becomes_stk": becomes_stk,
            "new_stks": new_stks,
            "stk_shift": stk_shift,
        }

    # 7. Amend in place: "I § 86, stk. 1, ændres ..." / "I § 193 a, stk. 3, ændres ..., og i stk. 5, 2. pkt., ændres ..."
    m = RE_DEF_AMEND_IN_PLACE.match(d)
    if m:
        para_group = m.group(1)
        becomes_stk = int(m.group(2)) if m.group(2) else None
        items = parse_items_in_group(para_group)
        targets = [
            {"para": p, "stk": s_item, "role": "amend", "becomes_stk": becomes_stk}
            for p, s_item, _ in items
        ]
        # Also capture secondary clauses outside guillemets: ", og i stk. 5, 2. pkt., ændres ..." or ", og i § Y, stk. Z, ..."
        rem_no_q = strip_guillemets(d[m.end():])
        if targets and rem_no_q:
            last_p = targets[-1]["para"]
            seen_t = {(t["para"], t["stk"]) for t in targets}
            for m_sec_stk in re.finditer(rf"(?:,\s*og\s+i|;\s*i)\s+stk\.\s*({DEF_STK_LIST_PAT})\b", rem_no_q, re.I):
                for sn in expand_int_list(m_sec_stk.group(1)):
                    if (last_p, sn) not in seen_t:
                        seen_t.add((last_p, sn))
                        targets.append({"para": last_p, "stk": sn, "role": "amend", "becomes_stk": None})
            for m_sec_p in re.finditer(rf"(?:,\s*og\s+i|;\s*i)\s+({ONE_ENTRY})", rem_no_q, re.I):
                for p2, s2, _ in parse_items_in_group(m_sec_p.group(1)):
                    if (p2, s2) not in seen_t:
                        seen_t.add((p2, s2))
                        targets.append({"para": p2, "stk": s2, "role": "amend", "becomes_stk": None})
        return {"op": "AMEND_IN_PLACE", "targets": targets, "inserted_paras": anyt_struct["inserted_paras"], "stk_shift": stk_shift}

    # 8. Fallback: check if starts with "§ X, nr. Y, ophæves" or "§ X, stk. Y, nr. Z, ..."
    m_fb = re.match(rf"^(?:I\s+)?§\s*({DEF_PARA_PAT})(?:,\s*stk\.\s*(\d+))?", d, re.I)
    if m_fb:
        p = norm_para_key(*re.match(r"^(\d+)(?:\s*([a-z]))?$", m_fb.group(1).strip(), re.I).groups())
        s = int(m_fb.group(2)) if m_fb.group(2) else 0
        op = "REPEAL_SUB" if "ophæves" in d.lower() else "AMEND_IN_PLACE"
        return {"op": op, "targets": [{"para": p, "stk": s, "role": "amend"}], "inserted_paras": anyt_struct["inserted_paras"], "stk_shift": stk_shift}

    return {"op": "INSERT_CHAPTER_OR_PARAS" if anyt_struct["inserted_paras"] else "OTHER", "targets": [], "inserted_paras": anyt_struct["inserted_paras"], "stk_shift": stk_shift}


def parse_exitus_target(exitus: str) -> dict[str, Any]:
    """Parse an <AendringCentreretParagraf><Exitus> header into target law phrase, LBK/LOV hint, and amendment-chain flag."""
    e = norm_ws(exitus)
    has_subsequent = bool(re.search(r"\bsom\s+(?:senest\s+|bl\.a\.\s+)?ændret\b", e, re.I))

    m = RE_EXITUS_TARGET.match(e)
    is_full_repeal = False
    if not m:
        m = RE_EXITUS_REPEAL.match(e)
        is_full_repeal = bool(m)

    if not m:
        return {
            "raw": e,
            "law_phrase": "",
            "lbk_hint": None,
            "has_subsequent_amendments": has_subsequent,
            "is_full_repeal": False,
        }

    law_phrase = norm_ws(m.group(1))
    lbk_hint = None
    if m.group(2) and m.group(3) and m.group(4):
        kind = "LBK" if m.group(2).lower().startswith("lovbekendtgørelse") else "LOV"
        lbk_hint = (kind, int(m.group(3)), int(m.group(4)))
    else:
        # Check if law_phrase itself is "lov nr. 774 af 20. juni 2025 om ..."
        m_ln = RE_LOV_NR_IN_PHRASE.match(law_phrase)
        if m_ln:
            lbk_hint = ("LOV", int(m_ln.group(2)), int(m_ln.group(3)))

    return {
        "raw": e,
        "law_phrase": law_phrase,
        "lbk_hint": lbk_hint,
        "has_subsequent_amendments": has_subsequent,
        "is_full_repeal": is_full_repeal,
    }


def parse_lsf_xml(xml_path: Path, corpus: CorpusIndex) -> dict[str, Any]:
    root = ET.fromstring(xml_path.read_bytes())
    meta_el = root.find("Meta")

    def mtxt(tag: str) -> str:
        if meta_el is None:
            return ""
        el = meta_el.find(tag)
        return norm_ws(el.text or "") if el is not None else ""

    meta = {
        "accn": mtxt("AccessionNumber"),
        "number": mtxt("Number"),
        "bill_nr": f"L {mtxt('Number')}" if mtxt("Number") else xml_path.stem,
        "session": f"{mtxt('Year')}/{mtxt('ParliamentarySession')}",
        "title": mtxt("DocumentTitle"),
        "dateOfIntroduction": mtxt("DateOfIntroduction"),
        "dateOfFirstReading": mtxt("DateOfFirstReading"),
        "introducedBy": mtxt("IntroducedBy"),
        "status": mtxt("Status"),
    }

    di = root.find("DokumentIndhold")
    if di is None:
        raise ValueError(f"No <DokumentIndhold> in {xml_path}")

    parent_map = {c: p for p in di.iter() for c in p}

    def has_ancestor(el: ET.Element, tags: set[str]) -> bool:
        cur = el
        while cur in parent_map:
            cur = parent_map[cur]
            if cur.tag in tags:
                return True
        return False

    # 1. Standalone <Paragraf> sections (excluding AendringNyTekst, Bilag, Bemaerkninger)
    standalone_paras: dict[str, dict] = {}
    standalone_stks: list[dict] = []
    for par in di.findall(".//Paragraf"):
        if has_ancestor(par, {"AendringNyTekst", "Aendring", "Bilag", "Bemaerkninger", "LovforslagetsBemaerkninger"}):
            continue
        exp = par.find("Explicatus")
        exp_txt = norm_ws("".join(exp.itertext())) if exp is not None else ""
        keys = expand_para_header(exp_txt)
        if not keys:
            continue
        stks = par.findall("Stk")
        if not stks:
            raw_t = norm_ws(text_without_nota(par))
            body_t = raw_t[len(exp_txt):].strip() if raw_t.startswith(exp_txt) else raw_t
            for k in keys:
                standalone_paras[k] = {"status": "active", "maxStk": 1, "repealedStks": []}
            standalone_stks.append({"para": keys[0], "stk": 1, "site": f"§ {keys[0]}", "text": body_t})
        else:
            max_s = 0
            for idx, stk in enumerate(stks):
                se = stk.find("Explicatus")
                se_txt = norm_ws("".join(se.itertext())) if se is not None else ""
                if idx == 0 and not se_txt:
                    sn = 1
                else:
                    m_s = RE_STK_EXP.match(se_txt)
                    sn = int(m_s.group(1)) if m_s else (max_s + 1)
                max_s = max(max_s, sn)
                parts = []
                for ch in stk:
                    if ch.tag not in ("Explicatus", "Nota"):
                        parts.append(text_without_nota(ch))
                    if ch.tail and ch.tail.strip():
                        parts.append(ch.tail)
                if stk.text and stk.text.strip():
                    parts.insert(0, stk.text)
                st_t = norm_ws(" ".join(parts))
                site = f"§ {keys[0]}" if len(stks) == 1 else f"§ {keys[0]}, stk. {sn}"
                standalone_stks.append({"para": keys[0], "stk": sn, "site": site, "text": st_t})
            for k in keys:
                standalone_paras[k] = {"status": "active", "maxStk": max(max_s, 1), "repealedStks": []}

    # 2. Amending sections (<AendringCentreretParagraf>)
    amending_sections: list[dict] = []
    bill_section_nrs: dict[str, set[int]] = {}
    for acp in di.findall(".//AendringCentreretParagraf"):
        if has_ancestor(acp, {"Bilag", "Bemaerkninger", "LovforslagetsBemaerkninger"}):
            continue
        exp = acp.find("Explicatus")
        exp_txt = norm_ws("".join(exp.itertext())) if exp is not None else ""
        sec_keys = expand_para_header(exp_txt)
        sec_key = sec_keys[0] if sec_keys else exp_txt
        ex = acp.find("Exitus")
        ex_txt = norm_ws(text_without_nota(ex)) if ex is not None else ""
        parsed_ex = parse_exitus_target(ex_txt)
        target_accn, resolve_info = corpus.resolve_law(parsed_ex["law_phrase"], parsed_ex["lbk_hint"])

        # Check corpus snapshot version alignment
        snapshot_status = "unresolved"
        corpus_short = ""
        corpus_title = ""
        if target_accn:
            cdoc = corpus.docs_by_accn[target_accn]
            corpus_short = cdoc["shortName"]
            corpus_title = cdoc["title"]
            if parsed_ex["lbk_hint"]:
                k_kind, k_num, k_yr = parsed_ex["lbk_hint"]
                m_cs = re.match(r"^(LOV|LBK|BEK)\s+nr\s+(\d+)\s+af\s+\d+/\d+/(\d{4})", corpus_short, re.I)
                if m_cs and (m_cs.group(1).upper(), int(m_cs.group(2)), int(m_cs.group(3))) == (k_kind, k_num, k_yr):
                    snapshot_status = "exact_lbk_with_subsequent_amendments" if parsed_ex["has_subsequent_amendments"] else "exact_lbk_match"
                else:
                    snapshot_status = f"different_lbk_version (bill={k_kind} {k_num}/{k_yr}, corpus={corpus_short})"
            else:
                snapshot_status = "name_match_with_subsequent_amendments" if parsed_ex["has_subsequent_amendments"] else "name_match"

        amendments: list[dict] = []
        nr_set: set[int] = set()
        for an in acp.findall("AendringsNummer"):
            aexp = an.find("Explicatus")
            aexp_txt = norm_ws("".join(aexp.itertext())) if aexp is not None else ""
            m_nr = re.match(r"^(\d+)\.?$", aexp_txt)
            nr_int = int(m_nr.group(1)) if m_nr else (len(amendments) + 1)
            nr_set.add(nr_int)
            adef_el = an.find(".//AendringDefinition")
            adef_txt = norm_ws(text_without_nota(adef_el)) if adef_el is not None else ""
            # Note: an AendringsNummer can have multiple AendringAktion / AendringNyTekst (e.g. L 111)
            anyt_els = an.findall(".//AendringNyTekst")
            if len(anyt_els) == 1:
                anyt_struct = parse_new_text_structure(anyt_els[0])
            elif len(anyt_els) > 1:
                merged_text = " ".join(norm_ws(text_without_nota(e)) for e in anyt_els if norm_ws(text_without_nota(e)))
                merged_paras = {}
                merged_stks = []
                merged_entries = []
                for e in anyt_els:
                    st = parse_new_text_structure(e)
                    merged_paras.update(st["inserted_paras"])
                    merged_stks.extend(st["inserted_stks"])
                    merged_entries.extend(st["stk_entries"])
                anyt_struct = {
                    "text": merged_text,
                    "inserted_paras": merged_paras,
                    "inserted_stks": merged_stks,
                    "stk_entries": merged_entries,
                }
            else:
                anyt_struct = parse_new_text_structure(None)

            full_an_text = norm_ws(text_without_nota(an))
            parsed_op = classify_amendment_def(adef_txt, anyt_struct, full_an_text)
            amendments.append({
                "nr": nr_int,
                "definition": adef_txt,
                "new_text": anyt_struct["text"],
                "new_text_struct": anyt_struct,
                "parsed": parsed_op,
            })

        bill_section_nrs[sec_key] = nr_set
        amending_sections.append({
            "bill_section": sec_key,
            "bill_section_raw": exp_txt,
            "exitus": ex_txt,
            "parsed_exitus": parsed_ex,
            "target_accn": target_accn,
            "target_shortName": corpus_short,
            "target_title": corpus_title,
            "resolve_info": resolve_info,
            "snapshot_status": snapshot_status,
            "amendments": amendments,
        })

    # 3. Entry-into-force & transitional sections (<IkraftCentreretParagraf> + standalone ikraft <Paragraf>)
    ikraft_sections: list[dict] = []
    for ikr in di.findall(".//IkraftCentreretParagraf"):
        if has_ancestor(ikr, {"Bilag", "Bemaerkninger", "LovforslagetsBemaerkninger"}):
            continue
        exp = ikr.find("Explicatus")
        exp_txt = norm_ws("".join(exp.itertext())) if exp is not None else ""
        sec_keys = expand_para_header(exp_txt)
        sec_key = sec_keys[0] if sec_keys else exp_txt
        stks = []
        for idx, stk in enumerate(ikr.findall("Stk")):
            se = stk.find("Explicatus")
            se_txt = norm_ws("".join(se.itertext())) if se is not None else ""
            if idx == 0 and not se_txt:
                sn = 1
            else:
                m_s = RE_STK_EXP.match(se_txt)
                sn = int(m_s.group(1)) if m_s else (idx + 1)
            stks.append({"stk": sn, "site": f"§ {sec_key}, stk. {sn}" if len(ikr.findall("Stk")) > 1 else f"§ {sec_key}", "text": norm_ws(text_without_nota(stk))})
        ikraft_sections.append({"bill_section": sec_key, "kind": "IkraftCentreretParagraf", "stks": stks})

    # Also capture standalone ikraft / transitional <Paragraf> (e.g. L 83 § 33, L 99 § 5, Overgangsbestemmelser)
    for pkey in sorted(standalone_paras.keys(), key=lambda x: (int(x.split()[0]), x)):
        p_stks = [s for s in standalone_stks if s["para"] == pkey]
        joined = " ".join(s["text"] for s in p_stks)
        if re.search(
            r"\b(?:træder\s+(?:dog\s+)?(?:først\s+)?i\s+kraft|fastsætter\s+tidspunktet\s+for\s+(?:lovens\s+)?ikrafttræd|"
            r"forbliver\s+i\s+kraft|finder\s+(?:ikke|fortsat)\s+anvendelse|gælder\s+ikke\s+for\s+færøerne)\b",
            joined,
            re.I,
        ):
            ikraft_sections.append({
                "bill_section": pkey,
                "kind": "StandaloneIkraftParagraf",
                "stks": [{"stk": s["stk"], "site": s["site"], "text": s["text"]} for s in p_stks],
            })

    return {
        "meta": meta,
        "xml_path": str(xml_path),
        "standalone_paras": standalone_paras,
        "standalone_stks": standalone_stks,
        "amending_sections": amending_sections,
        "bill_section_nrs": bill_section_nrs,
        "ikraft_sections": ikraft_sections,
    }


# ---------------------------------------------------------------------------
# Entry-into-Force Timeline Extractor
# ---------------------------------------------------------------------------

RE_TRAEDER_I_KRAFT = re.compile(
    r"\btræder\s+(?:dog\s+)?(?:først\s+|tidligst\s+)?i\s+kraft\b", re.I
)
RE_LOVEN_TRAEDER_I_KRAFT = re.compile(
    r"\bloven\s+træder\s+(?:dog\s+)?(?:først\s+|tidligst\s+)?i\s+kraft\b", re.I
)


def split_da_sentences(text: str) -> list[str]:
    """Split Danish statutory text into sentences without breaking on abbreviations like stk., nr., pkt., jf."""
    parts = re.split(
        r"(?<!\bstk)(?<!\bnr)(?<!\bpkt)(?<!\bjf)(?<!\bjfr)(?<!\bbl\.a)(?<!\bm\.v)(?<!\bm\.m)(?<!\bdvs)(?<!\bkl)\.\s+(?=[A-ZÆØÅ§])",
        text,
    )
    return [norm_ws(p) for p in parts if norm_ws(p)]


def parse_entry_schedule(bill: dict) -> dict[str, Any]:
    """
    Parse default & staged entry-into-force dates across the bill (sentence-by-sentence so
    multi-sentence Ikraft Stk. 1 clauses are never truncated).
    Returns:
      - default_date: ISO date string or "PROMULGATION_PLUS_1" or "MINISTERIAL_ORDER" or "UNKNOWN"
      - overrides: list of {effective_date, site, raw_text, clause_target, bill_nr_refs}
    """
    default_date: str = "UNKNOWN"
    default_site: str = ""
    overrides: list[dict] = []

    for ikr in bill["ikraft_sections"]:
        for s in ikr["stks"]:
            for sent in split_da_sentences(s["text"]):
                sl = sent.lower()

                # Default "Loven træder i kraft ..."
                if RE_LOVEN_TRAEDER_I_KRAFT.search(sl):
                    dt = parse_da_date(sent)
                    if dt:
                        default_date = dt
                        default_site = s["site"]
                    elif "dagen efter bekendtgørelsen i lovtidende" in sl:
                        default_date = "PROMULGATION_PLUS_1"
                        default_site = s["site"]
                    elif "fastsætter tidspunktet" in sl:
                        default_date = "MINISTERIAL_ORDER"
                        default_site = s["site"]
                    continue

                # Staged date: "§ 1, nr. 4, og § 2 træder [dog først] i kraft den 1. juli 2027."
                if RE_TRAEDER_I_KRAFT.search(sent) and not RE_LOVEN_TRAEDER_I_KRAFT.search(sl):
                    dt = parse_da_date(sent)
                    eff = dt or ("PROMULGATION_PLUS_1" if "dagen efter bekendtgørelsen" in sl else "UNKNOWN")
                    if eff != "UNKNOWN":
                        pre = RE_TRAEDER_I_KRAFT.split(sent, maxsplit=1)[0]
                        overrides.append({
                            "effective_date": eff,
                            "site": s["site"],
                            "raw_text": sent,
                            "clause_target": norm_ws(pre),
                            "bill_nr_refs": _extract_bill_scope_refs(pre, bool(bill["amending_sections"])),
                        })
                    continue

                # Ministerial order deferral: "X-ministeren fastsætter tidspunktet for ikrafttrædelsen af ..."
                m_min = re.search(
                    r"fastsætter\s+tidspunktet\s+for\s+(?:lovens\s+)?ikrafttræd(?:else|elsen|en)\s+af\s+(.+?)(?:(?<!stk)(?<!nr)(?<!pkt)(?<!jf)(?<!jfr)(?<!\d)\.(?:\s|$)|$)",
                    sent,
                    re.I,
                )
                if m_min:
                    target_clause = norm_ws(m_min.group(1))
                    overrides.append({
                        "effective_date": "MINISTERIAL_ORDER",
                        "site": s["site"],
                        "raw_text": sent,
                        "clause_target": target_clause,
                        "bill_nr_refs": _extract_bill_scope_refs(target_clause, bool(bill["amending_sections"])),
                    })

    return {
        "default_date": default_date,
        "default_site": default_site,
        "overrides": overrides,
    }


def _extract_bill_scope_refs(clause: str, is_amending_bill: bool) -> list[dict]:
    """Extract references like '§ 1, nr. 4', '§ 2', '§ 9, stk. 2', '§§ 11-16', '§ 30, 1. led' from an ikraft scope clause."""
    refs: list[dict] = []
    # 1. Grab all "§ X, nr. Y..." and blank them out so remaining "og § 2" is still parsed!
    masked = list(clause)
    for m in RE_BILL_NR_REF.finditer(clause):
        sec = str(int(m.group(1)))
        nrs = expand_int_list(m.group(2))
        refs.append({"kind": "bill_section_nrs", "section": sec, "nrs": nrs})
        for idx in range(m.start(), m.end()):
            masked[idx] = " "
    rem_clause = "".join(masked)

    # 2. Extract exact per-item partial-led qualifiers (e.g. "§ 30, 1. led" or "§ 30, stk. 1, 1. og 2. led")
    led_by_item: dict[tuple[str, int], list[int]] = defaultdict(list)
    for lm in re.finditer(
        r"§\s*(\d+(?:\s*[a-z])?)(?:,\s*stk\.\s*(\d+))?,\s*(\d+\.\s*(?:(?:[-–—]|og|eller)\s*\d+\.\s*)*)led\b",
        rem_clause,
        re.I,
    ):
        lp = norm_para_key(*re.match(r"^(\d+)(?:\s*([a-z]))?$", lm.group(1).strip(), re.I).groups())
        ls = int(lm.group(2)) if lm.group(2) else 0
        lnums = [int(x) for x in re.findall(r"\d+", lm.group(3))]
        led_by_item[(lp, ls)].extend(lnums)

    # 3. Remaining § references
    for gm in RE_CIT_GROUP.finditer(rem_clause):
        g_txt = gm.group(1)
        for p, stk, is_rng in parse_items_in_group(g_txt):
            lnums = sorted(set(led_by_item.get((p, stk), [])))
            refs.append({
                "kind": "section_or_para",
                "section": p,
                "stk": stk,
                "partial_led": bool(lnums),
                "led_nums": lnums,
            })
        # Also expand integer ranges like "18-21" inside g_txt so intermediate paragraphs 19, 20 are included!
        for rm in re.finditer(r"\b(\d+)\s*[-–—]\s*(\d+)\b", re.sub(r"stk\.\s*\d+(?:\s*[-–—]\s*\d+)?", "", g_txt, flags=re.I)):
            a, b = int(rm.group(1)), int(rm.group(2))
            if a < b <= a + 60:
                for k in range(a + 1, b):
                    refs.append({"kind": "section_or_para", "section": str(k), "stk": 0, "partial_led": False, "led_nums": []})
    return refs


def effective_date_rank(eff: str) -> tuple[int, str]:
    """
    Order effective dates conservatively:
      - PROMULGATION_PLUS_1 -> (0, "")  (earliest: immediately upon promulgation)
      - concrete ISO date   -> (1, "YYYY-MM-DD")
      - MINISTERIAL_ORDER   -> (2, "9999-99-99") (contingent / unscheduled ministerial order)
      - UNKNOWN             -> (-1, "")
    """
    if eff == "PROMULGATION_PLUS_1":
        return (0, "0000-00-00")
    if re.match(r"^\d{4}-\d{2}-\d{2}$", eff):
        return (1, eff)
    if eff == "MINISTERIAL_ORDER":
        return (2, "9999-99-99")
    return (-1, "")


# ---------------------------------------------------------------------------
# Linter Checks Engine
# ---------------------------------------------------------------------------

def extract_scoped_citations(text: str, cur_para: str | None = None, cur_stk: int = 0) -> list[dict]:
    """Extract § citations and intra-paragraph stk. citations from a text span, classifying internal vs external."""
    clean = RE_INVISIBLE.sub("", text)
    out: list[dict] = []
    cit_spans: list[tuple[int, int]] = []
    last_ext_phrase: str | None = None
    last_ext_end: int = -1

    for gm in RE_CIT_GROUP.finditer(clean) if "§" in clean else ():
        cit_spans.append((gm.start(), gm.end()))
        g_text = gm.group(1)
        pre_start = max(0, gm.start() - 160)
        pre_win = clean[pre_start : gm.start()]
        # Trim pre_win at sentence boundary
        sbs = list(re.finditer(r"(?<!jf)(?<!jfr)(?<!nr)(?<!stk)(?<!pkt)(?<!litra)\.\s+[A-ZÆØÅ]", pre_win))
        if sbs:
            pre_win = pre_win[sbs[-1].end() - 1 :]
            if last_ext_end < pre_start + sbs[-1].end():
                last_ext_phrase = None
        post_win = clean[gm.end() : min(len(clean), gm.end() + 260)]

        scope = "internal"
        ext_phrase = ""
        if RE_INTERNAL_PREFIX.search(pre_win) or RE_INTERNAL_POSTFIX.search(post_win):
            scope = "internal"
            last_ext_phrase = None
        else:
            m_pp = RE_PREFIX_POSSESSIVE.search(pre_win)
            if m_pp:
                scope = "external"
                ext_phrase = norm_ws(m_pp.group(1))
            else:
                m_post = RE_POSTFIX_EXT.match(post_win)
                if m_post:
                    cand = norm_ws(m_post.group(1))
                    if cand.lower() not in ("loven", "denne lov", "nærværende lov"):
                        scope = "external"
                        ext_phrase = cand
                else:
                    m_pe = RE_PREFIX_EXT.search(pre_win)
                    if m_pe:
                        cand = norm_ws(m_pe.group(1))
                        if cand.lower() not in ("loven", "denne lov", "nærværende lov"):
                            scope = "external"
                            ext_phrase = cand
                    elif (
                        last_ext_phrase is not None
                        and gm.start() - last_ext_end <= 140
                        and not re.search(r"\b(?:denne\s+lov|loven|jf\.\s+dog|jfr\.\s+dog)\b", clean[last_ext_end : gm.start()], re.I)
                        and re.search(r"(?:,|og|eller|samt|kapitel\s+\d+[a-z]?|kapitel\s+[IVXLCDM]+)\s*,?\s*$", pre_win, re.I)
                    ):
                        scope = "external"
                        ext_phrase = last_ext_phrase

        if scope == "external":
            last_ext_phrase = ext_phrase
            last_ext_end = gm.end()
        elif not re.search(r"(?:,|og|eller|samt)\s*$", pre_win, re.I):
            last_ext_phrase = None

        items = parse_items_in_group(g_text)
        snippet = clean[max(0, gm.start() - 40) : min(len(clean), gm.end() + 50)]
        for p, s, is_rng in items:
            out.append({
                "scope": scope,
                "ext_phrase": ext_phrase,
                "targetPara": p,
                "targetStk": s,
                "isRange": is_rng,
                "raw": g_text,
                "snippet": snippet,
                "span": (gm.start(), gm.end()),
            })

    # Intra-paragraph bare "stk. N"
    if cur_para:
        for sm in RE_INTRA_STK.finditer(clean):
            if any(a <= sm.start() < b for a, b in cit_spans):
                continue
            # Skip if followed by "i lov..." or "i bekendtgørelse..."
            post_s = clean[sm.end() : sm.end() + 60]
            if re.match(r"^\s*,?\s*i\s+(?:lov\s+om|bekendtgørelse|[a-zæøå]+loven)", post_s, re.I):
                continue
            for sn in parse_stk_block(sm.group(1)):
                if sn > 0:
                    out.append({
                        "scope": "intra_stk",
                        "ext_phrase": "",
                        "targetPara": cur_para,
                        "targetStk": sn,
                        "isRange": False,
                        "raw": sm.group(0),
                        "snippet": clean[max(0, sm.start() - 35) : min(len(clean), sm.end() + 45)],
                        "span": (sm.start(), sm.end()),
                    })
    return out


def check_missing_para_and_typos(
    text: str,
    site: str,
    section_label: str,
    para_table: dict[str, dict] | None = None,
) -> list[dict]:
    """Detect missing `§` signs and obvious drafting syntax typos in statutory text."""
    findings: list[dict] = []
    seen_missing_spans: set[tuple[int, int]] = set()

    def add_missing(kind: str, m: re.Match, msg: str) -> None:
        span = (m.start(), m.end())
        if any(not (span[1] <= s0 or span[0] >= s1) for s0, s1 in seen_missing_spans):
            return
        seen_missing_spans.add(span)
        findings.append({
            "kind": kind,
            "severity": "HIGH",
            "site": site,
            "section": section_label,
            "match": m.group(0),
            "snippet": text[max(0, m.start() - 40) : min(len(text), m.end() + 50)],
            "message": msg,
        })

    # 1a. Missing § before "N, stk. M" / "N, nr. M" (e.g. "efter 12, stk. 1" instead of "efter § 12, stk. 1")
    for m in RE_MISSING_PARA_SIGN.finditer(text):
        pre_ctx = text[max(0, m.start() - 35) : m.start()]
        if re.search(r"(?:§§?\s*\d+(?:\s*[a-z])?(?:\s*(?:,|og|eller|[-–—])\s*\d+(?:\s*[a-z])?)*\s*(?:,|og|eller)|artikel|kapitel|bilag|afsnit|punkt|nr\.|lov\s+nr\.|stk\.)\s*$", pre_ctx, re.I):
            continue
        num_part = re.match(r"^(\d+)", m.group(2)).group(1)
        if len(num_part) == 4 and int(num_part) >= 1900:
            continue
        add_missing("MISSING_PARA_SIGN", m, f"Possible missing '§' symbol in '{m.group(0)}'")

    # 1b. Missing § at start of AendringDefinition / sentence: "I 12, stk. 1, ændres ..." (T1d)
    for m in RE_MISSING_PARA_DEF_START.finditer(text):
        num_part = re.match(r"^(\d+)", m.group(2)).group(1)
        if len(num_part) == 4 and int(num_part) >= 1900:
            continue
        add_missing("MISSING_PARA_SIGN", m, f"Possible missing '§' symbol in '{m.group(0)}'")

    # 1c. Missing § before number+section-letter: "efter 14 a" / "jf. 14 a" (T1e)
    for m in RE_MISSING_PARA_NUM_LETTER.finditer(text):
        pre_ctx = text[max(0, m.start() - 35) : m.start()]
        if re.search(r"(?:§§?\s*\d+(?:\s*[a-z])?(?:\s*(?:,|og|eller|[-–—])\s*\d+(?:\s*[a-z])?)*\s*(?:,|og|eller)|artikel|kapitel|bilag|afsnit|punkt|nr\.|lov\s+nr\.|stk\.|litra)\s*$", pre_ctx, re.I):
            continue
        num_part = re.match(r"^(\d+)", m.group(2)).group(1)
        if len(num_part) == 4 and int(num_part) >= 1900:
            continue
        add_missing("MISSING_PARA_SIGN", m, f"Possible missing '§' symbol before section '{m.group(2)}' in '{m.group(0)}'")

    # 1d. Missing § after stk. disjunction/conjunction: "§ 17, stk. 3 eller 20" / "§ 17, stk. 3, eller 20, stk. 1" (T1a-c)
    for m in RE_MISSING_PARA_AFTER_STK.finditer(text):
        post_ctx = text[m.end() : m.end() + 25]
        # Exclude trailing units/ordinals like "§ 17, stk. 3 og 20 pct." / "20. pkt."
        if not m.group(4) and re.match(r"^\s*(?:\.\s*(?:pkt|punktum|led)|kr\.?|pct\.?|%|år\b|dage\b|måneder\b|timer\b|mio\.?|mia\.?)", post_ctx, re.I):
            continue
        # Exclude plural §§ groups ("§§ 17, stk. 3, og 20") where §§ already covers the subsequent bare number!
        if m.start() > 0 and text[m.start() - 1] == "§":
            continue
        x_raw = m.group(1).strip()
        x_key = norm_para_key(*re.match(r"^(\d+)(?:\s*([a-z]))?$", x_raw, re.I).groups())
        x_num = int(re.match(r"^(\d+)", x_raw).group(1))
        y_nums = [int(z) for z in re.findall(r"\d+", m.group(2))]
        y_last = y_nums[-1]
        n_raw = m.group(3).strip()
        n_num = int(re.match(r"^(\d+)", n_raw).group(1))
        has_letter = bool(re.search(r"[a-hj-z]$", n_raw, re.I))
        has_trailing_stk = bool(m.group(4))

        is_missing = False
        if has_trailing_stk or has_letter:
            is_missing = True
        elif n_num > x_num and (n_num - y_last) >= 3:
            if para_table is not None:
                x_info = para_table.get(x_key)
                if x_info and n_num > x_info["maxStk"] and str(n_num) in para_table:
                    is_missing = True
                elif (n_num - y_last) >= 8 and str(n_num) in para_table:
                    is_missing = True
            else:
                if (n_num - y_last) >= 8:
                    is_missing = True

        if is_missing:
            add_missing("MISSING_PARA_SIGN", m, f"Possible missing '§' symbol before '{n_raw}' in '{m.group(0)}'")

    # 2. Missing § after possessive law name: "straffelovens 119, stk. 1" / "lovens 14 a" (tightened against prose FPs T1g-j)
    for m in RE_MISSING_PARA_POSSESSIVE.finditer(text):
        num_part = re.match(r"^(\d+)", m.group(2)).group(1)
        if len(num_part) == 4 and int(num_part) >= 1900:
            continue
        post_ctx = text[m.end() : m.end() + 25]
        # Exclude ordinals ("lovens 1. kapitel", "lovens 1. januar-regulering") when no ", stk." matched
        if "stk." not in m.group(0).lower() and re.match(r"^\s*\.\s*(?:[a-zæøå]|kapitel|afsnit|del|bog|pkt|punktum|led)", post_ctx, re.I):
            continue
        # Exclude prose cardinal lists like "lovens 3 eller 4 hovedprincipper"
        if re.match(r"^\s+(?:og|eller|samt)\s+\d+\s+[a-zæøå]{4,}\b", post_ctx, re.I):
            if not re.match(r"^\s+(?:og|eller|samt)\s+\d+\s*(?:,|stk\.|finder|gælder|omfatter|straffes|kan|skal|må)", post_ctx, re.I):
                continue
        add_missing("MISSING_PARA_SIGN_POSSESSIVE", m, f"Possible missing '§' symbol after law name in '{m.group(0)}'")

    # 3. Duplicate "ved lov § X i lov nr."
    for m in RE_DOUBLE_LOV_PARA.finditer(text):
        findings.append({
            "kind": "DRAFTING_SYNTAX_TYPO",
            "severity": "LOW",
            "site": site,
            "section": section_label,
            "match": m.group(0),
            "snippet": text[max(0, m.start() - 35) : min(len(text), m.end() + 55)],
            "message": f"Redundant word 'lov' before '§' in amending history: '{m.group(0)}'",
        })

    # 4. Broken double § with space "§ § 12", duplicate "stk. stk. 2", or stray colon before "ændres til:"
    for pat, label in [
        (RE_DOUBLE_PARA_SIGN_SPACE, "Spaced double '§ §'"),
        (RE_DOUBLE_STK, "Duplicate 'stk. stk.'"),
        (RE_STRAY_COLON_AENDRES, "Stray colon before 'ændres til:'"),
    ]:
        for m in pat.finditer(text):
            findings.append({
                "kind": "DRAFTING_SYNTAX_TYPO",
                "severity": "MEDIUM",
                "site": site,
                "section": section_label,
                "match": m.group(0),
                "snippet": text[max(0, m.start() - 35) : min(len(text), m.end() + 45)],
                "message": f"{label} in '{m.group(0)}'",
            })

    # 4b. Stray leading space inside replacement guillemets (e.g. L 83 § 34 nr. 4: » stk. 6-8«; T3c: » særtransport«)
    if site.endswith("(def)") or "(def)" in site:
        seen_ls_spans: set[tuple[int, int]] = set()
        for m in RE_LEADING_SPACE_REPLACE.finditer(text):
            old_g, new_g = m.group(1), m.group(2)
            if not old_g.startswith(" ") and not re.match(r"^\s+(?:og|eller|samt)\s+", new_g, re.I):
                seen_ls_spans.add((m.start(), m.end()))
                findings.append({
                    "kind": "DRAFTING_SYNTAX_TYPO",
                    "severity": "LOW",
                    "site": site,
                    "section": section_label,
                    "match": f"»{new_g}«",
                    "snippet": text[max(0, m.start() - 30) : min(len(text), m.end() + 40)],
                    "message": f"Stray leading space inside replacement guillemets '»{new_g}«' (replaced '»{old_g}«' had no leading space).",
                })
        for m in RE_LEADING_SPACE_INSERT.finditer(text):
            if any(a <= m.start() < b for a, b in seen_ls_spans):
                continue
            new_g = m.group(1)
            if not re.match(r"^\s+(?:og|eller|samt|men|som|der|med|for|af|i|til|på|ved|om|fra|efter|jf\.|jfr\.|herunder|samt)\b", new_g, re.I):
                findings.append({
                    "kind": "DRAFTING_SYNTAX_TYPO",
                    "severity": "LOW",
                    "site": site,
                    "section": section_label,
                    "match": f"»{new_g}«",
                    "snippet": text[max(0, m.start() - 30) : min(len(text), m.end() + 40)],
                    "message": f"Stray leading space inside inserted/replacement guillemets '»{new_g}«'.",
                })

    # 5. Unmatched Danish guillemets » / « inside proposed text blocks (e.g. stray trailing «)
    if site.endswith("(new_text)") or section_label == "Standalone Act":
        n_open = text.count("»")
        n_close = text.count("«")
        if n_open != n_close:
            idx = text.rfind("«") if n_close > n_open else text.find("»")
            findings.append({
                "kind": "UNMATCHED_GUILLEMET",
                "severity": "LOW",
                "site": site,
                "section": section_label,
                "match": f"open={n_open}, close={n_close}",
                "snippet": text[max(0, idx - 60) : min(len(text), idx + 30)],
                "message": f"Unmatched Danish guillemet in proposed text (»={n_open}, «={n_close}).",
            })

    return findings


def simulate_post_bill_paras(
    base_paras: dict[str, dict],
    amendments: list[dict],
) -> tuple[dict[str, dict], dict[str, Any]]:
    """
    Deterministically simulate the post-bill paragraph & stk state of an amended statute
    so we can verify:
      - references to sections/stks inserted earlier/later in the SAME bill,
      - target existence before each amendment (tracking sequential order!),
      - which paragraphs/stks are repealed or stk-shifted by the bill.
    Returns (post_paras, change_log).
    """
    sim: dict[str, dict] = {
        k: {
            "status": v["status"],
            "maxStk": v["maxStk"],
            "repealedStks": list(v.get("repealedStks", [])),
        }
        for k, v in base_paras.items()
    }
    change_log: dict[str, Any] = {
        "inserted_paras": set(),
        "repealed_paras": set(),
        "modified_paras": set(),
        "repealed_stks": defaultdict(set),   # para -> set of pre-bill stk numbers repealed
        "stk_shifts": [],                     # list of {para, nr, old_start, old_end, new_start, delta, raw}
        "created_before_nr": {},              # para -> first nr creating it
        "created_stk_before_nr": defaultdict(dict),  # para -> {stk: nr}
    }

    for am in amendments:
        nr = am["nr"]
        parsed = am["parsed"]
        op = parsed["op"]
        targets = parsed.get("targets", [])

        if op in ("INSERT_PARA", "INSERT_CHAPTER_OR_PARAS"):
            for pk, pinfo in parsed.get("inserted_paras", {}).items():
                sim[pk] = {
                    "status": "active",
                    "maxStk": pinfo["maxStk"],
                    "repealedStks": [],
                }
                change_log["inserted_paras"].add(pk)
                change_log["created_before_nr"].setdefault(pk, nr)

        elif op == "REPLACE_PARA":
            for t in targets:
                pk = t["para"]
                change_log["modified_paras"].add(pk)
                if pk in parsed.get("inserted_paras", {}):
                    sim[pk] = {
                        "status": "active",
                        "maxStk": parsed["inserted_paras"][pk]["maxStk"],
                        "repealedStks": [],
                    }
                elif pk not in sim:
                    sim[pk] = {"status": "active", "maxStk": 1, "repealedStks": []}
            # Also add any additional paras inserted alongside
            for pk, pinfo in parsed.get("inserted_paras", {}).items():
                if pk not in sim:
                    sim[pk] = {"status": "active", "maxStk": pinfo["maxStk"], "repealedStks": []}
                    change_log["inserted_paras"].add(pk)

        elif op == "REPLACE_PARAS":
            ins_paras = parsed.get("inserted_paras", {})
            for t in targets:
                pk = t["para"]
                if pk in ins_paras:
                    change_log["modified_paras"].add(pk)
                else:
                    change_log["repealed_paras"].add(pk)
                    sim[pk] = {"status": "repealed", "maxStk": 0, "repealedStks": []}
            for pk, pinfo in ins_paras.items():
                sim[pk] = {
                    "status": "active",
                    "maxStk": pinfo["maxStk"],
                    "repealedStks": [],
                }
                if pk not in base_paras:
                    change_log["inserted_paras"].add(pk)
                    change_log["created_before_nr"].setdefault(pk, nr)

        elif op == "REPEAL_PARA":
            for t in targets:
                pk = t["para"]
                change_log["repealed_paras"].add(pk)
                sim[pk] = {"status": "repealed", "maxStk": 0, "repealedStks": []}

        elif op == "INSERT_STK":
            for t in targets:
                pk = t["para"]
                change_log["modified_paras"].add(pk)
                new_stks = parsed.get("new_stks", [])
                after_stk = parsed.get("after_stk", 0)
                becomes_stk = parsed.get("becomes_stk")
                cur = sim.get(pk)
                if cur:
                    if parsed.get("stk_shift"):
                        sh = parsed["stk_shift"]
                        cur["maxStk"] = max(cur["maxStk"] + sh["delta"], sh["new_end"], max(new_stks, default=0))
                        change_log["stk_shifts"].append({"para": pk, "nr": nr, **sh})
                    elif (
                        not becomes_stk
                        and after_stk > 0
                        and after_stk < cur["maxStk"]
                        and not any(x["para"] == pk and x["delta"] < 0 for x in change_log["stk_shifts"])
                    ):
                        # Implicit middle-of-paragraph stk insertion (e.g. L 19 § 1 nr. 2: "I § 86 indsættes efter stk. 1 som nyt stykke:")!
                        delta = max(len(new_stks), 1)
                        old_lo = after_stk + 1
                        old_hi = cur["maxStk"]
                        sh = {
                            "old_start": old_lo,
                            "old_end": old_hi,
                            "new_start": old_lo + delta,
                            "new_end": old_hi + delta,
                            "delta": delta,
                            "raw": f"Implicit shift: +{delta} stk inserted after stk. {after_stk} (old stk. {old_lo}-{old_hi} -> stk. {old_lo+delta}-{old_hi+delta})",
                        }
                        cur["maxStk"] = cur["maxStk"] + delta
                        change_log["stk_shifts"].append({"para": pk, "nr": nr, **sh})
                    else:
                        cur["maxStk"] = max(cur["maxStk"], max(new_stks, default=0), cur["maxStk"] + len(new_stks))
                    for ns in new_stks:
                        change_log["created_stk_before_nr"][pk].setdefault(ns, nr)

        elif op == "REPEAL_STK":
            for t in targets:
                pk = t["para"]
                s = t["stk"]
                change_log["modified_paras"].add(pk)
                change_log["repealed_stks"][pk].add(s)
                if parsed.get("stk_shift"):
                    sh = parsed["stk_shift"]
                    if not any(x["para"] == pk and x["nr"] == nr for x in change_log["stk_shifts"]):
                        change_log["stk_shifts"].append({"para": pk, "nr": nr, **sh})
                        cur = sim.get(pk)
                        if cur:
                            cur["maxStk"] = max(0, max(cur["maxStk"] + sh["delta"], sh["new_end"]))
                            cur["repealedStks"] = [rs for rs in cur["repealedStks"] if rs < sh["old_start"]]
                else:
                    cur = sim.get(pk)
                    if cur and s not in cur["repealedStks"]:
                        cur["repealedStks"].append(s)

        elif op in ("REPLACE_STK", "AMEND_IN_PLACE", "REPEAL_SUB"):
            for t in targets:
                pk = t["para"]
                change_log["modified_paras"].add(pk)
                if parsed.get("stk_shift"):
                    sh = parsed["stk_shift"]
                    if not any(x["para"] == pk and x["nr"] == nr for x in change_log["stk_shifts"]):
                        change_log["stk_shifts"].append({"para": pk, "nr": nr, **sh})
                        cur = sim.get(pk)
                        if cur and op == "REPLACE_STK":
                            cur["maxStk"] = max(0, max(cur["maxStk"] + sh["delta"], sh["new_end"]))
                elif t.get("becomes_stk") and t["stk"] and t["becomes_stk"] != t["stk"]:
                    # Explicit "I § X, stk. K, der bliver stk. M" shift if not already recorded on this para!
                    if not any(x["para"] == pk for x in change_log["stk_shifts"]):
                        delta = t["becomes_stk"] - t["stk"]
                        cur = sim.get(pk)
                        old_hi = cur["maxStk"] if cur else t["stk"]
                        change_log["stk_shifts"].append({
                            "para": pk,
                            "nr": nr,
                            "old_start": t["stk"],
                            "old_end": max(old_hi, t["stk"]),
                            "new_start": t["becomes_stk"],
                            "new_end": max(old_hi, t["stk"]) + delta,
                            "delta": delta,
                            "raw": f"stk. {t['stk']}, der bliver stk. {t['becomes_stk']}",
                        })

    return sim, change_log


def lint_bill(xml_path: Path, corpus: CorpusIndex) -> dict[str, Any]:
    bill = parse_lsf_xml(xml_path, corpus)
    meta = bill["meta"]

    internal_issues: list[dict] = []
    typo_issues: list[dict] = []
    target_checks: list[dict] = []
    target_issues: list[dict] = []
    blast_radius_entries: list[dict] = []
    intra_statute_shift_alerts: list[dict] = []
    timeline_issues: list[dict] = []

    # ------------------------------------------------------------------
    # CHECK 1A: Bill-internal `§ X, nr. Y` & bill-section refs (Ikraft / Transitional)
    # ------------------------------------------------------------------
    all_bill_sections = set(bill["bill_section_nrs"].keys()) | set(bill["standalone_paras"].keys())
    for ikr in bill["ikraft_sections"]:
        all_bill_sections.add(ikr["bill_section"])

    schedule = parse_entry_schedule(bill)
    default_eff = schedule["default_date"]
    savings_info = parse_savings_and_transitional_clauses(bill, corpus)
    seen_dangling_bill_refs: set[tuple[str, str]] = set()

    def _check_bill_nr_refs_in_text(txt: str, site: str) -> None:
        for m in RE_BILL_NR_REF.finditer(txt):
            sec = str(int(m.group(1)))
            nrs = expand_int_list(m.group(2))
            pre = txt[max(0, m.start() - 60) : m.start()]
            post = txt[m.end() : min(len(txt), m.end() + 60)]
            if re.match(r"^\s*,?\s*i\s+(?:lov\s+om|[a-zæøå]+loven|lov\s+nr\.)", post, re.I):
                continue
            if re.search(r"(?:[a-zæøå]+lovens|lov\s+om\s+[^.,;]+)\s*$", pre, re.I):
                continue
            if sec in bill["bill_section_nrs"]:
                valid_nrs = bill["bill_section_nrs"][sec]
                for nr_val in nrs:
                    if nr_val not in valid_nrs:
                        ref_str = f"§ {sec}, nr. {nr_val}"
                        if (site, ref_str) in seen_dangling_bill_refs:
                            continue
                        seen_dangling_bill_refs.add((site, ref_str))
                        max_nr = max(valid_nrs) if valid_nrs else 0
                        internal_issues.append({
                            "kind": "DANGLING_BILL_NR_REF",
                            "severity": "CRITICAL",
                            "site": site,
                            "ref": ref_str,
                            "max_existing_nr": max_nr,
                            "snippet": txt[max(0, m.start() - 40) : min(len(txt), m.end() + 80)],
                            "message": f"Bill clause {site} cites '{ref_str}', but § {sec} only contains nr. 1–{max_nr}!",
                        })
            elif sec not in all_bill_sections:
                for nr_val in nrs:
                    ref_str = f"§ {sec}, nr. {nr_val}"
                    if (site, ref_str) in seen_dangling_bill_refs:
                        continue
                    seen_dangling_bill_refs.add((site, ref_str))
                    internal_issues.append({
                        "kind": "DANGLING_BILL_SECTION_REF",
                        "severity": "CRITICAL",
                        "site": site,
                        "ref": ref_str,
                        "snippet": txt[max(0, m.start() - 40) : min(len(txt), m.end() + 80)],
                        "message": f"Bill clause {site} cites '{ref_str}', but bill section § {sec} does not exist!",
                    })

    # Validate bare bill-section references inside entry-into-force overrides (catches T3a-sec e.g. § 88)
    for ov in schedule["overrides"]:
        site = ov["site"]
        for r in ov["bill_nr_refs"]:
            sec = r["section"]
            if r["kind"] == "section_or_para" and sec not in all_bill_sections:
                ref_str = f"§ {sec}"
                if (site, ref_str) not in seen_dangling_bill_refs:
                    seen_dangling_bill_refs.add((site, ref_str))
                    internal_issues.append({
                        "kind": "DANGLING_BILL_SECTION_REF",
                        "severity": "CRITICAL",
                        "site": site,
                        "ref": ref_str,
                        "snippet": ov["raw_text"][:160],
                        "message": f"Entry-into-force clause {site} cites non-existent bill section '{ref_str}'!",
                    })

    # Scan Ikraft/Transitional sections for `§ X, nr. Y`, territorial/denne-lovs bill sections, typos & near-duplicates
    for ikr in bill["ikraft_sections"]:
        seen_stk_signatures: list[tuple[int, str, str]] = []
        for s in ikr["stks"]:
            txt = s["text"]
            site = s["site"]
            # Avoid duplicate typo scanning for StandaloneIkraftParagraf (already scanned in Check 1B)
            if ikr["kind"] != "StandaloneIkraftParagraf":
                typo_issues.extend(check_missing_para_and_typos(txt, site, f"Ikraft § {ikr['bill_section']}"))

            _check_bill_nr_refs_in_text(txt, site)

            # Also check bare bill-section references in explicit bill-scope clauses (territorial, denne lovs, subject of finder ikke anvendelse)
            if ikr["kind"] == "IkraftCentreretParagraf":
                for sent in split_da_sentences(txt):
                    scope_clauses: list[str] = []
                    m_terr = re.search(r"^(.+?)\s+kan\s+ved\s+kongelig\s+anordning\b", sent, re.I)
                    if m_terr:
                        scope_clauses.append(m_terr.group(1))
                    m_fia = re.match(r"^(?:Stk\.\s*\d+\.\s*)?((?:§§?\s*\d+[^.,;]*?))\s+finder\s+ikke\s+anvendelse\b", sent, re.I)
                    if m_fia and " i " not in m_fia.group(1).lower():
                        scope_clauses.append(m_fia.group(1))
                    for m_dl in re.finditer(r"\bdenne\s+lovs\s+(" + ONE_ENTRY + r")", sent, re.I):
                        scope_clauses.append(m_dl.group(1))
                    for sc in scope_clauses:
                        for r in _extract_bill_scope_refs(sc, bool(bill["amending_sections"])):
                            if r["kind"] == "section_or_para" and r["section"] not in all_bill_sections:
                                ref_str = f"§ {r['section']}"
                                if (site, ref_str) not in seen_dangling_bill_refs:
                                    seen_dangling_bill_refs.add((site, ref_str))
                                    internal_issues.append({
                                        "kind": "DANGLING_BILL_SECTION_REF",
                                        "severity": "CRITICAL",
                                        "site": site,
                                        "ref": ref_str,
                                        "snippet": sent[:160],
                                        "message": f"Bill clause {site} cites non-existent bill section '{ref_str}'!",
                                    })

            # Check for exact/near-duplicate stks inside the same Ikraft section
            norm_s = norm_ws(txt).lower()
            is_territorial = ("færøerne" in norm_s or "grønland" in norm_s)
            if not is_territorial:
                for prev_sn, prev_site, prev_norm in seen_stk_signatures:
                    if len(norm_s) >= 100 and len(prev_norm) >= 100:
                        ratio = difflib.SequenceMatcher(None, norm_s, prev_norm).ratio()
                        if ratio >= 0.96:
                            internal_issues.append({
                                "kind": "NEAR_DUPLICATE_IKRAFT_CLAUSE",
                                "severity": "MEDIUM",
                                "site": f"{prev_site} vs {site}",
                                "similarity": round(ratio, 4),
                                "snippet": f"{prev_site}: {prev_norm[:160]} || {site}: {norm_s[:160]}",
                                "message": f"{prev_site} and {site} are {ratio*100:.1f}% textually identical (possible copy-paste drafting error).",
                            })
                seen_stk_signatures.append((s["stk"], site, norm_s))

    # ------------------------------------------------------------------
    # CHECK 1B: Standalone new-act internal citations & missing-§ typos
    # ------------------------------------------------------------------
    if bill["standalone_paras"]:
        # Include amending section numbers too if hybrid act (like L 83 §§ 34-39)
        valid_standalone = dict(bill["standalone_paras"])
        for asec in bill["amending_sections"]:
            valid_standalone[asec["bill_section"]] = {"status": "active", "maxStk": 1, "repealedStks": []}

        # Group standalone_stks by paragraph to check missing terminal periods before next Stk
        stks_by_para: dict[str, list[dict]] = defaultdict(list)
        for s in bill["standalone_stks"]:
            stks_by_para[s["para"]].append(s)

        for s in bill["standalone_stks"]:
            txt = s["text"]
            site = s["site"]
            typo_issues.extend(check_missing_para_and_typos(txt, site, "Standalone Act", para_table=valid_standalone))
            _check_bill_nr_refs_in_text(txt, site)
            # Check missing terminal punctuation before subsequent Stk of same paragraph
            p_list = stks_by_para[s["para"]]
            if len(p_list) > 1 and s is not p_list[-1]:
                t_stripped = txt.strip()
                if t_stripped and t_stripped[-1] not in ".?!:«»\"”)]":
                    typo_issues.append({
                        "kind": "MISSING_TERMINAL_PERIOD",
                        "severity": "LOW",
                        "site": site,
                        "section": "Standalone Act",
                        "match": t_stripped[-40:],
                        "snippet": t_stripped[-90:],
                        "message": f"Missing terminal punctuation at end of {site} before next Stk.",
                    })
            cits = extract_scoped_citations(txt, cur_para=s["para"], cur_stk=s["stk"])
            for c in cits:
                if c["scope"] in ("internal", "intra_stk"):
                    tp = c["targetPara"]
                    ts = c["targetStk"]
                    if tp not in valid_standalone:
                        internal_issues.append({
                            "kind": "DANGLING_INTERNAL_PARA",
                            "severity": "CRITICAL",
                            "site": site,
                            "target": f"§ {tp}" + (f", stk. {ts}" if ts else ""),
                            "snippet": c["snippet"],
                            "message": f"Proposed {site} cites non-existent internal § {tp}.",
                        })
                    elif ts > 0:
                        pinfo = valid_standalone[tp]
                        if ts > pinfo["maxStk"]:
                            internal_issues.append({
                                "kind": "DANGLING_INTERNAL_STK",
                                "severity": "CRITICAL",
                                "site": site,
                                "target": f"§ {tp}, stk. {ts}",
                                "max_stk": pinfo["maxStk"],
                                "snippet": c["snippet"],
                                "message": f"Proposed {site} cites § {tp}, stk. {ts}, but § {tp} only has {pinfo['maxStk']} stk.",
                            })
                elif c["scope"] == "external" and c["ext_phrase"]:
                    t_accn, _ = corpus.resolve_law(c["ext_phrase"])
                    if t_accn:
                        tdoc = corpus.docs_by_accn[t_accn]
                        tp = c["targetPara"]
                        ts = c["targetStk"]
                        if tdoc["paras"] and tp not in tdoc["paras"]:
                            internal_issues.append({
                                "kind": "DANGLING_EXTERNAL_REF_IN_BILL",
                                "severity": "HIGH",
                                "site": site,
                                "target_accn": t_accn,
                                "target_law": tdoc["popularTitle"] or tdoc["shortName"],
                                "target": f"§ {tp}" + (f", stk. {ts}" if ts else ""),
                                "snippet": c["snippet"],
                                "message": f"Proposed {site} cites {c['ext_phrase']} § {tp}, not found in {tdoc['shortName']}.",
                            })
                        elif tdoc["paras"] and tp in tdoc["paras"] and ts > 0:
                            pinfo = tdoc["paras"][tp]
                            if pinfo["status"] == "repealed" or ts > pinfo["maxStk"] or ts in pinfo.get("repealedStks", []):
                                internal_issues.append({
                                    "kind": "DANGLING_EXTERNAL_STK_IN_BILL",
                                    "severity": "HIGH",
                                    "site": site,
                                    "target_accn": t_accn,
                                    "target_law": tdoc["popularTitle"] or tdoc["shortName"],
                                    "target": f"§ {tp}, stk. {ts}",
                                    "snippet": c["snippet"],
                                    "message": f"Proposed {site} cites {c['ext_phrase']} § {tp}, stk. {ts} (status={pinfo['status']}, maxStk={pinfo['maxStk']}).",
                                })

    # ------------------------------------------------------------------
    # CHECK 2 + 1C + 1D + 3: Amending Sections (Targets, Proposed Text, Blast Radius)
    # ------------------------------------------------------------------
    # Also check bill-wide inconsistent dates for the same amending act number (e.g. L 106 § 5)
    typo_issues.extend(_check_inconsistent_act_dates(bill))

    # Map every (bill_section, nr) to its effective date
    amendment_eff_map: dict[tuple[str, int], str] = {}
    for asec in bill["amending_sections"]:
        sec = asec["bill_section"]
        for am in asec["amendments"]:
            amendment_eff_map[(sec, am["nr"])] = default_eff
    for ov in schedule["overrides"]:
        eff = ov["effective_date"]
        for r in ov["bill_nr_refs"]:
            if r["kind"] == "bill_section_nrs":
                for n in r["nrs"]:
                    amendment_eff_map[(r["section"], n)] = eff
            elif r["kind"] == "section_or_para":
                sec = r["section"]
                if sec in bill["bill_section_nrs"]:
                    for n in bill["bill_section_nrs"][sec]:
                        amendment_eff_map[(sec, n)] = eff

    # Map each amended statute's modified/inserted (accn, para, stk) -> LATEST effective date (T2d, T2e)
    target_stk_eff: dict[tuple[str, str, int], str] = {}

    def _record_target_eff(accn: str, pk: str, stk_num: int, eff_dt: str) -> None:
        key = (accn, pk, stk_num)
        prev = target_stk_eff.get(key)
        if prev is None or effective_date_rank(eff_dt) > effective_date_rank(prev):
            target_stk_eff[key] = eff_dt

    # Precompute set of (accn, para) amended anywhere in this bill so blast-radius entries can flag
    # whether a citing statute's citing paragraph is already updated by a consequential amendment in this bill!
    bill_amended_doc_paras: set[tuple[str, str]] = set()
    bill_amended_docs: set[str] = set()
    for asec0 in bill["amending_sections"]:
        ta0 = asec0["target_accn"]
        if ta0:
            bill_amended_docs.add(ta0)
            for am0 in asec0["amendments"]:
                for t0 in am0["parsed"].get("targets", []):
                    if t0.get("role") not in ("insert_stk_anchor", "anchor"):
                        bill_amended_doc_paras.add((ta0, t0["para"]))

    for asec in bill["amending_sections"]:
        bsec = asec["bill_section"]
        ex_txt = asec["exitus"]
        t_accn = asec["target_accn"]
        rinfo = asec["resolve_info"]

        # Check exitus drafting typos & misspelled law title!
        typo_issues.extend(check_missing_para_and_typos(ex_txt, f"§ {bsec} (Exitus)", f"§ {bsec}"))
        if rinfo.get("possible_title_typo"):
            pt = rinfo["possible_title_typo"]
            typo_issues.append({
                "kind": "TARGET_LAW_TITLE_TYPO",
                "severity": "HIGH",
                "site": f"§ {bsec} (Exitus)",
                "section": f"§ {bsec}",
                "match": pt["bill_phrase"],
                "official_title": pt["official_corpus_title"],
                "similarity": pt["similarity"],
                "snippet": ex_txt[:180],
                "message": f"Target law title in § {bsec} appears misspelled: '{pt['normalized_bill_phrase']}' vs official '{pt['official_corpus_title']}'.",
            })

        if not t_accn:
            target_issues.append({
                "kind": "UNRESOLVED_TARGET_LAW",
                "severity": "MEDIUM",
                "bill_section": f"§ {bsec}",
                "law_phrase": asec["parsed_exitus"]["law_phrase"],
                "exitus": ex_txt[:200],
                "message": f"Could not resolve target statute '{asec['parsed_exitus']['law_phrase']}' in 10,142-instrument corpus (may be amending act or historical act).",
            })
            continue

        tdoc = corpus.docs_by_accn[t_accn]
        base_paras = tdoc.get("paras", {})
        max_existing_para_num = max(
            (int(k.split()[0]) for k in base_paras if k.split()[0].isdigit()),
            default=0,
        )
        post_paras, change_log = simulate_post_bill_paras(base_paras, asec["amendments"])

        # Handle FULL ACT REPEAL (e.g. L 106 § 9)
        if asec["parsed_exitus"]["is_full_repeal"]:
            citing_ext = corpus.rev_ext_by_doc.get(t_accn, [])
            citing_meta = corpus.rev_meta_by_doc.get(t_accn, [])
            uniq_ext_docs = {c["accn"]: c for c in citing_ext if c["accn"] != t_accn}
            uniq_meta_docs = {c["accn"]: c for c in citing_meta if c["accn"] != t_accn}
            all_affected = {**uniq_meta_docs, **uniq_ext_docs}
            by_type = Counter(d["docType"] for d in all_affected.values())
            act_savings = savings_info["saved_by_act"].get(t_accn, [])
            blast_radius_entries.append({
                "severity": "CRITICAL_ACT_REPEAL",
                "bill_section": f"§ {bsec}",
                "target_accn": t_accn,
                "target_law": tdoc["popularTitle"] or tdoc["title"],
                "target_shortName": tdoc["shortName"],
                "operation": "FULL_ACT_REPEAL",
                "affected_para": "*",
                "affected_doc_count": len(all_affected),
                "affected_citation_count": len(citing_ext),
                "affected_meta_hjemmel_count": len(uniq_meta_docs),
                "breakdown_by_docType": dict(by_type),
                "explicitly_saved_by_clause": bool(act_savings),
                "saved_by_clause": [
                    {"site": sv["site"], "snippet": sv["snippet"]} for sv in act_savings
                ],
                "sample_affected": [
                    {
                        "accn": d["accn"],
                        "docType": d["docType"],
                        "shortName": d["shortName"],
                        "title": d["title"][:120],
                        "ressort": d["ressort"],
                    }
                    for d in sorted(all_affected.values(), key=lambda x: (x["docType"] != "BEKH", x["docType"], x["accn"]))[:25]
                ],
            })
            continue

        # Check each amendment instruction against pre-bill (and running) state of target law
        running_paras: dict[str, dict] = {
            k: {"status": v["status"], "maxStk": v["maxStk"], "repealedStks": list(v.get("repealedStks", []))}
            for k, v in base_paras.items()
        }

        for am in asec["amendments"]:
            nr = am["nr"]
            site = f"§ {bsec}, nr. {nr}"
            defn = am["definition"]
            new_text = am["new_text"]
            parsed = am["parsed"]
            op = parsed["op"]
            eff_dt = amendment_eff_map.get((bsec, nr), default_eff)

            # Check typos in definition and proposed new text
            typo_issues.extend(check_missing_para_and_typos(defn, f"{site} (def)", f"§ {bsec}", para_table=post_paras))
            if new_text:
                typo_issues.extend(check_missing_para_and_typos(new_text, f"{site} (new_text)", f"§ {bsec}", para_table=post_paras))
            for q in extract_guillemets(defn):
                typo_issues.extend(check_missing_para_and_typos(q, f"{site} (quoted)", f"§ {bsec}", para_table=post_paras))

            # Check missing terminal punctuation between consecutive <Stk>s of a newly inserted/replaced <Paragraf>
            anyt_entries_for_punct = am["new_text_struct"]["stk_entries"]
            if len(anyt_entries_for_punct) > 1:
                by_p_entries: dict[str, list[dict]] = defaultdict(list)
                for se in anyt_entries_for_punct:
                    if se["para"]:
                        by_p_entries[se["para"]].append(se)
                for pk_e, se_list in by_p_entries.items():
                    if len(se_list) > 1:
                        for idx_se in range(len(se_list) - 1):
                            se = se_list[idx_se]
                            nxt_se = se_list[idx_se + 1]
                            if se["stk"] == nxt_se["stk"]:
                                continue
                            t_st = se["text"].strip()
                            if t_st and t_st[-1] not in ".?!:«»\"”)]":
                                typo_issues.append({
                                    "kind": "MISSING_TERMINAL_PERIOD",
                                    "severity": "LOW",
                                    "site": f"{site} (§ {pk_e}, stk. {se['stk']})",
                                    "section": f"§ {bsec}",
                                    "match": t_st[-40:],
                                    "snippet": t_st[-90:],
                                    "message": f"Missing terminal punctuation at end of § {pk_e}, stk. {se['stk']} in {site} before next Stk.",
                                })

            # Record effective dates per (accn, para, stk), keeping the LATEST effective date (T2d, T2e)
            for pk, pinfo in parsed.get("inserted_paras", {}).items():
                _record_target_eff(t_accn, pk, 0, eff_dt)
                for s_i in range(1, pinfo.get("maxStk", 1) + 1):
                    _record_target_eff(t_accn, pk, s_i, eff_dt)
            if op == "INSERT_STK":
                for t in parsed.get("targets", []):
                    for ns in parsed.get("new_stks", []):
                        _record_target_eff(t_accn, t["para"], ns, eff_dt)
            elif op in ("REPLACE_PARA", "REPLACE_PARAS"):
                for t in parsed.get("targets", []):
                    if t.get("role") != "repeal":
                        _record_target_eff(t_accn, t["para"], 0, eff_dt)
            elif op in ("REPLACE_STK", "AMEND_IN_PLACE"):
                for t in parsed.get("targets", []):
                    if t.get("role") not in ("insert_stk_anchor", "anchor"):
                        _record_target_eff(t_accn, t["para"], t["stk"], eff_dt)

            # Target existence verification
            for t in parsed.get("targets", []):
                tp = t["para"]
                ts = t["stk"]
                role = t["role"]
                status_str = "OK"
                detail = ""

                if not base_paras:
                    status_str = "TARGET_CORPUS_UNPARSED"
                    detail = f"Corpus doc {t_accn} has 0 parsed paragraphs (parseMode={tdoc.get('parseMode')})"
                elif tp not in running_paras:
                    status_str = "MISSING_PARA"
                    detail = f"Target § {tp} not found in {tdoc['shortName']}"
                else:
                    pinfo = running_paras[tp]
                    if pinfo["status"] == "repealed" and role != "anchor":
                        status_str = "TARGET_ALREADY_REPEALED"
                        detail = f"Target § {tp} is marked repealed in {tdoc['shortName']}"
                    elif ts > 0:
                        if ts > pinfo["maxStk"]:
                            status_str = "MISSING_STK"
                            detail = f"Target § {tp}, stk. {ts} exceeds maxStk={pinfo['maxStk']} in {tdoc['shortName']}"
                        elif ts in pinfo.get("repealedStks", []):
                            status_str = "TARGET_STK_ALREADY_REPEALED"
                            detail = f"Target § {tp}, stk. {ts} is already repealed in {tdoc['shortName']}"

                rec = {
                    "bill_section": f"§ {bsec}",
                    "nr": nr,
                    "op": op,
                    "target_accn": t_accn,
                    "target_shortName": tdoc["shortName"],
                    "target_para": tp,
                    "target_stk": ts,
                    "status": status_str,
                    "snapshot_status": asec["snapshot_status"],
                    "detail": detail,
                }
                target_checks.append(rec)

                if status_str not in ("OK", "TARGET_CORPUS_UNPARSED"):
                    # Distinguish clean exact-LBK match from post-LBK amending-act drift, while never
                    # silently burying extreme out-of-bounds targets (e.g. § 9999, T3a-tgt)!
                    is_clean_snapshot = (asec["snapshot_status"] == "exact_lbk_match")
                    if is_clean_snapshot:
                        sev = "HIGH"
                    else:
                        is_extreme = False
                        if status_str == "MISSING_PARA" and max_existing_para_num > 0:
                            m_pn = re.match(r"^(\d+)", tp)
                            if m_pn and int(m_pn.group(1)) > max_existing_para_num + 50:
                                is_extreme = True
                        elif status_str == "MISSING_STK" and tp in running_paras:
                            if ts > running_paras[tp]["maxStk"] + 10:
                                is_extreme = True
                        sev = "MEDIUM_LIKELY_DEFECT_DESPITE_DRIFT" if is_extreme else "INFO_POST_LBK_DRIFT"
                    target_issues.append({
                        "kind": status_str,
                        **rec,
                        "severity": sev,
                        "definition": defn[:220],
                        "message": (
                            f"{site} targets § {tp}" + (f", stk. {ts}" if ts else "")
                            + f" in {tdoc['shortName']}: {detail} [snapshot={asec['snapshot_status']}]"
                        ),
                    })

            # Update running_paras after checking this amendment
            if op in ("INSERT_PARA", "INSERT_CHAPTER_OR_PARAS"):
                for pk, pinfo in parsed.get("inserted_paras", {}).items():
                    running_paras[pk] = {"status": "active", "maxStk": pinfo["maxStk"], "repealedStks": []}
            elif op == "REPLACE_PARA":
                for t in parsed.get("targets", []):
                    pk = t["para"]
                    if pk in parsed.get("inserted_paras", {}):
                        running_paras[pk] = {"status": "active", "maxStk": parsed["inserted_paras"][pk]["maxStk"], "repealedStks": []}
            elif op == "REPLACE_PARAS":
                ins_paras = parsed.get("inserted_paras", {})
                for t in parsed.get("targets", []):
                    if t["para"] not in ins_paras:
                        running_paras[t["para"]] = {"status": "repealed", "maxStk": 0, "repealedStks": []}
                for pk, pinfo in ins_paras.items():
                    running_paras[pk] = {"status": "active", "maxStk": pinfo["maxStk"], "repealedStks": []}
            elif op == "REPEAL_PARA":
                for t in parsed.get("targets", []):
                    running_paras[t["para"]] = {"status": "repealed", "maxStk": 0, "repealedStks": []}
            elif op == "INSERT_STK":
                for t in parsed.get("targets", []):
                    pk = t["para"]
                    if pk in running_paras:
                        sh = parsed.get("stk_shift")
                        ns = parsed.get("new_stks", [])
                        if sh:
                            running_paras[pk]["maxStk"] = max(running_paras[pk]["maxStk"] + sh["delta"], sh["new_end"], max(ns, default=0))
                        else:
                            running_paras[pk]["maxStk"] = max(running_paras[pk]["maxStk"], max(ns, default=0), running_paras[pk]["maxStk"] + len(ns))
            elif op == "REPEAL_STK":
                # Keep pre-bill maxStk in running_paras because Danish bills address subsequent nr.
                # using pre-bill stk numbers (e.g. "I § 119 a, stk. 5, der bliver til stk. 4").
                pass

            # Check 1C: Check internal citations inside proposed new text (<AendringNyTekst> + inserted guillemets)
            # against post_paras of the target statute, reconstructing target-XML context for fragment edits!
            if base_paras:
                # Each item: (text, cur_p, cur_s, span_filter_or_None)
                texts_to_check: list[tuple[str, str | None, int, tuple[int, int] | None]] = []
                anyt_entries = am["new_text_struct"]["stk_entries"]
                if anyt_entries:
                    default_cur_p = parsed["targets"][0]["para"] if parsed.get("targets") else None
                    for se in anyt_entries:
                        texts_to_check.append((se["text"], se["para"] or default_cur_p, se["stk"], None))
                elif new_text:
                    default_cur_p = parsed["targets"][0]["para"] if parsed.get("targets") else None
                    texts_to_check.append((new_text, default_cur_p, 0, None))

                # Fragment edits inside »...« of AendringDefinition: reconstruct surrounding target XML
                # so inherited external-law prefixes/postfixes (e.g. "straffelovens", "i lov om social service") are preserved!
                default_cur_p = parsed["targets"][0]["para"] if parsed.get("targets") else None
                tgt_xml_text = _get_para_text_from_xml(t_accn, default_cur_p) if default_cur_p else ""
                for ctx_text, sp_start, sp_end in _reconstruct_fragment_context(defn, tgt_xml_text):
                    frag = ctx_text[sp_start:sp_end]
                    if "§" in frag or "stk." in frag.lower():
                        texts_to_check.append((ctx_text, default_cur_p, 0, (sp_start, sp_end)))

                for chunk, cur_p, cur_s, span_filt in texts_to_check:
                    for c in extract_scoped_citations(chunk, cur_para=cur_p, cur_stk=cur_s):
                        if span_filt is not None:
                            cs0, cs1 = c["span"]
                            if not (cs0 < span_filt[1] and cs1 > span_filt[0]):
                                continue
                        if c["scope"] in ("internal", "intra_stk"):
                            tp = c["targetPara"]
                            ts = c["targetStk"]
                            if tp not in post_paras:
                                is_clean_snap = (asec["snapshot_status"] == "exact_lbk_match")
                                internal_issues.append({
                                    "kind": "DANGLING_PROPOSED_INTERNAL_PARA",
                                    "severity": "HIGH" if is_clean_snap else "INFO_POST_LBK_DRIFT",
                                    "site": site,
                                    "target_accn": t_accn,
                                    "target_shortName": tdoc["shortName"],
                                    "target": f"§ {tp}" + (f", stk. {ts}" if ts else ""),
                                    "snapshot_status": asec["snapshot_status"],
                                    "snippet": c["snippet"],
                                    "message": f"Proposed text in {site} cites § {tp} in {tdoc['shortName']}, not found in post-bill paragraph table.",
                                })
                            elif ts > 0:
                                pinfo = post_paras[tp]
                                if pinfo["status"] == "repealed" or ts > pinfo["maxStk"] or ts in pinfo.get("repealedStks", []):
                                    is_clean_snap = (asec["snapshot_status"] == "exact_lbk_match")
                                    internal_issues.append({
                                        "kind": "DANGLING_PROPOSED_INTERNAL_STK",
                                        "severity": "HIGH" if is_clean_snap else "INFO_POST_LBK_DRIFT",
                                        "site": site,
                                        "target_accn": t_accn,
                                        "target_shortName": tdoc["shortName"],
                                        "target": f"§ {tp}, stk. {ts}",
                                        "post_maxStk": pinfo["maxStk"],
                                        "post_status": pinfo["status"],
                                        "snapshot_status": asec["snapshot_status"],
                                        "snippet": c["snippet"],
                                        "message": f"Proposed text in {site} cites § {tp}, stk. {ts} in {tdoc['shortName']} (post-bill status={pinfo['status']}, maxStk={pinfo['maxStk']}).",
                                    })

        # ------------------------------------------------------------------
        # CHECK 3: Cross-Corpus Blast-Radius Impact Report for this target statute
        # ------------------------------------------------------------------
        def _annotate_blast_entry(
            entry: dict,
            citers: list[dict],
            pk: str,
            stks_affected: list[int] | None = None,
        ) -> dict:
            # Compute how many citing docs/citations are already updated by this bill
            unupdated_docs: set[str] = set()
            updated_docs: set[str] = set()
            all_updated = True
            for c in citers:
                m_sp = re.match(r"^§\s*(\d+(?:\s*[a-z])?)", c["site"])
                c_para = m_sp.group(1) if m_sp else ""
                if (c["accn"], c_para) in bill_amended_doc_paras:
                    updated_docs.add(c["accn"])
                else:
                    unupdated_docs.add(c["accn"])
                    all_updated = False
            entry["updated_in_bill_doc_count"] = len(updated_docs)
            entry["unupdated_doc_count"] = len(unupdated_docs)
            if all_updated and entry["severity"].startswith("HIGH_"):
                entry["original_severity"] = entry["severity"]
                entry["severity"] = "INFO_HANDLED_IN_BILL"

            # Attach any savings clauses ("forbliver i kraft") or transitional sunsets ("finder fortsat anvendelse til og med ...")
            matched_savings: list[dict] = []
            matched_trans: list[dict] = []
            seen_sv: set[str] = set()
            seen_tr: set[tuple[str, str]] = set()
            check_stks = list(stks_affected) if stks_affected else [0]
            if 0 not in check_stks:
                check_stks.append(0)
            for sv in savings_info["saved_by_act"].get(t_accn, []):
                sv_paras = sv["paras"]
                if any((pk, s_i) in sv_paras or (pk, 0) in sv_paras for s_i in check_stks):
                    if sv["site"] not in seen_sv:
                        seen_sv.add(sv["site"])
                        matched_savings.append({"site": sv["site"], "snippet": sv["snippet"]})
            for s_i in check_stks:
                for tr in savings_info["transitional_by_para"].get((t_accn, pk, s_i), []):
                    k_tr = (tr["site"], tr["until"])
                    if k_tr not in seen_tr:
                        seen_tr.add(k_tr)
                        matched_trans.append({"site": tr["site"], "until": tr["until"], "snippet": tr["snippet"]})
            if matched_savings:
                entry["explicitly_saved_by_clause"] = True
                entry["saved_by_clause"] = matched_savings
            else:
                entry["explicitly_saved_by_clause"] = False
            if matched_trans:
                entry["transitional_until"] = matched_trans
            return entry

        # 3A: Repealed paragraphs
        for pk in sorted(change_log["repealed_paras"], key=lambda x: (int(x.split()[0]), x)):
            citers = [c for c in corpus.rev_ext_by_para.get((t_accn, pk), []) if c["accn"] != t_accn]
            if citers:
                uniq = {c["accn"]: c for c in citers}
                blast_radius_entries.append(_annotate_blast_entry({
                    "severity": "HIGH_PARA_REPEAL",
                    "bill_section": f"§ {bsec}",
                    "target_accn": t_accn,
                    "target_law": tdoc["popularTitle"] or tdoc["title"],
                    "target_shortName": tdoc["shortName"],
                    "operation": "REPEAL_PARA",
                    "affected_para": f"§ {pk}",
                    "affected_doc_count": len(uniq),
                    "affected_citation_count": len(citers),
                    "breakdown_by_docType": dict(Counter(d["docType"] for d in uniq.values())),
                    "sample_affected": _format_citer_samples(citers, bill_amended_docs=bill_amended_docs, bill_amended_doc_paras=bill_amended_doc_paras),
                }, citers, pk))

        # 3B: Stk-shifts (RENUMBERING HAZARDS — external corpus AND intra-statute!)
        for sh in change_log["stk_shifts"]:
            pk = sh["para"]
            old_lo, old_hi = sh["old_start"], sh["old_end"]
            delta = sh["delta"]
            # External corpus citers citing § pk, stk. in [old_lo .. old_hi]
            ext_citers = [
                c for c in corpus.rev_ext_by_para.get((t_accn, pk), [])
                if c["accn"] != t_accn and old_lo <= c["targetStk"] <= old_hi
            ]
            if ext_citers:
                uniq = {c["accn"]: c for c in ext_citers}
                blast_radius_entries.append(_annotate_blast_entry({
                    "severity": "HIGH_STK_SHIFT",
                    "bill_section": f"§ {bsec}, nr. {sh['nr']}",
                    "target_accn": t_accn,
                    "target_law": tdoc["popularTitle"] or tdoc["title"],
                    "target_shortName": tdoc["shortName"],
                    "operation": f"STK_SHIFT ({sh['raw']})",
                    "affected_para": f"§ {pk}, stk. {old_lo}" + (f"-{old_hi}" if old_hi != old_lo else ""),
                    "affected_doc_count": len(uniq),
                    "affected_citation_count": len(ext_citers),
                    "breakdown_by_docType": dict(Counter(d["docType"] for d in uniq.values())),
                    "sample_affected": _format_citer_samples(ext_citers, bill_amended_docs=bill_amended_docs, bill_amended_doc_paras=bill_amended_doc_paras),
                }, ext_citers, pk, list(range(old_lo, old_hi + 1))))

            # Intra-statute citers inside tdoc itself! Track exact (para, stk) amendments (excluding
            # insert_stk_anchor / anchor roles which do NOT edit the anchor stk itself!).
            whole_para_replaced_or_repealed: set[str] = set()
            amended_para_stks: set[tuple[str, int]] = set()
            amended_para_all_stks: set[str] = set()
            for am2 in asec["amendments"]:
                p2 = am2["parsed"]
                op2 = p2["op"]
                if op2 in ("REPLACE_PARA", "REPEAL_PARA", "REPLACE_PARAS"):
                    for t2 in p2.get("targets", []):
                        whole_para_replaced_or_repealed.add(t2["para"])
                elif op2 in ("AMEND_IN_PLACE", "REPLACE_STK", "REPEAL_STK", "REPEAL_SUB"):
                    d2_l = am2["definition"].lower()
                    is_multi_place = any(kw in d2_l for kw in ("overalt", "flere steder", "to steder", "tre steder"))
                    for t2 in p2.get("targets", []):
                        if t2.get("role") in ("insert_stk_anchor", "anchor"):
                            continue
                        if t2["stk"]:
                            amended_para_stks.add((t2["para"], t2["stk"]))
                        else:
                            amended_para_stks.add((t2["para"], 0))
                            amended_para_stks.add((t2["para"], 1))
                            if is_multi_place:
                                amended_para_all_stks.add(t2["para"])

            para_replaced_whole = pk in whole_para_replaced_or_repealed
            amended_stks_of_pk = {s_i for (p_i, s_i) in amended_para_stks if p_i == pk}

            seen_intra = set()
            for iref in tdoc.get("intRefs", []):
                if iref["targetPara"] == pk and old_lo <= iref["targetStk"] <= old_hi:
                    src_site = iref["site"]
                    m_sp = re.match(r"^§\s*(\d+(?:\s*[a-z])?)(?:,\s*stk\.\s*(\d+))?", src_site)
                    src_para = m_sp.group(1) if m_sp else ""
                    src_stk = int(m_sp.group(2)) if (m_sp and m_sp.group(2)) else 0
                    if src_para in whole_para_replaced_or_repealed or src_para in amended_para_all_stks:
                        continue
                    if src_stk > 0 and (src_para, src_stk) in amended_para_stks:
                        continue
                    if src_stk == 0 and ((src_para, 0) in amended_para_stks or (src_para, 1) in amended_para_stks):
                        continue
                    key_i = (src_site, pk, iref["targetStk"])
                    if key_i in seen_intra:
                        continue
                    seen_intra.add(key_i)
                    intra_statute_shift_alerts.append({
                        "severity": "HIGH_INTRA_STATUTE_STK_SHIFT",
                        "bill_section": f"§ {bsec}, nr. {sh['nr']}",
                        "target_accn": t_accn,
                        "target_law": tdoc["popularTitle"] or tdoc["shortName"],
                        "shift": f"§ {pk}: {sh['raw']}",
                        "unamended_citing_site": src_site,
                        "cited_target": f"§ {pk}, stk. {iref['targetStk']}",
                        "snippet": iref.get("snippet", ""),
                        "message": (
                            f"Bill shifts {tdoc['popularTitle'] or tdoc['shortName']} § {pk} ({sh['raw']}), "
                            f"but {src_site} in the SAME statute cites § {pk}, stk. {iref['targetStk']} and is NOT amended by this bill!"
                        ),
                    })

            # Also inspect unamended stks of `pk` itself directly in raw corpus XML (read-only) so
            # bare self-references like "regler i stk. 2-10", "rammerne af stk. 3", "Bestemmelsen i stk. 4"
            # are caught even when not in parsed_tier2.json's conservative intRefs!
            if not para_replaced_whole:
                raw_xml_path = ROOT / "data" / "xml_cache" / f"{t_accn}.xml"
                if raw_xml_path.exists():
                    for src_sn, ref_stk, snip in _scan_same_para_stk_refs(raw_xml_path, pk, old_lo, old_hi):
                        if src_sn in amended_stks_of_pk:
                            continue
                        src_site = f"§ {pk}, stk. {src_sn}"
                        key_i = (src_site, pk, ref_stk)
                        if key_i in seen_intra:
                            continue
                        seen_intra.add(key_i)
                        intra_statute_shift_alerts.append({
                            "severity": "HIGH_INTRA_STATUTE_STK_SHIFT",
                            "bill_section": f"§ {bsec}, nr. {sh['nr']}",
                            "target_accn": t_accn,
                            "target_law": tdoc["popularTitle"] or tdoc["shortName"],
                            "shift": f"§ {pk}: {sh['raw']}",
                            "unamended_citing_site": src_site,
                            "cited_target": f"§ {pk}, stk. {ref_stk}",
                            "snippet": snip,
                            "message": (
                                f"Bill shifts {tdoc['popularTitle'] or tdoc['shortName']} § {pk} ({sh['raw']}), "
                                f"but {src_site} in the SAME paragraph cites stk. {ref_stk} and is NOT amended by this bill!"
                            ),
                        })

        # 3C: Repealed stks (without shift or in addition to shift)
        for pk, rep_stks in change_log["repealed_stks"].items():
            ext_citers = [
                c for c in corpus.rev_ext_by_para.get((t_accn, pk), [])
                if c["accn"] != t_accn and c["targetStk"] in rep_stks
            ]
            if ext_citers:
                uniq = {c["accn"]: c for c in ext_citers}
                blast_radius_entries.append(_annotate_blast_entry({
                    "severity": "HIGH_STK_REPEAL",
                    "bill_section": f"§ {bsec}",
                    "target_accn": t_accn,
                    "target_law": tdoc["popularTitle"] or tdoc["title"],
                    "target_shortName": tdoc["shortName"],
                    "operation": f"REPEAL_STK ({sorted(rep_stks)})",
                    "affected_para": f"§ {pk}, stk. {','.join(map(str, sorted(rep_stks)))}",
                    "affected_doc_count": len(uniq),
                    "affected_citation_count": len(ext_citers),
                    "breakdown_by_docType": dict(Counter(d["docType"] for d in uniq.values())),
                    "sample_affected": _format_citer_samples(ext_citers, bill_amended_docs=bill_amended_docs, bill_amended_doc_paras=bill_amended_doc_paras),
                }, ext_citers, pk, sorted(rep_stks)))

        # 3D: Modified paragraphs (general blast radius summary per modified §)
        for pk in sorted(change_log["modified_paras"] - change_log["repealed_paras"], key=lambda x: (int(x.split()[0]), x)):
            citers = [c for c in corpus.rev_ext_by_para.get((t_accn, pk), []) if c["accn"] != t_accn]
            if citers:
                uniq = {c["accn"]: c for c in citers}
                blast_radius_entries.append({
                    "severity": "MEDIUM_PARA_MODIFIED",
                    "bill_section": f"§ {bsec}",
                    "target_accn": t_accn,
                    "target_law": tdoc["popularTitle"] or tdoc["title"],
                    "target_shortName": tdoc["shortName"],
                    "operation": "MODIFY_PARA",
                    "affected_para": f"§ {pk}",
                    "affected_doc_count": len(uniq),
                    "affected_citation_count": len(citers),
                    "breakdown_by_docType": dict(Counter(d["docType"] for d in uniq.values())),
                    "sample_affected": _format_citer_samples(citers, limit=10, bill_amended_docs=bill_amended_docs, bill_amended_doc_paras=bill_amended_doc_paras),
                })

    # ------------------------------------------------------------------
    # CHECK 4: Entry-into-Force Timeline Check (Penal vs Obligation & General Staged Sync)
    # ------------------------------------------------------------------
    def _lookup_target_eff(accn: str, tp: str, ts: int) -> str | None:
        if ts > 0 and (accn, tp, ts) in target_stk_eff:
            return target_stk_eff[(accn, tp, ts)]
        return target_stk_eff.get((accn, tp, 0))

    # 4A: Standalone acts (e.g. L 83 Medieombudsmanden, L 99 AI-systemer)
    if bill["standalone_paras"]:
        para_eff: dict[tuple[str, int], str] = {}
        para_led_eff: dict[tuple[str, int, int], str] = {}
        for pkey, pinfo in bill["standalone_paras"].items():
            para_eff[(pkey, 0)] = default_eff
            for sn in range(1, pinfo["maxStk"] + 1):
                para_eff[(pkey, sn)] = default_eff
        for ov in schedule["overrides"]:
            eff = ov["effective_date"]
            for r in ov["bill_nr_refs"]:
                if r["kind"] == "section_or_para":
                    pk = r["section"]
                    st = r["stk"]
                    led_nums = r.get("led_nums") or []
                    if led_nums:
                        # Partial-led override (e.g. "§ 30, 1. led"): NEVER overwrite the whole paragraph!
                        for ln in led_nums:
                            para_led_eff[(pk, st, ln)] = eff
                            if st == 0:
                                para_led_eff[(pk, 1, ln)] = eff
                    elif st == 0:
                        para_eff[(pk, 0)] = eff
                        if pk in bill["standalone_paras"]:
                            for sn in range(1, bill["standalone_paras"][pk]["maxStk"] + 1):
                                para_eff[(pk, sn)] = eff
                    else:
                        para_eff[(pk, st)] = eff

        for s in bill["standalone_stks"]:
            pk, sn, txt = s["para"], s["stk"], s["text"]
            is_penal = bool(RE_PENAL_TEXT.search(txt))
            if not is_penal:
                continue
            base_penal_eff = para_eff.get((pk, sn), para_eff.get((pk, 0), default_eff))
            has_led_overrides = any(k[0] == pk and k[1] in (0, sn) for k in para_led_eff)
            if has_led_overrides:
                segments = [
                    (
                        f"{s['site']} ({led_idx}. led)",
                        para_led_eff.get((pk, sn, led_idx), para_led_eff.get((pk, 0, led_idx), base_penal_eff)),
                        seg_txt,
                    )
                    for led_idx, seg_txt in _split_penal_leds(txt)
                ]
            else:
                segments = [(s["site"], base_penal_eff, txt)]

            for seg_site, penal_eff, seg_txt in segments:
                penal_rank = effective_date_rank(penal_eff)
                if penal_rank[0] < 0:
                    continue
                for c in extract_scoped_citations(seg_txt, cur_para=pk, cur_stk=sn):
                    tp, ts = c["targetPara"], c["targetStk"]
                    obl_eff: str | None = None
                    obl_label = f"§ {tp}" + (f", stk. {ts}" if ts else "")
                    if c["scope"] in ("internal", "intra_stk"):
                        obl_eff = para_eff.get((tp, ts), para_eff.get((tp, 0), default_eff))
                    elif c["scope"] == "external" and c["ext_phrase"]:
                        ext_accn, _ = corpus.resolve_law(c["ext_phrase"])
                        if ext_accn:
                            obl_eff = _lookup_target_eff(ext_accn, tp, ts)
                            if obl_eff:
                                obl_label = f"{c['ext_phrase']} {obl_label}"
                    if not obl_eff:
                        continue
                    obl_rank = effective_date_rank(obl_eff)
                    if obl_rank[0] >= 0 and penal_rank < obl_rank:
                        timeline_issues.append({
                            "kind": "PENAL_BEFORE_OBLIGATION",
                            "severity": "HIGH",
                            "penal_site": seg_site,
                            "penal_effective": penal_eff,
                            "cited_obligation": obl_label,
                            "obligation_effective": obl_eff,
                            "snippet": c["snippet"],
                            "message": (
                                f"Penal clause {seg_site} enters into force on {penal_eff}, "
                                f"BEFORE cited obligation {obl_label} ({obl_eff})!"
                            ),
                        })

    # 4B: Amending bills (check penal & staged amendments against BOTH same-statute AND cross-statute targets!)
    for asec in bill["amending_sections"]:
        bsec = asec["bill_section"]
        t_accn = asec["target_accn"]
        if not t_accn:
            continue
        tdoc = corpus.docs_by_accn[t_accn]
        for am in asec["amendments"]:
            nr = am["nr"]
            site = f"§ {bsec}, nr. {nr}"
            eff_penal = amendment_eff_map.get((bsec, nr), default_eff)
            penal_rank = effective_date_rank(eff_penal)
            if penal_rank[0] < 0:
                continue
            cur_p = am["parsed"]["targets"][0]["para"] if am["parsed"].get("targets") else None
            # For fragment edits, inspect ONLY the inserted/replacement text (not the unchanged search anchor!)
            if am["new_text"]:
                check_text = am["new_text"]
            else:
                ins_frags = [
                    m_q.group(1)
                    for m_q in re.finditer(r"(?:til|indsættes(?:\s+(?:efter|før)\s+»[^«]*«)?)\s*:\s*»([^«]*)«", am["definition"], re.I)
                ]
                check_text = " ".join(ins_frags)
            if not check_text:
                continue
            is_penal = bool(RE_PENAL_TEXT.search(check_text)) or bool(RE_PENAL_TEXT.search(am["definition"]))
            # T2c: Also check whether the existing target paragraph in data/xml_cache/<t_accn>.xml IS a penal provision!
            if not is_penal and cur_p:
                existing_para_txt = _get_para_text_from_xml(t_accn, cur_p)
                if existing_para_txt and RE_PENAL_TEXT.search(existing_para_txt):
                    is_penal = True
            for c in extract_scoped_citations(check_text, cur_para=cur_p):
                tp, ts = c["targetPara"], c["targetStk"]
                if c["scope"] in ("internal", "intra_stk"):
                    cited_accn = t_accn
                    obl_label = f"§ {tp}" + (f", stk. {ts}" if ts else "")
                elif c["scope"] == "external" and c["ext_phrase"]:
                    # T2d: Cross-statute penal/staged activation check!
                    cited_accn, _ = corpus.resolve_law(c["ext_phrase"])
                    if not cited_accn:
                        continue
                    obl_label = f"{c['ext_phrase']} § {tp}" + (f", stk. {ts}" if ts else "")
                else:
                    continue
                obl_eff = _lookup_target_eff(cited_accn, tp, ts)
                if not obl_eff:
                    continue
                obl_rank = effective_date_rank(obl_eff)
                if obl_rank[0] >= 0 and penal_rank < obl_rank:
                    kind = "PENAL_BEFORE_OBLIGATION" if is_penal else "STAGED_REF_BEFORE_TARGET_EFFECTIVE"
                    timeline_issues.append({
                        "kind": kind,
                        "severity": "HIGH" if is_penal else "MEDIUM",
                        "penal_site": site,
                        "target_law": tdoc["popularTitle"] or tdoc["shortName"],
                        "penal_effective": eff_penal,
                        "cited_obligation": obl_label,
                        "obligation_effective": obl_eff,
                        "snippet": c["snippet"],
                        "message": (
                            f"{'Penal amendment' if is_penal else 'Amendment'} {site} ({tdoc['popularTitle'] or tdoc['shortName']}) "
                            f"enters into force on {eff_penal}, BEFORE amended/inserted {obl_label} ({obl_eff})!"
                        ),
                    })

    # Aggregate summary metrics for this bill
    total_unique_blast_docs: set[str] = set()
    total_unique_blast_bekh: set[str] = set()
    total_blast_citations = 0
    for br in blast_radius_entries:
        total_blast_citations += br["affected_citation_count"]
    # Compute exact unique affected docs across all blast-radius entries
    for asec in bill["amending_sections"]:
        t_accn = asec["target_accn"]
        if not t_accn:
            continue
        if asec["parsed_exitus"]["is_full_repeal"]:
            for c in corpus.rev_ext_by_doc.get(t_accn, []):
                if c["accn"] != t_accn:
                    total_unique_blast_docs.add(c["accn"])
                    if c["docType"] == "BEKH":
                        total_unique_blast_bekh.add(c["accn"])
            for c in corpus.rev_meta_by_doc.get(t_accn, []):
                if c["accn"] != t_accn:
                    total_unique_blast_docs.add(c["accn"])
                    if c["docType"] == "BEKH":
                        total_unique_blast_bekh.add(c["accn"])
        else:
            touched_paras: set[str] = set()
            for am in asec["amendments"]:
                for t in am["parsed"].get("targets", []):
                    touched_paras.add(t["para"])
            for pk in touched_paras:
                for c in corpus.rev_ext_by_para.get((t_accn, pk), []):
                    if c["accn"] != t_accn:
                        total_unique_blast_docs.add(c["accn"])
                        if c["docType"] == "BEKH":
                            total_unique_blast_bekh.add(c["accn"])

    return {
        "meta": meta,
        "structure_summary": {
            "standalone_para_count": len(bill["standalone_paras"]),
            "amending_section_count": len(bill["amending_sections"]),
            "total_amendments": sum(len(a["amendments"]) for a in bill["amending_sections"]),
            "ikraft_section_count": len(bill["ikraft_sections"]),
            "targets": [
                {
                    "bill_section": f"§ {a['bill_section']}",
                    "law_phrase": a["parsed_exitus"]["law_phrase"],
                    "target_accn": a["target_accn"],
                    "target_shortName": a["target_shortName"],
                    "amendment_count": len(a["amendments"]),
                    "is_full_repeal": a["parsed_exitus"]["is_full_repeal"],
                    "snapshot_status": a["snapshot_status"],
                }
                for a in bill["amending_sections"]
            ],
        },
        "entry_schedule": schedule,
        "counts": {
            "internal_issues": len(internal_issues),
            "internal_issues_non_drift": sum(1 for x in internal_issues if x.get("severity") != "INFO_POST_LBK_DRIFT"),
            "internal_issues_post_lbk_drift": sum(1 for x in internal_issues if x.get("severity") == "INFO_POST_LBK_DRIFT"),
            "typo_issues": len(typo_issues),
            "target_checks_total": len(target_checks),
            "target_issues_high": sum(1 for x in target_issues if x["severity"] == "HIGH"),
            "target_issues_likely_defect_despite_drift": sum(1 for x in target_issues if x["severity"] == "MEDIUM_LIKELY_DEFECT_DESPITE_DRIFT"),
            "target_issues_post_lbk_drift": sum(1 for x in target_issues if x["severity"] == "INFO_POST_LBK_DRIFT"),
            "target_unresolved_laws": sum(1 for x in target_issues if x.get("kind") == "UNRESOLVED_TARGET_LAW"),
            "blast_radius_entries": len(blast_radius_entries),
            "blast_radius_unique_docs": len(total_unique_blast_docs),
            "blast_radius_unique_bekh": len(total_unique_blast_bekh),
            "blast_radius_high_or_critical": sum(1 for x in blast_radius_entries if x["severity"].startswith(("CRITICAL", "HIGH"))),
            "blast_radius_handled_in_bill": sum(1 for x in blast_radius_entries if x["severity"] == "INFO_HANDLED_IN_BILL"),
            "intra_statute_shift_alerts": len(intra_statute_shift_alerts),
            "timeline_issues": len(timeline_issues),
        },
        "internal_issues": internal_issues,
        "typo_issues": typo_issues,
        "target_issues": target_issues,
        "blast_radius": sorted(
            blast_radius_entries,
            key=lambda x: (
                {
                    "CRITICAL_ACT_REPEAL": 0,
                    "HIGH_PARA_REPEAL": 1,
                    "HIGH_STK_SHIFT": 2,
                    "HIGH_STK_REPEAL": 3,
                    "MEDIUM_PARA_MODIFIED": 4,
                    "INFO_HANDLED_IN_BILL": 5,
                }.get(x["severity"], 9),
                -x["affected_doc_count"],
            ),
        ),
        "intra_statute_shift_alerts": intra_statute_shift_alerts,
        "timeline_issues": timeline_issues,
    }


_RAW_XML_CACHE: dict[Path, ET.Element] = {}
_PARA_TEXT_CACHE: dict[tuple[str, str], str] = {}


def _get_para_text_from_xml(accn: str, para_key: str) -> str:
    """Read-only lookup of a paragraph's full text in data/xml_cache/<accn>.xml (cached)."""
    cache_key = (accn, para_key)
    if cache_key in _PARA_TEXT_CACHE:
        return _PARA_TEXT_CACHE[cache_key]
    xml_path = ROOT / "data" / "xml_cache" / f"{accn}.xml"
    if not xml_path.exists():
        _PARA_TEXT_CACHE[cache_key] = ""
        return ""
    root = _RAW_XML_CACHE.get(xml_path)
    if root is None:
        try:
            root = ET.fromstring(xml_path.read_bytes())
        except Exception:
            _PARA_TEXT_CACHE[cache_key] = ""
            return ""
        _RAW_XML_CACHE[xml_path] = root
    di = root.find("DokumentIndhold")
    if di is None:
        _PARA_TEXT_CACHE[cache_key] = ""
        return ""
    parent_map = {c: p for p in di.iter() for c in p}
    excluded = {"Ikraft", "Bilag", "AendringNyTekst", "Aendring", "Nota"}
    for par in di.findall(".//Paragraf"):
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
        if para_key in expand_para_header(exp_txt):
            txt = norm_ws(text_without_nota(par))
            _PARA_TEXT_CACHE[cache_key] = txt
            return txt
    _PARA_TEXT_CACHE[cache_key] = ""
    return ""


def _reconstruct_fragment_context(defn: str, target_para_text: str) -> list[tuple[str, int, int]]:
    """
    For fragment edits inside AendringDefinition (e.g. `ændres »old« til: »new«` or
    `indsættes efter »anchor«: »new«`), reconstruct a ±160 char window from the target
    statute's XML so inherited external-law context (prefix/postfix) is preserved!
    Returns list of (reconstructed_text, inserted_span_start, inserted_span_end).
    """
    out: list[tuple[str, int, int]] = []
    consumed_spans: list[tuple[int, int]] = []

    # 1. Explicit replacement: `ændres »old« til: »new«`
    for m in re.finditer(r"ændres\s+»([^«]+)«\s+til\s*:\s*»([^«]*)«", defn, re.I):
        consumed_spans.append((m.start(), m.end()))
        old_s, new_s = m.group(1), m.group(2)
        if not new_s:
            continue
        if target_para_text and old_s in target_para_text:
            pos = target_para_text.find(old_s)
            pre = target_para_text[max(0, pos - 160) : pos]
            post = target_para_text[pos + len(old_s) : pos + len(old_s) + 160]
            ctx = pre + new_s + post
            out.append((ctx, len(pre), len(pre) + len(new_s)))
        else:
            out.append((new_s, 0, len(new_s)))

    # 2. Anchored insertion: `indsættes efter/før »anchor«: »new«`
    for m in re.finditer(r"indsættes\s+(efter|før)\s+»([^«]+)«\s*:\s*»([^«]*)«", defn, re.I):
        consumed_spans.append((m.start(), m.end()))
        side, anchor, new_s = m.group(1).lower(), m.group(2), m.group(3)
        if not new_s:
            continue
        if target_para_text and anchor in target_para_text:
            pos = target_para_text.find(anchor)
            if side == "efter":
                pre = target_para_text[max(0, pos - 160) : pos + len(anchor)] + " "
                post = target_para_text[pos + len(anchor) : pos + len(anchor) + 160]
            else:
                pre = target_para_text[max(0, pos - 160) : pos]
                post = " " + target_para_text[pos : pos + len(anchor) + 160]
            ctx = pre + new_s + post
            out.append((ctx, len(pre), len(pre) + len(new_s)))
        else:
            out.append((new_s, 0, len(new_s)))

    # 3. Any remaining `til: »new«` or `indsættes: »new«` not already handled
    for m in re.finditer(r"(?:til|indsættes)\s*:\s*»([^«]*)«", defn, re.I):
        if any(a <= m.start() < b for a, b in consumed_spans):
            continue
        new_s = m.group(1)
        if new_s:
            out.append((new_s, 0, len(new_s)))
    return out


def _split_penal_leds(txt: str) -> list[tuple[int, str]]:
    """Split a Danish penal clause into 1-based `led` segments while ignoring 'bøde eller fængsel'."""
    masked = re.sub(
        r"\b(?:bøde|fængsel)\s+eller\s+(?:med\s+)?(?:fængsel|hæfte|bøde)\b",
        lambda m: " " * len(m.group(0)),
        txt,
        flags=re.I,
    )
    split_points = [0]
    for m in re.finditer(
        r";\s*|(?:,\s*eller\s+|\s+eller\s+(?!stk\.|nr\.|litra|pkt\.|punktum|led|en\s+højere|\d+\b))",
        masked,
        re.I,
    ):
        # Do not split inside "stk. 1 eller 2" (already guarded by \d+)
        split_points.append(m.end())
    split_points.append(len(txt))
    segs: list[tuple[int, str]] = []
    for idx in range(len(split_points) - 1):
        seg = norm_ws(txt[split_points[idx] : split_points[idx + 1]])
        if seg:
            segs.append((len(segs) + 1, seg))
    return segs or [(1, txt)]


def parse_savings_and_transitional_clauses(bill: dict, corpus: CorpusIndex) -> dict[str, Any]:
    """
    Extract explicit savings clauses (`Regler udstedt i medfør af ... forbliver i kraft`) and
    transitional sunset clauses (`... finder fortsat anvendelse til og med ...`) from Ikraft sections.
    """
    saved_by_act: dict[str, list[dict]] = defaultdict(list)
    transitional_by_para: dict[tuple[str, str, int], list[dict]] = defaultdict(list)

    re_lbk_inline = re.compile(
        r"jf\.\s*(lovbekendtgørelse|lov)\s+nr\.\s*(\d+)\s+af\s+\d{1,2}\.\s*[a-zæøå]+\s+(\d{4})",
        re.I,
    )

    def _resolve_with_nearby_lbk(ext_phrase: str, clause_text: str, span_end: int) -> str | None:
        hint = None
        m_h = re_lbk_inline.search(clause_text[span_end : span_end + 160])
        if m_h:
            kind = "LBK" if m_h.group(1).lower().startswith("lovbekendtgørelse") else "LOV"
            hint = (kind, int(m_h.group(2)), int(m_h.group(3)))
        accn, _ = corpus.resolve_law(ext_phrase, lbk_hint=hint)
        return accn

    for ikr in bill["ikraft_sections"]:
        for s in ikr["stks"]:
            txt = s["text"]
            site = s["site"]

            # Pattern A: Savings clauses ("Regler udstedt i medfør af ... forbliver i kraft")
            m_sv = re.search(r"Regler\s+udstedt\s+i\s+medfør\s+af\s+(.+?)\s+forbliver\s+i\s+kraft\b", txt, re.I)
            if m_sv:
                cl = m_sv.group(1)
                paras_by_accn: dict[str, set[tuple[str, int]]] = defaultdict(set)
                for c in extract_scoped_citations(cl):
                    if c["scope"] == "external" and c["ext_phrase"]:
                        accn = _resolve_with_nearby_lbk(c["ext_phrase"], cl, c["span"][1])
                        if accn:
                            paras_by_accn[accn].add((c["targetPara"], c["targetStk"]))
                for accn, pset in paras_by_accn.items():
                    saved_by_act[accn].append({
                        "site": site,
                        "paras": pset,
                        "snippet": txt[:240],
                    })

            # Pattern B: Transitional sunset ("... finder fortsat anvendelse til og med <DATE>")
            m_tr = re.search(
                r"(.+?)\s+finder\s+fortsat\s+anvendelse\s+til\s+og\s+med\s+(den\s+\d{1,2}\.\s*[a-zæøå]+\s+\d{4})",
                txt,
                re.I,
            )
            if m_tr:
                cl = m_tr.group(1)
                until_dt = parse_da_date(m_tr.group(2)) or m_tr.group(2)
                for c in extract_scoped_citations(cl):
                    if c["scope"] == "external" and c["ext_phrase"]:
                        accn = _resolve_with_nearby_lbk(c["ext_phrase"], cl, c["span"][1])
                        if accn:
                            rec = {"site": site, "until": until_dt, "snippet": txt[:240]}
                            transitional_by_para[(accn, c["targetPara"], c["targetStk"])].append(rec)

    return {
        "saved_by_act": dict(saved_by_act),
        "transitional_by_para": dict(transitional_by_para),
    }


def _check_inconsistent_act_dates(bill: dict) -> list[dict]:
    """Detect when the same `(lov/lovbekendtgørelse, nr., year)` is cited with conflicting dates inside one bill."""
    # key: (kind_lower, nr_int, year_int) -> {iso_date: [(site, section, raw_match, snippet), ...]}
    by_act: dict[tuple[str, int, int], dict[str, list[tuple[str, str, str, str]]]] = defaultdict(lambda: defaultdict(list))

    def _scan(text: str, site: str, section: str) -> None:
        if "nr." not in text.lower():
            return
        for m in RE_ACT_DATE_MENTION.finditer(text):
            kind = m.group(1).lower()
            nr_i = int(m.group(2))
            yr_i = int(m.group(4))
            iso_dt = parse_da_date(m.group(3))
            if not iso_dt:
                continue
            snip = text[max(0, m.start() - 35) : min(len(text), m.end() + 45)]
            by_act[(kind, nr_i, yr_i)][iso_dt].append((site, section, m.group(0), snip))

    for asec in bill["amending_sections"]:
        bsec = f"§ {asec['bill_section']}"
        _scan(asec["exitus"], f"{bsec} (Exitus)", bsec)
        for am in asec["amendments"]:
            _scan(am["definition"], f"{bsec}, nr. {am['nr']} (def)", bsec)
            if am["new_text"]:
                _scan(am["new_text"], f"{bsec}, nr. {am['nr']} (new_text)", bsec)
    for ikr in bill["ikraft_sections"]:
        if ikr["kind"] == "StandaloneIkraftParagraf":
            continue
        bsec = f"Ikraft § {ikr['bill_section']}"
        for s in ikr["stks"]:
            _scan(s["text"], s["site"], bsec)
    for s in bill["standalone_stks"]:
        _scan(s["text"], s["site"], "Standalone Act")

    findings: list[dict] = []
    for (kind, nr_i, yr_i), dts in by_act.items():
        if len(dts) < 2:
            continue
        sorted_dts = sorted(dts.items(), key=lambda kv: (-len(kv[1]), kv[0]))
        maj_dt, maj_hits = sorted_dts[0]
        # Flag every minority date (or all conflicting dates if tied)
        for dt_val, hits in sorted_dts[1:]:
            for site, sec, raw_m, snip in hits:
                findings.append({
                    "kind": "INCONSISTENT_ACT_DATE",
                    "severity": "HIGH",
                    "site": site,
                    "section": sec,
                    "match": raw_m,
                    "conflicting_dates": {d: len(v) for d, v in sorted_dts},
                    "snippet": snip,
                    "message": (
                        f"Inconsistent promulgation date for {kind} nr. {nr_i}/{yr_i}: "
                        f"'{raw_m}' ({dt_val}, {len(hits)}x) conflicts with {maj_dt} ({len(maj_hits)}x in this bill)."
                    ),
                })
    return findings


def _scan_same_para_stk_refs(
    xml_path: Path, para_key: str, old_lo: int, old_hi: int
) -> list[tuple[int, int, str]]:
    """
    Read-only scan of a shifted paragraph in data/xml_cache/<accn>.xml for bare intra-paragraph
    `stk. N` references falling in [old_lo .. old_hi].
    Returns [(src_stk_num, cited_stk_num, snippet), ...].
    """
    root = _RAW_XML_CACHE.get(xml_path)
    if root is None:
        try:
            root = ET.fromstring(xml_path.read_bytes())
        except Exception:
            return []
        _RAW_XML_CACHE[xml_path] = root

    di = root.find("DokumentIndhold")
    if di is None:
        return []
    parent_map = {c: p for p in di.iter() for c in p}
    excluded = {"Ikraft", "Bilag", "AendringNyTekst", "Aendring", "Nota"}

    target_par = None
    for par in di.findall(".//Paragraf"):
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
        if para_key in expand_para_header(exp_txt):
            target_par = par
            break

    if target_par is None:
        return []

    hits: list[tuple[int, int, str]] = []
    re_bare_stk = re.compile(
        rf"\bstk\.\s*{STK_ITEM}(?:(?:\s*,\s*(?:stk\.\s*)?|\s+(?:og|eller)\s+(?:stk\.\s*)?){STK_ITEM})*",
        re.I,
    )
    for idx, stk_el in enumerate(target_par.findall("Stk"), 1):
        se = stk_el.find("Explicatus")
        se_txt = norm_ws("".join(se.itertext())) if se is not None else ""
        if idx == 1 and not se_txt:
            sn = 1
        else:
            m_s = RE_STK_EXP.match(se_txt)
            sn = int(m_s.group(1)) if m_s else idx
        parts = []
        for ch in stk_el:
            if ch.tag in ("Explicatus", "Nota"):
                continue
            parts.append(text_without_nota(ch))
        if stk_el.text and stk_el.text.strip():
            parts.insert(0, stk_el.text)
        body = norm_ws(" ".join(parts))
        # Mask out § citation groups so we only inspect BARE intra-paragraph stk. references!
        cit_spans = [(m.start(), m.end()) for m in RE_CIT_GROUP.finditer(body)] if "§" in body else []
        for sm in re_bare_stk.finditer(body):
            if any(a <= sm.start() < b for a, b in cit_spans):
                continue
            # Also exclude "i stk. N i <other law>"
            post = body[sm.end() : sm.end() + 50]
            if re.match(r"^\s*,?\s*i\s+(?:lov\s+om|bekendtgørelse|[a-zæøå]+loven)", post, re.I):
                continue
            snip = body[max(0, sm.start() - 40) : min(len(body), sm.end() + 50)]
            for ref_s in parse_stk_block(sm.group(0)):
                if old_lo <= ref_s <= old_hi:
                    hits.append((sn, ref_s, snip))
    return hits


def _format_citer_samples(
    citers: list[dict],
    limit: int = 15,
    bill_amended_docs: set[str] | None = None,
    bill_amended_doc_paras: set[tuple[str, str]] | None = None,
) -> list[dict]:
    # Deduplicate by (accn, site) while prioritizing BEKH, LBKH, LOVH
    seen = set()
    uniq = []
    for c in sorted(citers, key=lambda x: (x["docType"] != "BEKH", x["docType"], x["accn"], x["site"])):
        k = (c["accn"], c["site"], c["targetStk"])
        if k in seen:
            continue
        seen.add(k)
        m_sp = re.match(r"^§\s*(\d+(?:\s*[a-z])?)", c["site"])
        c_para = m_sp.group(1) if m_sp else ""
        updated_same_bill = bool(
            bill_amended_doc_paras and (c["accn"], c_para) in bill_amended_doc_paras
        )
        uniq.append({
            "accn": c["accn"],
            "docType": c["docType"],
            "shortName": c["shortName"],
            "title": c["title"][:120],
            "ressort": c["ressort"],
            "site": c["site"],
            "targetStk": c["targetStk"],
            "updated_in_same_bill": updated_same_bill,
            "snippet": c["snippet"][:160],
        })
        if len(uniq) >= limit:
            break
    return uniq


# ---------------------------------------------------------------------------
# CLI Entrypoint
# ---------------------------------------------------------------------------

def main() -> None:
    ap = argparse.ArgumentParser(description="Pre-promulgation Danish bill (LSF) linter against 10,142-instrument corpus.")
    ap.add_argument("inputs", nargs="+", type=Path, help="LSF XML file(s) or directory containing bills_cache/manifest.json")
    ap.add_argument("--corpus", type=Path, default=DEFAULT_CORPUS, help="Path to data/parsed_tier2.json")
    ap.add_argument("--json-out", type=Path, default=None, help="Write full structured JSON report to this path")
    args = ap.parse_args()

    xml_files: list[Path] = []
    for inp in args.inputs:
        if inp.is_dir():
            man = inp / "manifest.json"
            if man.exists():
                m = json.loads(man.read_text(encoding="utf-8"))
                for b in m.get("bills", []):
                    xml_files.append(inp / b["filename"])
            else:
                xml_files.extend(sorted(inp.glob("*.xml")))
        else:
            xml_files.append(inp)

    print(f"[lsf_linter] Loading corpus from {args.corpus} ...", file=sys.stderr)
    corpus = CorpusIndex(args.corpus)
    print(f"[lsf_linter] Loaded {len(corpus.docs):,} in-force instruments.", file=sys.stderr)

    results = []
    for xf in xml_files:
        res = lint_bill(xf, corpus)
        results.append(res)
        c = res["counts"]
        m = res["meta"]
        print(
            f"  {m['bill_nr']:6s} ({m['accn']}) | amends={res['structure_summary']['total_amendments']:3d} "
            f"| int={c['internal_issues_non_drift']:2d} (+{c['internal_issues_post_lbk_drift']:2d} drift) typo={c['typo_issues']:2d} "
            f"tgt_hi={c['target_issues_high']:2d} tgt_likely={c['target_issues_likely_defect_despite_drift']:2d} tgt_drift={c['target_issues_post_lbk_drift']:2d} "
            f"| blast_docs={c['blast_radius_unique_docs']:4d} (BEKH={c['blast_radius_unique_bekh']:3d}, hi/crit={c['blast_radius_high_or_critical']:2d}) "
            f"| intra_sh={c['intra_statute_shift_alerts']:2d} | time={c['timeline_issues']:2d}"
        )

    out_payload = {
        "generated_utc": datetime.now(timezone.utc).isoformat(),
        "corpus_path": (
            args.corpus.resolve().relative_to(common.REPO_ROOT).as_posix()
            if args.corpus.resolve().is_relative_to(common.REPO_ROOT)
            else str(args.corpus)
        ),
        "corpus_documents": len(corpus.docs),
        "bills_linted": len(results),
        "bills": results,
    }
    if args.json_out:
        args.json_out.write_text(json.dumps(out_payload, ensure_ascii=False, indent=2), encoding="utf-8")
        print(f"[lsf_linter] Wrote JSON results -> {args.json_out}", file=sys.stderr)


if __name__ == "__main__":
    main()
