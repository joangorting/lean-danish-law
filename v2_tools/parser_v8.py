#!/usr/bin/env python3
"""
Parser v8.3 — Deterministic Danish Lex Dania XML (+ pre-2008 HTML fallback)
structural parser and legal cross-reference extractor for lean-danish-law.

Strictly syntactic and 100% blind to target paragraph tables:
  - Layer 1: Official XML <Meta> metadata & <Ref_Accn> document relations, plus
    official structural elements (Paragraf, Stk, status) and explicit metadata
    flags for staged entry-into-force notes ("ikke indarbejdet i denne
    lovbekendtgørelse") and omitted consolidations ("(Udelades)").
  - Layer 2: Deterministic paragraph & stk citation extraction (internal and
    unambiguously resolved external references), with syntactic upgrades over
    v7.1 for:
      1. BEKH/ANDH delegation-order & parent-act syntactic context
      2. Multi-law single-sentence attribution (prefix+postfix splits, double
         conjunctions, verb-barriered anaphora, sentence breaks before "§")
      3. Faroe Islands / Greenland territorial short-name disambiguation
      4. Missing-space XML typos ("i§", "jf.§", " , stk.", "§ 60 stk. 1"),
         Finanslov account codes ("§ 29.25.22"), compound nouns ("§ 110-boformer"),
         "sølovens" 2-letter stems, and interleaved stk./nr./pkt./litra chains
      5. Explicit staged-entry note and (Udelades) metadata flags.
"""
from __future__ import annotations

import argparse
import html as html_lib
import json
import re
import xml.etree.ElementTree as ET
from collections import Counter, defaultdict
from pathlib import Path

HERE = Path(__file__).resolve().parent
# Locate repository root cleanly without writing outside HERE by default
ROOT = HERE
for _cand in (HERE, HERE.parent, HERE.parent.parent, HERE.parent.parent.parent):
    if (_cand / "data" / "xml_cache").exists():
        ROOT = _cand
        break

DATA_DIR = ROOT / "data"
XML_DIR = DATA_DIR / "xml_cache"
HTML_FALLBACK_DIR = DATA_DIR / "html_fallback"
MANIFEST_PATH = (
    DATA_DIR / "manifest_tier2.json"
    if (DATA_DIR / "manifest_tier2.json").exists()
    else DATA_DIR / "manifest.json"
)
DEFAULT_OUT_PATH = HERE / "parsed_v8.json"

PARSER_VERSION = "v8.3"

# ---------------------------------------------------------------------------
# Paragraph / Stk normalization helpers
# ---------------------------------------------------------------------------

DK_ALPHA = "abcdefghijklmnopqrstuvwxyzæøå"
RE_WS = re.compile(r"\s+")
RE_PARA_SINGLE = re.compile(r"^§§?\s*(\d+)\s*([a-zæøå]{1,2})?(?:\s*[\.,:;])?$", re.I)
RE_PARA_RANGE = re.compile(
    r"^§§?\s*(\d+)\s*([a-zæøå])?\s*[-–—]\s*(\d+)\s*([a-zæøå])?(?:\s*[\.,:;])?$", re.I
)
RE_PARA_PAIR = re.compile(
    r"^§§?\s*(\d+)\s*([a-zæøå]{1,2})?\s+og\s+(?:§\s*)?(\d+)\s*([a-zæøå]{1,2})?(?:\s*[\.,:;])?$", re.I
)
RE_STK_EXP = re.compile(r"^Stk\.\s*(\d+)(?:\s*[-–—]\s*(\d+))?\.?$", re.I)
RE_REPEALED_TEXT = re.compile(
    r"^(?:Stk\.\s*\d+(?:\s*[-–—]\s*\d+)?\.?\s*)?\((?:Ophævet|Udeladt|Bortfaldet)\)\.?$",
    re.I,
)
RE_UDELADES_ONLY = re.compile(
    r"^(?:Stk\.\s*\d+(?:\s*[-–—]\s*\d+)?\.?\s*)?\(Udelades\)\.?$",
    re.I,
)
RE_UDELADES_NOTICE = re.compile(
    r"^Bestemmelse(?:r)?\s+om\s+[^.]{0,80}\(Udelades\)\.?$",
    re.I,
)
RE_UDELADES_INLINE_STKS = re.compile(
    r"\bStk\.\s*(\d+)(?:\s*[-–—]\s*(\d+))?\.?\s*\(Udelades\)",
    re.I,
)

# Staged entry-into-force introductory note detector (LBKH <Indledning>)
RE_STAGED_ENTRY_NOTE = re.compile(
    r"(?:er\s+)?ikke\s+(?:er\s+)?indarbejdet\s+i\s+(?:denne\s+lovbekendtgørelse|lovbekendtgørelsen)",
    re.I,
)

RE_INVISIBLE = re.compile(r"[\u200b\u200c\u200d\ufeff\u00ad]")
# Missing-space XML typos like "i§ 17", "jf.§ 4", "lovens§ 5"
RE_MISSING_SPACE_BEFORE_PAR = re.compile(r"(?<=[A-Za-zÆØÅæøå.,;:])(?=§)")


def norm_ws(s: str) -> str:
    s = RE_INVISIBLE.sub("", s)
    return RE_WS.sub(" ", s.replace("\xa0", " ")).strip()


def norm_citation_text(s: str) -> str:
    """Normalize invisible chars and missing spaces before § (e.g. 'i§' -> 'i §')."""
    s = RE_INVISIBLE.sub("", s)
    s = RE_MISSING_SPACE_BEFORE_PAR.sub(" ", s)
    return s


def norm_para_key(num: str, letter: str | None = None) -> str:
    n = str(int(num))
    if letter:
        return f"{n} {letter.lower()}"
    return n


def expand_para_header(exp_text: str) -> list[str]:
    """Expand a Paragraf Explicatus like '§ 14 a.', '§ 12 aa.', or '§§ 1-2 æ.' into normalized keys.

    Uses strict grammar and explicit Danish alphabet ordering (`abcdefghijklmnopqrstuvwxyzæøå`).
    Unsupported/malformed identifiers return `[]` rather than silently truncating to another key.
    """
    s = norm_ws(exp_text).rstrip(".,:;")
    m = RE_PARA_SINGLE.match(s)
    if m:
        return [norm_para_key(m.group(1), m.group(2))]

    m = RE_PARA_PAIR.match(s)
    if m:
        return [
            norm_para_key(m.group(1), m.group(2)),
            norm_para_key(m.group(3), m.group(4)),
        ]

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
                i1 = 0
            else:
                i1 = DK_ALPHA.index(l1)
            i2 = DK_ALPHA.index(l2)
            if i1 > i2:
                return []
            for ch in DK_ALPHA[i1 : i2 + 1]:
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
                i2 = DK_ALPHA.index(l2)
                for ch in DK_ALPHA[: i2 + 1]:
                    keys.append(f"{n2} {ch}")
            return keys
        else:
            return []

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


def strip_guillemets(text: str) -> str:
    """Remove quoted legislative amendment text enclosed in Danish guillemets »...«."""
    out = []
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


def is_repealed_body(text: str) -> bool:
    t = norm_ws(text)
    if not t:
        return False
    if RE_REPEALED_TEXT.match(t):
        return True
    tl = t.lower()
    if tl in ("(ophævet)", "(ophævet).", "(udeladt)", "(udeladt).", "(bortfaldet)", "(bortfaldet)."):
        return True
    return False


def is_udelades_body(text: str) -> bool:
    t = norm_ws(text)
    return bool(t and (RE_UDELADES_ONLY.match(t) or RE_UDELADES_NOTICE.match(t)))


def extract_inline_udelades_stks(text: str) -> list[int]:
    """Extract stk numbers from inline swallowed '(Udelades)' notices like 'Stk. 2-4. (Udelades)'."""
    t = norm_ws(text)
    out: list[int] = []
    for m in RE_UDELADES_INLINE_STKS.finditer(t):
        s1 = int(m.group(1))
        s2 = int(m.group(2)) if m.group(2) else s1
        out.extend(range(s1, min(s2, s1 + 50) + 1))
    return out


def detect_staged_entry_note(indledning_text: str) -> tuple[bool, str]:
    """Detect official consolidation notes disclosing enacted amendments not yet incorporated."""
    if not indledning_text:
        return False, ""
    m = RE_STAGED_ENTRY_NOTE.search(indledning_text)
    if not m:
        return False, ""
    # Extract surrounding sentence cleanly (do not stop on date periods like "20. juni")
    breaks = list(re.finditer(r"(?<!\bnr)(?<!\bjf)(?<!\bjfr)\.\s+(?=[A-ZÆØÅ])", indledning_text[: m.start()]))
    start = breaks[-1].end() if breaks else 0
    m_end = re.search(r"(?<!\bnr)(?<!\bjf)(?<!\bjfr)\.\s+(?=[A-ZÆØÅ])", indledning_text[m.end() :])
    end = (m.end() + m_end.start() + 1) if m_end else len(indledning_text)
    return True, indledning_text[start:end].strip()[:360]


def detect_territory(title: str, popular_title: str = "", indledning: str = "") -> str:
    """Syntactically classify document territory as 'FO', 'GL', or 'DK'."""
    t = f"{title} {popular_title}".lower()
    if re.search(r"\b(?:for|på|i)\s+færøerne\b|\bfærøernes\b|\bfærøsk", t):
        return "FO"
    if re.search(r"\b(?:for|i)\s+grønland\b|\bgrønlands\b|\bgrønlandsk", t):
        return "GL"
    indl_l = (indledning or "").lower()
    if re.search(r"sat\s+i\s+kraft\s+for\s+færøerne|anordning\s+nr\.\s*\d+[^.]{0,80}for\s+færøerne", indl_l):
        return "FO"
    if re.search(r"sat\s+i\s+kraft\s+for\s+grønland|anordning\s+nr\.\s*\d+[^.]{0,80}for\s+grønland", indl_l):
        return "GL"
    return "DK"


# ---------------------------------------------------------------------------
# Layer 1 + Body parsing: Lex Dania XML & Pre-2008 HTML fallback
# ---------------------------------------------------------------------------

def parse_meta_refs(root: ET.Element) -> list[dict]:
    meta = root.find("Meta")
    if meta is None:
        return []
    ref_texts: dict[str, str] = {}
    for el in meta.findall("Ref_Text"):
        rid = el.attrib.get("REFid", "")
        if rid and el.text:
            ref_texts[rid] = norm_ws(el.text)
    refs: list[dict] = []
    seen = set()
    for el in meta.findall("Ref_Accn"):
        rid = el.attrib.get("REFid", "")
        accn = (el.text or "").strip()
        if accn and (rid, accn) not in seen:
            seen.add((rid, accn))
            refs.append({
                "refId": rid or "ref",
                "targetAccn": accn,
                "refText": ref_texts.get(rid, ""),
            })
    return refs


def parse_xml_body(root: ET.Element) -> tuple[dict[str, dict], list[dict], list[str]]:
    body = root.find("DokumentIndhold")
    if body is None:
        return {}, [], ["no_dokumentindhold"]

    parent_map = {c: p for p in body.iter() for c in p}
    excluded_ancestors = {"Ikraft", "Bilag", "AendringNyTekst", "Aendring", "Nota"}

    paras: dict[str, dict] = {}
    stk_texts: list[dict] = []
    anomalies: list[str] = []

    for par in body.findall(".//Paragraf"):
        cur = par
        skip = False
        while cur in parent_map:
            cur = parent_map[cur]
            if cur.tag in excluded_ancestors:
                skip = True
                break
        if skip:
            continue

        exp = par.find("Explicatus")
        exp_txt = norm_ws("".join(exp.itertext())) if exp is not None else ""
        keys = expand_para_header(exp_txt)
        if not keys:
            anomalies.append(f"unparsed_para_header:{exp_txt[:40]}")
            continue

        stks = par.findall("Stk")
        if not stks:
            raw_txt = norm_ws(text_without_nota(par))
            body_txt = raw_txt[len(exp_txt):].strip() if raw_txt.startswith(exp_txt) else raw_txt
            rep = is_repealed_body(body_txt)
            udel = is_udelades_body(body_txt)
            for k in keys:
                entry = {
                    "status": "repealed" if rep else "active",
                    "maxStk": 0 if rep else 1,
                    "repealedStks": [],
                }
                if udel:
                    entry["udelades"] = True
                paras[k] = entry
            if not rep and body_txt:
                stk_texts.append({"para": keys[0], "stk": 1, "site": f"§ {keys[0]}", "text": body_txt})
            continue

        max_stk = 0
        repealed_stks: list[int] = []
        udelades_stks: list[int] = []
        active_stks_content: list[tuple[int, str]] = []
        all_repealed = True

        for idx, stk in enumerate(stks):
            se = stk.find("Explicatus")
            se_txt = norm_ws("".join(se.itertext())) if se is not None else ""
            if se_txt.startswith("»"):
                continue

            if idx == 0 and not se_txt:
                stk_nums = [1]
            else:
                m_stk = RE_STK_EXP.match(se_txt)
                if m_stk:
                    s1 = int(m_stk.group(1))
                    s2 = int(m_stk.group(2)) if m_stk.group(2) else s1
                    stk_nums = list(range(s1, min(s2, s1 + 50) + 1))
                else:
                    stk_nums = [max_stk + 1]

            parts = []
            for ch in stk:
                if ch.tag in ("Explicatus", "Nota"):
                    continue
                parts.append(text_without_nota(ch))
            if stk.text and stk.text.strip():
                parts.insert(0, stk.text)
            st_txt = norm_ws(" ".join(parts))

            for sn in stk_nums:
                if sn > max_stk:
                    max_stk = sn

            if is_repealed_body(st_txt):
                for sn in stk_nums:
                    repealed_stks.append(sn)
            else:
                all_repealed = False
                if is_udelades_body(st_txt):
                    for sn in stk_nums:
                        udelades_stks.append(sn)
                else:
                    inline_udel = extract_inline_udelades_stks(st_txt)
                    if inline_udel:
                        udelades_stks.extend(inline_udel)
                active_stks_content.append((stk_nums[0], st_txt))

        if all_repealed:
            for k in keys:
                paras[k] = {"status": "repealed", "maxStk": 0, "repealedStks": []}
        else:
            rep_sorted = sorted(set(repealed_stks))
            udel_sorted = sorted(set(udelades_stks))
            for k in keys:
                if k in paras:
                    anomalies.append(f"duplicate_para:{k}")
                entry = {
                    "status": "active",
                    "maxStk": max(max_stk, 1),
                    "repealedStks": rep_sorted,
                }
                if udel_sorted:
                    entry["udelades"] = True
                    entry["udeladesStks"] = udel_sorted
                paras[k] = entry
            for sn, st_txt in active_stks_content:
                site = f"§ {keys[0]}" if max_stk <= 1 else f"§ {keys[0]}, stk. {sn}"
                stk_texts.append({"para": keys[0], "stk": sn, "site": site, "text": st_txt})

    for apar in body.findall(".//AendringCentreretParagraf"):
        cur = apar
        skip = False
        while cur in parent_map:
            cur = parent_map[cur]
            if cur.tag in excluded_ancestors:
                skip = True
                break
        if skip:
            continue
        exp = apar.find("Explicatus")
        exp_txt = norm_ws("".join(exp.itertext())) if exp is not None else ""
        keys = expand_para_header(exp_txt)
        for k in keys:
            if k not in paras:
                paras[k] = {"status": "active", "maxStk": 1, "repealedStks": []}

    return paras, stk_texts, anomalies


def parse_html_fallback(fb_path: Path) -> tuple[dict[str, dict], list[dict], list[str], str]:
    data = json.loads(fb_path.read_text(encoding="utf-8"))
    if isinstance(data, list) and data:
        data = data[0]
    raw_html = data.get("documentHtml", "") or ""
    if not raw_html:
        return {}, [], ["empty_html"], "stub_no_text"

    low_head = raw_html[:1200].lower()
    if (
        "ikke indlagt i retsinformation.dk" in low_head
        or "ikke tilgængeligt på retsinformation.dk" in low_head
    ):
        return {}, [], ["official_stub_no_text"], "stub_no_text"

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
        r'Lov nr\.\s*\d+\s+af\s+[^<]{5,80}indeholder følgende ikrafttrædelses',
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
        return {}, [], ["no_html_paragraphs"], "html_unparsed"

    paras: dict[str, dict] = {}
    stk_texts: list[dict] = []
    anomalies: list[str] = []

    for i, m in enumerate(matches):
        header = norm_ws(html_lib.unescape(m.group(1)))
        keys = expand_para_header(header)
        if not keys:
            continue
        start = m.end()
        end = matches[i + 1].start() if i + 1 < len(matches) else len(content)
        seg_html = content[start:end]
        seg_txt = re.sub(r"<(br|p|/p|div|/div|li|/li)[^>]*>", "\n", seg_html, flags=re.I)
        seg_txt = re.sub(r"<[^>]+>", " ", seg_txt)
        seg_txt = html_lib.unescape(seg_txt).replace("\xa0", " ")

        for m_rep in re.finditer(
            r"(?:^|\n)\s*(§§?\s*\d+(?:\s*[a-z])?(?:\s*(?:[-–—]|og)\s*(?:§\s*)?\d+(?:\s*[a-z])?)?)\s*\.?\s*\((?:Ophævet|Udeladt)\)\.?",
            seg_txt,
            re.I,
        ):
            for rk in expand_para_header(m_rep.group(1)):
                if rk not in paras:
                    paras[rk] = {"status": "repealed", "maxStk": 0, "repealedStks": []}
        seg_txt = re.sub(
            r"(?:^|\n)\s*§§?\s*\d+(?:\s*[a-z])?(?:\s*(?:[-–—]|og)\s*(?:§\s*)?\d+(?:\s*[a-z])?)?\s*\.?\s*\((?:Ophævet|Udeladt)\)\.?",
            "",
            seg_txt,
            flags=re.I,
        )

        stk_split = re.split(r"(?=(?:^|\n)\s*Stk\.\s*\d+(?:\s*[-–—]\s*\d+)?\.)", seg_txt)
        max_stk = 0
        repealed_stks: list[int] = []
        udelades_stks: list[int] = []
        active_chunks: list[tuple[int, str]] = []
        all_repealed = True

        for chunk in stk_split:
            c = norm_ws(chunk)
            if not c:
                continue
            m_st = re.match(r"^Stk\.\s*(\d+)(?:\s*[-–—]\s*(\d+))?\.?\s*(.*)$", c, re.I)
            if m_st:
                s1 = int(m_st.group(1))
                s2 = int(m_st.group(2)) if m_st.group(2) else s1
                stk_nums = list(range(s1, min(s2, s1 + 50) + 1))
                body_c = m_st.group(3).strip()
            else:
                stk_nums = [1 if max_stk == 0 else max_stk + 1]
                body_c = c

            for sn in stk_nums:
                if sn > max_stk:
                    max_stk = sn

            if is_repealed_body(body_c):
                repealed_stks.extend(stk_nums)
            else:
                all_repealed = False
                if is_udelades_body(body_c):
                    udelades_stks.extend(stk_nums)
                active_chunks.append((stk_nums[0], body_c))

        if all_repealed:
            for k in keys:
                paras[k] = {"status": "repealed", "maxStk": 0, "repealedStks": []}
        else:
            rep_sorted = sorted(set(repealed_stks))
            udel_sorted = sorted(set(udelades_stks))
            for k in keys:
                if k not in paras:
                    entry = {
                        "status": "active",
                        "maxStk": max(max_stk, 1),
                        "repealedStks": rep_sorted,
                    }
                    if udel_sorted:
                        entry["udelades"] = True
                        entry["udeladesStks"] = udel_sorted
                    paras[k] = entry
            for sn, body_c in active_chunks:
                site = f"§ {keys[0]}" if max_stk <= 1 else f"§ {keys[0]}, stk. {sn}"
                stk_texts.append({"para": keys[0], "stk": sn, "site": site, "text": body_c})

    return paras, stk_texts, anomalies, "html_fallback"


# ---------------------------------------------------------------------------
# Stage 2: Deterministic Danish Law Title / Territorial Registry
# ---------------------------------------------------------------------------

def norm_title(s: str) -> str:
    s = norm_ws(s).lower()
    s = re.sub(r"\(\*\s*\d+\)", "", s)
    s = re.sub(r"\s*\([^)]*\)\s*$", "", s)
    s = re.sub(r"[.,;:]+$", "", s)
    return norm_ws(s)


def build_law_registry(docs: list[dict]) -> dict[str, dict]:
    candidates: dict[str, list[dict]] = defaultdict(list)
    candidates_fo: dict[str, list[dict]] = defaultdict(list)
    candidates_gl: dict[str, list[dict]] = defaultdict(list)
    doc_territory: dict[str, str] = {}

    def add_key_to(target_map: dict[str, list[dict]], key: str, doc: dict) -> None:
        k = norm_title(key)
        if len(k) < 4:
            return
        target_map[k].append(doc)

    def add_key(key: str, doc: dict, terr: str) -> None:
        add_key_to(candidates, key, doc)
        if terr == "FO":
            add_key_to(candidates_fo, key, doc)
            k = norm_title(key)
            m_terr = re.match(r"^([a-zæøå\-]+lov)\s+for\s+færøerne$", k)
            if m_terr:
                add_key_to(candidates_fo, m_terr.group(1) + "en", doc)
                add_key_to(candidates_fo, m_terr.group(1) + "en for færøerne", doc)
            m_for = re.match(r"^lov\s+for\s+færøerne\s+om\s+(.+)$", k)
            if m_for:
                add_key_to(candidates_fo, "lov om " + m_for.group(1), doc)
        elif terr == "GL":
            add_key_to(candidates_gl, key, doc)
            k = norm_title(key)
            m_terr = re.match(r"^([a-zæøå\-]+lov)\s+for\s+grønland$", k)
            if m_terr:
                add_key_to(candidates_gl, m_terr.group(1) + "en", doc)
                add_key_to(candidates_gl, m_terr.group(1) + "en for grønland", doc)
            m_for = re.match(r"^lov\s+for\s+grønland\s+om\s+(.+)$", k)
            if m_for:
                add_key_to(candidates_gl, "lov om " + m_for.group(1), doc)

    for doc in docs:
        pop = (doc.get("popularTitle") or "").strip()
        title = (doc.get("title") or "").strip()
        terr = doc.get("territory") or detect_territory(title, pop, doc.get("indledning", ""))
        doc_territory[doc["accn"]] = terr

        if pop:
            add_key(pop, doc, terr)
            for part in re.split(r"[;/]", pop):
                if len(part.strip()) >= 5:
                    add_key(part.strip(), doc, terr)

        t_norm = norm_title(title)
        # Handle "bekendtgørelse for grønland/færøerne af ..."
        for prefix in (
            "bekendtgørelse for færøerne af ",
            "bekendtgørelse for grønland af ",
            "bekendtgørelse af ",
            "lovbekendtgørelse af ",
        ):
            if t_norm.startswith(prefix):
                base = t_norm[len(prefix):].strip()
                add_key(base, doc, terr)
                for suf in (" m.v", " m.m", " m.v.", " m.m."):
                    if base.endswith(suf):
                        add_key(base[: -len(suf)].strip(), doc, terr)
                break
        else:
            if t_norm.startswith(("lov om ", "lov for ", "danmarks riges grundlov", "bekendtgørelse om ")) or re.match(
                r"^[a-zæøå\-]+lov\s+for\s+(?:grønland|færøerne)$", t_norm
            ):
                add_key(t_norm, doc, terr)
                for suf in (" m.v", " m.m", " m.v.", " m.m."):
                    if t_norm.endswith(suf):
                        add_key(t_norm[: -len(suf)].strip(), doc, terr)

    def _lbk_num_year(doc: dict) -> tuple[int, int] | None:
        m_sn = re.match(r"^LBK\s+nr\s+(\d+)\s+af\s+\d+/\d+/(\d{4})", doc.get("shortName", ""), re.I)
        return (int(m_sn.group(1)), int(m_sn.group(2))) if m_sn else None

    def finalize_map(cand_map: dict[str, list[dict]], prefer_mainland: bool) -> dict[str, str | None]:
        out: dict[str, str | None] = {}
        for k, doc_list in cand_map.items():
            uniq = {d["accn"]: d for d in doc_list}
            if len(uniq) == 1:
                out[k] = next(iter(uniq.keys()))
                continue
            if prefer_mainland and "grønland" not in k and "færø" not in k:
                mainland = [
                    d for d in uniq.values()
                    if "grønland" not in (d["title"] + " " + d.get("popularTitle", "")).lower()
                    and "færø" not in (d["title"] + " " + d.get("popularTitle", "")).lower()
                ]
                if len(mainland) == 1:
                    out[k] = mainland[0]["accn"]
                    continue
                if len(mainland) > 1:
                    uniq = {d["accn"]: d for d in mainland}
            consolidated = [d for d in uniq.values() if d["docType"] in ("LBKH", "DSKH")]
            if len(consolidated) == 1:
                out[k] = consolidated[0]["accn"]
                continue
            # If multiple active LBKHs share the exact same normalized title and form a
            # strict consolidation supersession chain (newer LBKH cites older LBKH in
            # Meta <Ref_Accn> or <Indledning> "jf. lovbekendtgørelse nr. N af ... YYYY"),
            # resolve unambiguously to the sole unsuperseded LBKH (100% blind to para tables!).
            if len(consolidated) > 1 and all(d["docType"] == "LBKH" for d in consolidated):
                titles_set = {norm_title(d["title"]) for d in consolidated}
                if len(titles_set) == 1:
                    superseded: set[str] = set()
                    for d_new in consolidated:
                        meta_targets = {r.get("targetAccn") for r in d_new.get("metaRefs", [])}
                        indl_low = (d_new.get("indledning") or "").lower()
                        for d_old in consolidated:
                            if d_old["accn"] == d_new["accn"]:
                                continue
                            if d_old["accn"] in meta_targets:
                                superseded.add(d_old["accn"])
                                continue
                            ny = _lbk_num_year(d_old)
                            if ny and re.search(
                                rf"lovbekendtgørelse\s+nr\.\s*{ny[0]}\s+af\s+(?:den\s+)?\d+\.\s*[a-zæøå]+\s+{ny[1]}\b",
                                indl_low,
                            ):
                                superseded.add(d_old["accn"])
                    latest = [d for d in consolidated if d["accn"] not in superseded]
                    if len(latest) == 1:
                        out[k] = latest[0]["accn"]
                        continue
            out[k] = None
        return out

    resolved = finalize_map(candidates, prefer_mainland=True)
    resolved_fo = finalize_map(candidates_fo, prefer_mainland=False)
    resolved_gl = finalize_map(candidates_gl, prefer_mainland=False)

    by_num_year: dict[tuple[str, int, int], str | None] = {}
    num_year_cands: dict[tuple[str, int, int], list[str]] = defaultdict(list)
    for doc in docs:
        sn = doc.get("shortName", "")
        m = re.match(r"^(LOV|LBK|BEK)\s+nr\s+(\d+)\s+af\s+\d+/\d+/(\d{4})", sn, re.I)
        if m:
            kind = m.group(1).upper()
            num = int(m.group(2))
            yr = int(m.group(3))
            num_year_cands[(kind, num, yr)].append(doc["accn"])
    for key, accns in num_year_cands.items():
        u = set(accns)
        by_num_year[key] = next(iter(u)) if len(u) == 1 else None

    return {
        "by_name": resolved,
        "by_name_fo": resolved_fo,
        "by_name_gl": resolved_gl,
        "by_num_year": by_num_year,
        "doc_territory": doc_territory,
    }


# ---------------------------------------------------------------------------
# Stage 3: Precision Danish Legal Citation Extractor (v8.0)
# ---------------------------------------------------------------------------

# Omnibus amending clauses & bulk repeal clauses (which reference old/external acts!)
RE_AMENDING_CLAUSE = re.compile(
    r"(?:^|\b)(?:"
    r"I\s+(?:lov|lovbekendtgørelse|bekendtgørelse|anordning|kriminallov|borgerlig\s+straffelov|retsplejelov|forvaltningslov|[a-zæøå\-]+loven)\b.{0,220}?(?:foretages\s+følgende\s+ændringer|ændres\s+således|udgår\s+»|indsættes\s+»|affattes\s+således)|"
    r"I\s+§§?\s*\d+(?:\s*[a-z])?(?:,\s*stk\.\s*\d+)?(?:,\s*nr\.\s*\d+)?\s*,?\s*(?:ændres|udgår|indsættes|affattes|ophæves)\b"
    r")",
    re.I,
)
RE_REPEAL_CLAUSE = re.compile(
    r"(?:^|\b)(?:"
    r"Ved\s+(?:denne\s+lovs|lovens)\s+ikrafttræden\s+ophæves|"
    r"Følgende\s+(?:love|lovbestemmelser|bestemmelser)\s+ophæves|"
    r"Samtidig\s+ophæves|Hermed\s+ophæves|Fra\s+samme\s+tidspunkt\s+ophæves|"
    r"I\s+(?:lov|lovbekendtgørelse|bekendtgørelse|anordning)\b[^;]{3,160}?\bophæves\b|"
    r"(?:Bekendtgørelse|Lov|Anordning)\s+nr\.\s*\d+\s+af\s+[^.]{5,200}?\bophæves\b"
    r")",
    re.I,
)

# Compound Danish statute stem: supports 2-letter prefixes ("sølovens") AND
# hyphen-coordinated names ("lønnings- og pensionsloven", "øl- og vinafgiftsloven")
COMPOUND_LOV_STEM = r"(?:[a-zæøå][a-zæøå\-]{1,30}-\s+og\s+)?[a-zæøå][a-zæøå\-]{1,45}lov"
COMPOUND_BEK_STEM = r"(?:[a-zæøå][a-zæøå\-]{1,30}-\s+og\s+)?[a-zæøå][a-zæøå\-]{2,45}bekendtgørelse"

# Paragraph letter suffix:
# Never grab preposition "i" when followed by space + word/digit EXCEPT when the
# paragraph letter "i" is itself followed by " i <word>" ("§ 143 i i lov om...")
# or " og/eller <digit>" ("§§ 15 f, 15 g, 15 i og 15 j").
PARA_LETTER = r"(?:[a-zA-ZæøåÆØÅ](?![a-zæøåA-ZÆØÅ])|\s+(?:[a-hj-zA-ZæøåÆØÅ]|i(?!\s+(?!(?:i\s+[a-zæøåA-ZÆØÅ]|(?:og|eller)\s+(?:§\s*)?\d))[a-zæøåA-ZÆØÅ0-9]))(?![a-zæøåA-ZÆØÅ]))"
# Guard (?!\d|\.\d|\s*\)|-[a-zæøåA-ZÆØÅ]{2}) prevents:
#   - backtracking into digits
#   - Finanslov budget account codes "§ 29.25.22" / "§ 08.33.16"
#   - list bullets "2)" / "3)"
#   - hyphenated compound nouns "§ 110-boformer" / "§ 3-natur"
PARA_NUM = rf"\d+(?!\d|\.\d|\s*\)|-[a-zæøåA-ZÆØÅ]{{2}})(?:{PARA_LETTER})?"

# Stk number guard:
# STK_FIRST allows a following ", stk." (e.g. "stk. 2, 2. pkt., stk. 4" -> after stripping pkt -> "stk. 2, stk. 4").
# STK_CONT keeps (?!\s*,\s*stk\b) so bare comma items in "§§ 16, 17, stk. 2" never swallow "17" as a stk of § 16!
# Both guard against Danish thousands-separated currency amounts like "55.000 kr.".
STK_FIRST = (
    r"\d+(?!\d|\.\d{3}\b|\s*\)|\s*\.\s*(?:pkt|punktum|led|og|eller|[-–—])|\s+(?:[a-hj-zA-Z]|i(?!\s+[a-zæøåA-ZÆØÅ0-9]))(?![a-zæøå])"
    r"|\s*(?:kr\.?|pct\.?|%|mio\.?|mia\.?|dage\b|måneder\b|år\b|timer\b|minutter\b|ha\b|km\b|kg\b|ton\b|kWh\b|MWh\b|GWh\b))"
)
STK_NUM = (
    r"\d+(?!\d|\.\d{3}\b|\s*\)|\s*\.\s*(?:pkt|punktum|led|og|eller|[-–—])|\s+(?:[a-hj-zA-Z]|i(?!\s+[a-zæøåA-ZÆØÅ0-9]))(?![a-zæøå])|\s*,\s*stk\b"
    r"|\s*(?:kr\.?|pct\.?|%|mio\.?|mia\.?|dage\b|måneder\b|år\b|timer\b|minutter\b|ha\b|km\b|kg\b|ton\b|kWh\b|MWh\b|GWh\b))"
)
STK_FIRST_ITEM = rf"{STK_FIRST}(?:\s*[-–—]\s*{STK_FIRST})?"
STK_ITEM = rf"{STK_NUM}(?:\s*[-–—]\s*{STK_FIRST})?"
# Allow ", stk." OR space "stk." (typo "§ 60 stk. 1"), optional space before comma (" , stk."),
# optional comma before "og/eller/samt" ("stk. 1, 5, 6, og 10"), and repeated ", stk. N"
STK_UNIT = (
    rf"(?:\s*,\s*|\s+)stk\.\s*{STK_FIRST_ITEM}"
    rf"(?:(?:\s*,\s*(?:(?:og|eller|samt)\s+)?(?:stk\.\s*{STK_FIRST_ITEM}|{STK_ITEM})|\s+(?:og|eller|samt)\s+(?:stk\.\s*{STK_FIRST_ITEM}|{STK_ITEM})))*"
)

NR_NUM = r"\d+(?!\d|\s*\.\s*(?:pkt|punktum|led)|\s*\))"
EXTRA_UNIT = (
    r"(?:\s*,\s*|\s+(?:og|eller|samt)\s+)(?:"
    rf"nr\.\s*{NR_NUM}(?:\s*(?:[-–—]|(?:,?\s*(?:og|eller|samt))|,)\s*{NR_NUM})*|"
    r"litra\s+[a-z](?![a-zæøå])(?:\s*(?:[-–—]|(?:,?\s*(?:og|eller|samt))|,)\s*(?:litra\s+)?(?:[a-hj-z]|i(?!\s+[a-zæøåA-ZÆØÅ0-9]))(?![a-zæøå]))*|"
    r"\d+\.?\s*(?:(?:[-–—]|og|eller)\s*\d+\.?\s*)*(?:pkt\.|punktum|led)|"
    r"(?:sidste|første|andet|tredje)\s*(?:pkt\.|punktum|led)"
    r")"
)

# Interleaved stk./nr./litra/pkt. sub-chain (handles "stk. 1, nr. 4, eller stk. 6"
# and "stk. 2, 2. pkt., og stk. 3, 3. pkt." cleanly!)
SUB_CHAIN = (
    rf"(?:{STK_UNIT}|{EXTRA_UNIT}"
    rf"|(?:\s*,\s*(?:og|eller|samt)\s+|\s+(?:og|eller|samt)\s+)stk\.\s*{STK_FIRST_ITEM}"
    rf"(?:(?:\s*,\s*(?:(?:og|eller|samt)\s+)?(?:stk\.\s*{STK_FIRST_ITEM}|{STK_ITEM})|\s+(?:og|eller|samt)\s+(?:stk\.\s*{STK_FIRST_ITEM}|{STK_ITEM})))*)*"
)

# Bare paragraph item: supports "12-15 b", "68 d-e", "107 b og c", "38 a og b", "98 a, c og d"
LETTER_PAIR_OR_RANGE = (
    r"(?:\s*[-–—]\s*(?:(?:§\s*)?\d+(?!\d|\.\d|\s*\))(?:[a-zA-Z](?![a-zæøåA-ZÆØÅ])|\s+[a-hj-zA-Z](?![a-zæøåA-ZÆØÅ]))?|[a-zA-Z](?![a-zæøåA-ZÆØÅ]))"
    r"|(?:\s*,\s*[a-hj-zA-Z](?![a-zæøåA-ZÆØÅ]))*\s+(?:og|eller)\s+[a-hj-zA-Z](?![a-zæøåA-ZÆØÅ]))"
)
BARE_PARA_ITEM = rf"{PARA_NUM}(?:{LETTER_PAIR_OR_RANGE})?{SUB_CHAIN}"

ONE_SINGULAR = rf"§\s*{BARE_PARA_ITEM}"
ONE_PLURAL = (
    rf"§§\s*{BARE_PARA_ITEM}"
    rf"(?:(?:\s*,\s*(?:og|eller|samt|henholdsvis)?\s*|\s+(?:og|eller|samt|henholdsvis)\s+)(?:§§?\s*)?{BARE_PARA_ITEM})*"
)
ONE_ENTRY = rf"(?:{ONE_PLURAL}|{ONE_SINGULAR})"

RE_CIT_GROUP = re.compile(
    rf"({ONE_ENTRY}(?:(?:\s*,\s*(?:(?:og|eller|samt|henholdsvis|jfr?\.(?!\s+dog))\s+)?|\s+(?:og|eller|samt|henholdsvis|jfr?\.(?!\s+dog))\s+){ONE_ENTRY})*)",
)

RE_PREFIX_POSSESSIVE = re.compile(
    r"(?:^|[\s(,;])("
    rf"{COMPOUND_LOV_STEM}(?:en)?s|"
    rf"{COMPOUND_BEK_STEM}ns|"
    r"grundlovens|barnets\s+lovs|kriminallovens|"
    r"(?:den\s+)?(?:samme|nævnte|ovennævnte|forannævnte|sidstnævnte|pågældende|vedkommende|tidligere|dagældende)\s+lovs|"
    r"(?:denne\s+)?bekendtgørelsens|anordning(?:en|erne)s|lovbekendtgørelsens|vedtægtens|overenskomstens|traktatens|konventionens|forordningens|direktivets"
    r")(?:\s+kapitel\s+(?:\d+|[IVXLCDM]+)(?:\s*(?:[-–—]|,|og|eller)\s*(?:\d+|[IVXLCDM]+))*\s*(?:,|og|eller)"
    r"|\s+bestemmelser(?:\s+om\s+[^.;()]{2,95})?,?\s*(?:jfr?\.|herunder|i))?\s*$",
    re.I,
)

RE_PREFIX_EXT = re.compile(
    r"(?:^|[\s(,;])(?:i|efter|jf\.|jfr\.|ved|af)\s+"
    r"(lov\s+nr\.\s*\d+\s+af\s+(?:den\s+)?\d+\.\s*[a-zæøå]+\s+\d{4}(?:\s+om\s+[^,;.()]{3,80})?|"
    r"lov\s+af\s+(?:den\s+)?\d+\.\s*[a-zæøå]+\s+\d{4}(?:\s+om\s+[^,;.()]{3,80})?|"
    r"lovbekendtgørelse\s+nr\.\s*\d+\s+af\s+(?:den\s+)?\d+\.\s*[a-zæøå]+\s+\d{4}|"
    r"lov\s+om\s+[^,;.()]{3,100}?(?:\s+m\.(?:v|m)\.?)?|"
    r"bekendtgørelsen?\s+(?:for\s+(?:færøerne|grønland)\s+)?(?:om|nr\.)\s+[^,;.()]{3,100}?|"
    r"(?:kongelig\s+)?anordning\s+[^,;.()]{3,80}?|"
    r"(?:aftale|overenskomst|traktat|konvention|cirkulæreskrivelse|cirkulære)\s+(?:af|nr\.|om)\s+[^,;.()]{3,100}?|"
    r"landstingslov\s+[^,;.()]{3,80}?|"
    r"lagtingslov\s+[^,;.()]{3,80}?|"
    r"inatsisartutlov\s+[^,;.()]{3,80}?|"
    r"bygningsreglement(?:et)?(?:\s+\d{4})?|"
    r"barnets\s+lov|"
    r"kriminallov\s+for\s+grønland|"
    r"den\s+(?:danske|færøske|grønlandske)\s+[a-zæøå\-]{2,45}lov(?:en)?|"
    r"den\s+(?:tidligere|hidtil\s+gældende|dagældende)\s+[a-zæøå\-\s]{0,30}lov[a-zæøå]*|"
    r"(?:eu|ef|eøf)-?(?:forordning|direktiv)[^,;.()]{0,80}?|"
    r"europa-parlamentets\s+og\s+rådets\s+(?:forordning|direktiv)[^,;.()]{0,100}?)"
    r"(?:,\s*som\s+sat\s+i\s+kraft(?:\s+for\s+(?:færøerne|grønland))?\s+ved\s+(?:kongelig\s+)?anordning)?"
    r"\s+$",
    re.I,
)

RE_PREFIX_BARE_LOV = re.compile(
    r"(?:^|[\s(,;])("
    r"lov\s+nr\.\s*\d+\s+af\s+(?:den\s+)?\d+\.\s*[a-zæøå]+\s+\d{4}|"
    r"lov\s+af\s+(?:den\s+)?\d+\.\s*[a-zæøå]+\s+\d{4}|"
    r"lov\s+for\s+(?:grønland|færøerne)\s+om\s+[^,;.()]{3,100}?|"
    r"lov\s+om\s+[^,;.()]{3,100}?(?:\s+m\.(?:v|m)\.?)?|"
    rf"{COMPOUND_LOV_STEM}(?:en)?\s+for\s+(?:grønland|færøerne)|"
    r"barnets\s+lov|"
    r"borgerlig\s+straffelov|"
    r"bekendtgørelsen?\s+(?:for\s+(?:færøerne|grønland)\s+)?(?:om|nr\.)\s+[^,;.()]{3,80}?|"
    r"bygningsreglement(?:et)?(?:\s+\d{4})?|"
    rf"{COMPOUND_BEK_STEM}n|"
    rf"{COMPOUND_LOV_STEM}en"
    r")(?:,\s*som\s+sat\s+i\s+kraft(?:\s+for\s+(?:færøerne|grønland))?\s+ved\s+(?:kongelig\s+)?anordning)?\s+$",
    re.I,
)

RE_INTERNAL_PREFIX = re.compile(
    r"(?:denne\s+lovs|nærværende\s+lovs|denne\s+bekendtgørelses|denne\s+anordnings|(?<![a-zæøå\-])lovens)\s*$",
    re.I,
)
RE_INTERNAL_POSTFIX = re.compile(
    r"^\s*,?\s*i\s+(?:denne\s+lov|nærværende\s+lov|loven|denne\s+bekendtgørelse|bekendtgørelsen(?!\s+om\b)|denne\s+anordning)\b",
    re.I,
)

# Improved bridge: supports multi-chapter lists ("kapitel 9 og 12-14"), "i kapitel 14 om klageadgang",
# "regler udstedt i medfør af § 17, stk. 8", and "jf. (dog) stk. 5-7" / "jf. (dog) § X, stk. Y"
KAPITEL_LIST = r"(?:i\s+)?kapitel\s+(?:\d+|[IVXLCDM]+)(?:\s*(?:[-–—]|,|og|eller)\s*(?:\d+|[IVXLCDM]+))*(?:\s+om\s+[^.,;()]{2,50})?"
BILAG_LIST = r"bilag\s+(?:\d+|[IVXLCDM]+|[A-Z])(?:\s*(?:[-–—]|,|og|eller)\s*(?:\d+|[IVXLCDM]+|[A-Z]))*"
RE_POSTFIX_BRIDGE = (
    r"(?:,?\s+om\s+(?:(?!\.\s+[A-ZÆØÅ])[^;()]){2,75}?|"
    r",?\s*(?:og|samt)\s+regler\s+(?:udstedt|fastsat)\s+i\s+medfør\s+(?:heraf|af\s+§§?\s*\d+(?:\s*[a-z])?(?:,\s*stk\.\s*\d+(?:\s*(?:[-–—]|og|eller|,)\s*\d+)*)?)|"
    rf",?\s*(?:og|samt)?\s*{KAPITEL_LIST}|"
    rf",?\s*(?:og|samt)\s+{BILAG_LIST}|"
    r",?\s*jfr?\.\s+(?:dog\s+)?(?:§§?\s*\d+(?:\s*[a-z])?(?:,\s*stk\.\s*\d+(?:\s*(?:[-–—]|og|eller|,)\s*\d+)*)?|stk\.\s*\d+(?:\s*(?:[-–—]|og|eller|,)\s*\d+)*)){0,4}"
)

EXT_INSTRUMENT_CORE = (
    r"lov\s+om\s+[^.,;:()]+?(?:\s+m\.(?:v|m|fl)\.?)?(?=\s+(?:som|der|hvis|når|med|eller|og\s+(?:i|efter|som|hvis|for|ved|fra|til|af|§)|for\s+så\s+vidt|er\b|skal|kan|må|gælder|finder|omfatter|fastsætter|fastsættes|henlægges|delegeres|udøves|jf\.|jfr\.|nævnte|omhandlede|angivne|tilsvarende)|[.,;:()]|$)|"
    r"lov\s+for\s+(?:grønland|færøerne)\s+om\s+[^.,;()]{3,100}|"
    rf"{COMPOUND_LOV_STEM}(?:en)?\s+for\s+(?:grønland|færøerne)|"
    r"lov\s+nr\.\s*\d+\s+af\s+(?:den\s+)?\d+\.\s*[a-zæøå]+\s+\d{4}|"
    r"lov\s+af\s+(?:den\s+)?\d+\.\s*[a-zæøå]+\s+\d{4}|"
    r"lovbekendtgørelse\s+nr\.\s*\d+\s+af\s+(?:den\s+)?\d+\.\s*[a-zæøå]+\s+\d{4}|"
    r"forordning\s+af\s+(?:den\s+)?\d+\.\s*[a-zæøå]+\s+\d{4}|"
    r"bekendtgørelsen?\s+(?:for\s+(?:færøerne|grønland)\s+)?(?:om|nr\.)\s+[^.,;()]{3,100}|"
    rf"{COMPOUND_BEK_STEM}n\b|"
    r"(?:kongelig\s+)?anordning\s+nr\.\s*\d+\s+af\s+(?:den\s+)?\d+\.\s*[a-zæøå]+\s+\d{4}|"
    r"(?:kongelig\s+)?anordning\s+[^.,;()]{3,100}|"
    r"(?:aftale|overenskomst|traktat|konvention|cirkulæreskrivelse|cirkulære)\s+(?:af|nr\.|om)\s+[^.,;()]{3,100}|"
    r"landstingslov\s+[^.,;()]{3,100}|"
    r"lagtingslov\s+[^.,;()]{3,100}|"
    r"inatsisartutlov\s+[^.,;()]{3,100}|"
    r"kriminallov(?:en)?(?:\s+for\s+grønland)?|"
    r"borgerlig\s+straffelov|"
    r"den\s+(?:danske|færøske|grønlandske)\s+[a-zæøå\-]{2,45}lov(?:en)?|"
    r"den\s+(?:tidligere|hidtil\s+gældende|dagældende|gamle|oprindelige)\s+[a-zæøå\-\s]{0,30}lov[a-zæøå]*|"
    r"(?:den\s+)?(?:samme|nævnte|ovennævnte|forannævnte|pågældende|vedkommende)\s+lov|"
    r"bygningsreglement(?:et)?(?:\s+\d{4})?(?:\s*\([^)]*\))?|"
    r"[a-zæøå][a-zæøå\-]{2,40}reglement(?:et)?\b|"
    r"finansloven(?:\s+\d{4})?|"
    r"barnets\s+lov|"
    r"danmarks\s+riges\s+grundlov|"
    r"grundloven|"
    rf"{COMPOUND_LOV_STEM}en(?:\s+af\s+\d{{4}})?\b"
)

RE_POSTFIX_EXT = re.compile(
    rf"^\s*{RE_POSTFIX_BRIDGE},?\s*(?:i|efter)\s+({EXT_INSTRUMENT_CORE})",
    re.I,
)

# Linear-time O(N) trailing external-law finder (zero catastrophic regex backtracking!)
RE_I_EXT_INSTRUMENT = re.compile(rf"(?:,\s*|\s+)i\s+({EXT_INSTRUMENT_CORE})", re.I)
RE_ENUM_BRIDGE_START = re.compile(r"^\s*(?:,|og\b|eller\b|samt\b|henholdsvis\b|jfr?\.|kapitel\b|om\b)", re.I)
RE_ENUM_DISALLOWED = re.compile(
    r"[;()]|\b(?:denne\s+lov|denne\s+bekendtgørelse|nærværende\s+lov|"
    r"er|var|bliver|blev|skal|kan|må|vil|har|havde|finder|gælder|anvendes|"
    r"træffes|udstedes|fastsættes|foretages|omfatter|henlægges|delegeres|udøves|straffes)\b",
    re.I,
)
RE_ENUM_ALLOWED_STRIP = re.compile(
    r"§§?|\b(?:stk|nr|pkt|punktum|led|litra|kapitel|bilag|og|eller|samt|henholdsvis|jfr?|dog|"
    r"første|andet|tredje|sidste|af|i|m\.v|m\.m|regler\s+(?:udstedt|fastsat)\s+i\s+medfør(?:\s+(?:heraf|af))?|"
    r"om\s+(?:[a-zæøå\-]+,?\s+){0,8}[a-zæøå\-]+(?:\s+m\.(?:v|m)\.?)?(?=\s*(?:,|og\b|eller\b|samt\b|$)))\b\.?",
    re.I,
)


def find_trailing_enum_law(post_win: str) -> tuple[str, str] | None:
    """
    Linear-time replacement for nested-quantifier RE_TRAILING_ENUM_LAW.
    Finds ', i <EXT_LAW>' later in the same sentence ONLY when the intervening
    bridge is strictly a coordinated enumeration of §§/kapitler/stk/nr/pkt/
    regler-i-medfør/short-om-clauses with no prose clause or finite verb.
    """
    if not post_win or not RE_ENUM_BRIDGE_START.match(post_win):
        return None
    for m in RE_I_EXT_INSTRUMENT.finditer(post_win):
        bridge = post_win[: m.start()]
        if len(bridge) > 2600:
            break
        if RE_ENUM_DISALLOWED.search(bridge):
            return None
        # Strip all valid enumeration keywords/clauses; reject if arbitrary prose words remain!
        residual = RE_ENUM_ALLOWED_STRIP.sub(" ", bridge)
        residual_words = re.findall(r"[a-zæøåA-ZÆØÅ]{2,}", residual)
        # Allow Roman numerals (II, III, IV, XII, etc.) in chapter lists
        residual_words = [w for w in residual_words if not re.fullmatch(r"[IVXLCDM]+", w)]
        if len(residual_words) > 0:
            return None
        cand = norm_ws(m.group(1))
        if cand.lower() in ("loven", "denne lov", "nærværende lov"):
            return None
        return cand, post_win[m.end() :]
    return None

# Territorial extension qualifier (Faroe Islands / Greenland royal decree versions)
RE_TERRITORIAL_EXT = re.compile(
    r"^\s*,?\s*(?:"
    r"(?:som\s+)?(?:sat\s+i\s+kraft|anordnet|gældende)\s+for\s+(?:færøerne|grønland)|"
    r"som\s+sat\s+i\s+kraft\s+ved\s+(?:kongelig\s+)?anordning"
    r")\b",
    re.I,
)

# Explicit historical consolidation / statutory version qualifier in operative body text:
# ", jf. lovbekendtgørelse nr. N af ...", ", jf. lov nr. N af ...", ", jf. bekendtgørelse nr. N af ...",
# ", som affattet ved lov nr. N af ..."
RE_HIST_LBK_QUAL = re.compile(
    r"^\s*,?\s*(?:jfr?\.\s+(lovbekendtgørelse|lov|bekendtgørelse)\s+nr\.\s*(\d+)\s+af\s+(?:den\s+)?\d+\.\s*[a-zæøå]+\s+(\d{4})|"
    r"som\s+(?:affattet|ændret)\s+ved\s+(lov|bekendtgørelse)\s+nr\.\s*(\d+)\s+af\s+(?:den\s+)?\d+\.\s*[a-zæøå]+\s+(\d{4}))",
    re.I,
)

# Historical phrasing right before a citation ("efter den tidligere gældende § 131, stk. 2")
RE_HIST_PRE_QUAL = re.compile(
    r"(?:den|de)\s+(?:tidligere|hidtil\s+gældende|dagældende)\s+(?:gældende\s+)?(?:regler\s+i\s+|bestemmelse[rn]*\s+i\s+)?$",
    re.I,
)

# Coordinated descriptive list trailing law name in same sentence
RE_TRAILING_OM_LAW = re.compile(
    rf"^\s*,?\s*om\s+(?:(?!\.\s+[A-ZÆØÅ])[^;()]){{2,280}}?\s+i\s+({EXT_INSTRUMENT_CORE})",
    re.I,
)

# Extended instrument or bare "loven" / possessive law for <Stk> numbered list headers
EXT_OR_LOVEN_HDR = (
    rf"{EXT_INSTRUMENT_CORE}|"
    rf"{COMPOUND_LOV_STEM}(?:en)?s\b|"
    r"\bloven\b|\bdenne\s+lov\b"
)

# Numbered delegation/applicability list header at the start of a <Stk>:
#   - "I lov om finansiel virksomhed: 1) ..."
#   - "Følgende beføjelser i henhold til lov om ... er henlagt til ...: 1) ..."
#   - "Følgende bestemmelser i loven anvendelse: 1) ..."
#   - "Følgende overtrædelser af bestemmelser i lov om ...: 1) ..."
#   - "... klager over følgende spørgsmål reguleret i lov om offentlige veje: 1) ..."
#   - "Følgende sager efter tøndermarsklovens § 38, stk. 1 og 2, ...: 1) ..."
RE_STK_LIST_EXT_HEADER_DIRECT = re.compile(
    rf"^\s*I\s+({EXT_OR_LOVEN_HDR})\s*:\s*(?:1\)|§§?\s*\d)",
    re.I,
)
RE_STK_LIST_EXT_HEADER = re.compile(
    rf"(?:følgende\s+(?:bestemmelser|beføjelser|dispensationer|regler|opgaver|krav|forbud|overtrædelser(?:\s+af\s+bestemmelser)?|spørgsmål|sager|forhold|satser|beløb)[^:]{{0,180}}?|"
    rf"(?:henlægges|delegeres|udøves|finder(?:\s+ikke|\s+tilsvarende)?\s+anvendelse|gælder)[^:]{{0,120}}?)"
    rf"\b(?:i\s+henhold\s+til|i\s+medfør\s+af|i\s+eller\s+i\s+medfør\s+af|reguleret\s+i|omfattet\s+af|nævnt\s+i|i|efter|af|fra)\s+({EXT_OR_LOVEN_HDR})[^:]{{0,380}}:\s*(?:1\)|§§?\s*\d)",
    re.I,
)
# Guard against procedural appeal headers like "Følgende afgørelser kan indbringes for Ankestyrelsen efter reglerne i lov om retssikkerhed...: 1)"
RE_APPEAL_LIST_GUARD = re.compile(
    r"(?:indbringes|forelagt|påklages|klage)[^:]{0,90}efter\s+reglerne\s+i\b",
    re.I,
)

# BEKH single-sentence delegation clause (linear-time O(N) detector!)
RE_BEK_DELEG_HEAD = re.compile(r"[a-zæøå\-]*(?:ministerens|ministeriets)\s+beføjelser\b", re.I)
RE_BEK_DELEG_VERB = re.compile(r"\b(?:delegeres|henlægges|udøves\s+af|overføres\s+til)\b", re.I)


def has_bek_delegation_clause(text: str) -> bool:
    m_h = RE_BEK_DELEG_HEAD.search(text)
    if not m_h:
        return False
    m_v = RE_BEK_DELEG_VERB.search(text, m_h.end())
    if not m_v:
        return False
    # Ensure they are in the same sentence (no sentence break between head and verb)
    between = text[m_h.end() : m_v.start()]
    return not bool(re.search(r"(?<!jf)(?<!jfr)(?<!nr)(?<!stk)(?<!pkt)\.\s+[A-ZÆØÅ]", between))

RE_FINITE_VERB = re.compile(
    r"\b(?:er|var|bliver|blev|skal|kan|må|vil|har|havde|finder|gælder|anvendes|"
    r"træffes|udstedes|fastsættes|foretages|omfatter|henlægges|delegeres|udøves|"
    r"straffes|bemyndiges|opkræves|udbetales|indsendes|indberettes|påklages|"
    r"opfylder|modtager|indgiver|overtræder|tilsidesætter|undlader|samarbejde|"
    r"forlænges|meddeles|behandles|afgøres|tilbagekaldes|fraviges|inddrages|"
    r"ophæves|ændres|gives|ydes|betales|beregnes|reguleres|overføres|tildeles|"
    r"bevilges|godkendes|undtages|fritages|gennemføres|afholdes|anmeldes|"
    r"udføres|overdrages|bortfalder|ophører|indtræder|kræves|følger|bestemmes|"
    r"fastlægges|ansøges|søges|sanktioneres|forbydes|påbydes|pålægges|tilkendes|"
    r"opsiges|afsluttes|nedsættes|forhøjes|indgives|fremsættes|udleveres|"
    r"tilbydes|modtages|oprettes|nedlægges|fornyes)\b",
    re.I,
)

RE_NON_DK_CONTEXT = re.compile(
    r"\b(?:forordning|direktiv|traktat|konvention|overenskomst|færøsk|grønlandsk|norsk|svensk|tysk|tyskland|"
    r"landstingslov|lagtingslov|inatsisartutlov|børnelov\s+for\s+grønland|kriminallov\s+for\s+grønland|"
    r"retsplejelov\s+for\s+grønland|retsplejelov\s+for\s+færøerne|lov\s+for\s+færøerne|lov\s+for\s+grønland|"
    r"bygningsreglement(?:et)?|vedtægt(?:en|er|erne)?|forretningsorden(?:en)?|overenskomsten|hovedaftalen|regulativ(?:et)?|"
    r"cirkulære|vejledning|bekendtgørelse\s+nr\.|bekendtgørelse\s+om|anordning\s+nr\.|anordning\s+om|"
    r"tidligere\s+lov|hidtil\s+gældende|dagældende|ophævede\s+lov|lov\s+nr\.\s*\d+\s+af|lov\s+af\s+\d+\.)\b",
    re.I,
)

RE_INTRA_STK = re.compile(
    rf"\b(?:efter|jf\.|jfr\.|nævnt\s+i|omhandlet\s+i|angivet\s+i|fastsat\s+i|omfattet\s+af|anført\s+i|opregnet\s+i|beskrevet\s+i|bestemt\s+i|de\s+i|den\s+i|det\s+i)\s+"
    rf"(stk\.\s*{STK_ITEM}(?:(?:\s*,\s*(?:(?:og|eller)\s+)?(?:stk\.\s*)?|\s+(?:og|eller)\s+(?:stk\.\s*)?){STK_ITEM})*)",
    re.I,
)


def resolve_external_phrase(
    phrase: str,
    registry: dict,
    source_territory: str = "DK",
    indl_anordning_laws: set[str] | None = None,
    source_is_secondary: bool = False,
) -> tuple[str | None, bool]:
    """
    Resolve an external Danish law phrase deterministically.
    Returns (target_accn_or_None, territorial_skipped_bool).
    100% blind to target paragraph tables!
    """
    p = norm_title(phrase)
    explicit_dk = False
    if p.startswith("den danske "):
        p = p[len("den danske "):].strip()
        explicit_dk = True
        if p.endswith("lov") and not p.endswith("loven"):
            p = p + "en"
    elif p.startswith("den færøske "):
        p = p[len("den færøske "):].strip()
        source_territory = "FO"
        if p.endswith("lov") and not p.endswith("loven"):
            p = p + "en"
    elif p.startswith("den grønlandske "):
        p = p[len("den grønlandske "):].strip()
        source_territory = "GL"
        if p.endswith("lov") and not p.endswith("loven"):
            p = p + "en"

    if p.endswith("lovens"):
        p = p[:-1]
    elif p.endswith("lovs"):
        p = p[:-1]
    elif p.endswith("bekendtgørelsens"):
        p = p[:-1]
    if p.startswith("bekendtgørelsen om "):
        p = "bekendtgørelse om " + p[len("bekendtgørelsen om "):]

    # If the source document is a Faroe/Greenland instrument and its <Indledning>
    # explicitly applies this statute via royal decree ("sat i kraft for Færøerne/Grønland
    # ved kongelig anordning"), never match it against the mainland Danish LBKH!
    if source_territory in ("FO", "GL") and not explicit_dk and indl_anordning_laws:
        if p in indl_anordning_laws:
            return None, True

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
    }

    def lookup_in(by_name: dict[str, str | None], key: str) -> str | None:
        if key in by_name:
            return by_name[key]
        for suf in (" m.v", " m.m", " m.v.", " m.m.", " m.fl", " m.fl."):
            if key.endswith(suf):
                k2 = key[: -len(suf)].strip()
                if k2 in by_name:
                    return by_name[k2]
        for suf in (" m.v", " m.m"):
            if (key + suf) in by_name:
                return by_name[key + suf]
        if key in aliases and aliases[key] in by_name:
            return by_name[aliases[key]]
        return None

    # Territorial disambiguation: for FO/GL sources, try territory-specific registry first!
    # Also invert aliases so "straffuldbyrdelsesloven" finds "lov om fuldbyrdelse af straf m.v" in by_name_fo/gl!
    rev_aliases: dict[str, list[str]] = defaultdict(list)
    for k_al, v_al in aliases.items():
        rev_aliases[v_al].append(k_al)

    def lookup_terr(terr_map: dict[str, str | None], key: str) -> str | None:
        h = lookup_in(terr_map, key)
        if h is not None:
            return h
        for long_form in rev_aliases.get(key, []):
            h2 = lookup_in(terr_map, long_form)
            if h2 is not None:
                return h2
        return None

    # Explicit "lov/lovbekendtgørelse/bekendtgørelse nr. N af DD. måned YYYY" lookup
    # runs BEFORE the FO/GL secondary-doc territorial fallback so FO/GL BEKH/ANDH
    # citations to FO/GL numbered statutes (e.g. lov nr. 719 af 13. juni 2023)
    # resolve cleanly while mainland DK numbered acts cited from FO/GL stay skipped!
    m_ny = re.match(
        r"^(lovbekendtgørelse|lov|bekendtgørelse)\s+nr\.\s*(\d+)\s+af\s+(?:den\s+)?\d+\.\s*[a-zæøå]+\s+(\d{4})",
        p,
    )
    if m_ny:
        kind_map = {"lov": "LOV", "lovbekendtgørelse": "LBK", "bekendtgørelse": "BEK"}
        key = (kind_map[m_ny.group(1)], int(m_ny.group(2)), int(m_ny.group(3)))
        hit_ny = registry["by_num_year"].get(key)
        if hit_ny is not None:
            if source_territory in ("FO", "GL") and not explicit_dk:
                tgt_terr = registry.get("doc_territory", {}).get(hit_ny, "DK")
                if tgt_terr == source_territory:
                    return hit_ny, False
                if source_is_secondary:
                    return None, True
            return hit_ny, False
        if source_territory in ("FO", "GL") and not explicit_dk and source_is_secondary:
            return None, True
        return None, False

    if source_territory == "FO" and not explicit_dk:
        fo_hit = lookup_terr(registry.get("by_name_fo", {}), p)
        if fo_hit is not None:
            return fo_hit, False
        if source_is_secondary:
            # Faroe executive order referencing a short-name act without "dansk":
            # do not check Faroese statutory numbers against mainland Denmark's LBKH!
            return None, True
        if indl_anordning_laws:
            p_alias = aliases.get(p, p)
            if p_alias in indl_anordning_laws or any(p_alias in a or a in p_alias for a in indl_anordning_laws):
                return None, True

    if source_territory == "GL" and not explicit_dk:
        gl_hit = lookup_terr(registry.get("by_name_gl", {}), p)
        if gl_hit is not None:
            return gl_hit, False
        if source_is_secondary:
            # Greenland executive order referencing a short-name act without "dansk":
            # do not check Greenlandic statutory numbers against mainland Denmark's LBKH!
            return None, True
        if indl_anordning_laws:
            p_alias = aliases.get(p, p)
            if p_alias in indl_anordning_laws or any(p_alias in a or a in p_alias for a in indl_anordning_laws):
                return None, True

    # Standard resolution
    hit = lookup_in(registry["by_name"], p)
    if hit is not None:
        return hit, False

    return None, False


def parse_stk_block(stk_block: str) -> list[int]:
    if not stk_block or "stk." not in stk_block.lower():
        return [0]
    nums: list[int] = []
    cleaned = re.sub(r"stk\.\s*", "", stk_block, flags=re.I)
    for part in re.split(r"\s*(?:,|og|eller|samt)\s*", cleaned):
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
    """
    Parse a coordinated citation group cleanly into [(targetPara, targetStk, isRangeEndpoint), ...].
    Handles interleaved stk./nr./litra/pkt., letter ranges ('§§ 68 d-e', '§§ 107 b og c'),
    and missing comma before stk. ('§ 60 stk. 1').
    """
    # Strip nr./litra/pkt./punktum/led sub-clauses cleanly (preserving subsequent "og/eller stk. N"!)
    clean = re.sub(
        r"(?:\s*,\s*|\s+(?:og|eller|samt)\s+)(?:"
        rf"nr\.\s*{NR_NUM}(?:\s*(?:[-–—]|(?:,?\s*(?:og|eller|samt))|,)\s*{NR_NUM})*|"
        r"litra\s+[a-z](?![a-zæøå])(?:\s*(?:[-–—]|(?:,?\s*(?:og|eller|samt))|,)\s*(?:litra\s+)?(?:[a-hj-z]|i(?!\s+[a-zæøåA-ZÆØÅ0-9]))(?![a-zæøå]))*|"
        r"\d+\.?\s*(?:(?:[-–—]|og|eller)\s*\d+\.?\s*)*(?:pkt\.|punktum|led)|"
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

        # Match paragraph number (+ optional letter + optional range/letter-list like "68 d-e", "107 b og c", "98 a, c og d")
        m_p = re.match(
            rf"^(\d+)(?!\.\d)(?:({PARA_LETTER}))?"
            rf"(?:\s*([-–—])\s*(?:§\s*)?(?:(\d+)(?:({PARA_LETTER}))?|([a-zA-Z])(?![a-zæøåA-ZÆØÅ]))|"
            rf"((?:\s*,\s*[a-hj-zA-Z](?![a-zæøåA-ZÆØÅ]))*\s+(?:og|eller)\s+[a-hj-zA-Z](?![a-zæøåA-ZÆØÅ])))?",
            sub,
        )
        if not m_p:
            break
        pos += m_p.end()

        num1 = m_p.group(1)
        let1 = m_p.group(2).strip() if m_p.group(2) else None
        p1 = norm_para_key(num1, let1)

        is_range = False
        extra_letter_paras: list[str] = []
        p2: str | None = None
        if m_p.group(3):
            is_range = True
            if m_p.group(4):
                p2 = norm_para_key(m_p.group(4), m_p.group(5).strip() if m_p.group(5) else None)
            elif m_p.group(6):
                p2 = norm_para_key(num1, m_p.group(6).strip())
        elif m_p.group(7):
            for l_tok in re.findall(r"\b([a-hj-zA-Z])\b", m_p.group(7)):
                extra_letter_paras.append(norm_para_key(num1, l_tok))

        # Match all stk. specifications directly attached to THIS paragraph item
        # (including multiple separated by ", stk." / ", og stk." / "og stk." / "eller stk." after nr./pkt. removal!)
        stk_pat = (
            rf"^((?:(?:\s*,\s*(?:(?:og|eller|samt)\s+)?|\s+(?:og|eller|samt)\s+|\s+)stk\.\s*{STK_FIRST_ITEM}"
            rf"(?:(?:\s*,\s*(?:(?:og|eller|samt)\s+)?(?:stk\.\s*{STK_FIRST_ITEM}|{STK_ITEM})|\s+(?:og|eller|samt)\s+(?:stk\.\s*{STK_FIRST_ITEM}|{STK_ITEM})))*)+)"
        )
        m_stk = re.match(stk_pat, clean[pos:], re.I)
        stks = [0]
        if m_stk:
            stk_raw = m_stk.group(1)
            if in_plural:
                p1_int = int(num1)
                m_cut = re.search(
                    r"((?:og|eller|samt)\s+(?:stk\.\s*)?\d+(?:\s*[-–—]\s*\d+)?)\s*,\s*\d+",
                    stk_raw,
                    re.I,
                )
                if m_cut:
                    stk_raw = stk_raw[: m_cut.end(1)]
                m_first = re.match(r"^(?:\s*,\s*|\s+)stk\.\s*(\d+)(?:\s*[-–—]\s*(\d+))?", stk_raw, re.I)
                if m_first:
                    prev_s = int(m_first.group(2) or m_first.group(1))
                    scan_pos = m_first.end()
                    while scan_pos < len(stk_raw):
                        m_nx = re.match(
                            r"^(\s*,\s*(?:(?:og|eller|samt)\s+)?(?:stk\.\s*)?|\s+(?:og|eller|samt)\s+(?:stk\.\s*)?)(\d+)(?:\s*[-–—]\s*(\d+))?",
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
        elif extra_letter_paras:
            for s in stks:
                results.append((p1, s, False))
                for ep in extra_letter_paras:
                    results.append((ep, s, False))
        else:
            for s in stks:
                results.append((p1, s, False))

    return results


def analyze_indledning_enabling_laws(
    indl_txt: str,
    registry: dict,
    doc_accn: str,
    source_territory: str,
) -> tuple[str | None, set[str], set[str]]:
    """
    Deterministically analyze a BEKH/ANDH <Indledning> clause (before 'fastsættes'):
      1. Extract sole unambiguous enabling parent_law_accn ONLY when the enabling
         clause names exactly ONE distinct parent statute (resolved or unresolved!).
         This eliminates false parent_law_accn on omnibus delegation orders like
         B20210131005 and multi-act orders like B20190047805 / B20230015205.
      2. Extract `indl_anordning_laws`: normalized names of mainland statutes
         explicitly applied via royal decree ("som sat i kraft for Færøerne/Grønland
         ved kongelig anordning") so bare short-names inside the FO/GL BEKH never
         falsely resolve against mainland Danish LBKHs.
      3. Extract `indl_parent_paras`: paragraph keys cited in the enabling clause
         of a single-parent BEKH.
    """
    if not indl_txt:
        return None, set(), set()

    # Stop before "fastsættes" so sub-delegation citations ("fastsættes efter bemyndigelse i bekendtgørelse...")
    # are not counted as a second enabling parent act.
    m_fast = re.search(r"\bfastsættes\b", indl_txt, re.I)
    enabling = indl_txt[: m_fast.start()].rstrip() if m_fast else indl_txt.rstrip()

    # Strip appositive "jf. lovbekendtgørelse nr. ...", "jf. lov nr. ...", and
    # "som ændret (senest) ved lov nr. ..." qualifiers so amending acts and
    # consolidation/original-act pins are not counted as distinct parent acts!
    cleaned = re.sub(
        r",?\s*jfr?\.\s+(?:lovbekendtgørelse|lov)\s+nr\.\s*\d+\s+af\s+(?:den\s+)?\d+\.\s*[a-zæøå]+\s+\d{4}",
        "",
        enabling,
        flags=re.I,
    )
    cleaned = re.sub(
        r",?\s*som\s+(?:senest\s+)?ændret(?:\s+senest)?\s+ved\s+(?:§[^,;]+i\s+)?lov\s+nr\.\s*\d+\s+af\s+(?:den\s+)?\d+\.\s*[a-zæøå]+\s+\d{4}(?:\s*(?:,|og)\s*lov\s+nr\.\s*\d+\s+af\s+(?:den\s+)?\d+\.\s*[a-zæøå]+\s+\d{4})*",
        "",
        cleaned,
        flags=re.I,
    ).strip()

    # Detect mainland laws applied by royal decree (anordning) for FO / GL
    anordning_laws: set[str] = set()
    if source_territory in ("FO", "GL"):
        for m_an in re.finditer(
            rf"\b(lov\s+om\s+[^.,;()]+?(?:\s+m\.(?:v|m|fl)\.?)?(?=\s*(?:,|jf\.|jfr\.|som)|[.,;()]|$)|"
            rf"{COMPOUND_LOV_STEM}(?:en|ens)?)\b[^.()]{{0,140}}?(?:sat\s+i\s+kraft\s+(?:for\s+(?:færøerne|grønland)\s+)?ved\s+(?:kongelig\s+)?anordning|anordning\s+nr\.\s*\d+)",
            enabling,
            re.I,
        ):
            nm = norm_title(m_an.group(1))
            if nm.endswith("lovens"):
                nm = nm[:-1]
            elif nm.endswith("lovs"):
                nm = nm[:-1]
            anordning_laws.add(nm)
            # Also add well-known short alias if applicable
            if nm == "lov om fuldbyrdelse af straf m.v" or nm == "lov om fuldbyrdelse af straf":
                anordning_laws.add("straffuldbyrdelsesloven")
            elif nm == "lov om aktie- og anpartsselskaber":
                anordning_laws.add("selskabsloven")
            elif nm == "lov om finansiel virksomhed":
                anordning_laws.add("lov om finansiel virksomhed")
            elif nm == "lov om social service":
                anordning_laws.add("serviceloven")

    # Find ALL distinct enabling statute mentions (resolved OR unresolved!)
    statute_pat = re.compile(
        r"\b("
        r"lov\s+nr\.\s*\d+\s+af\s+(?:den\s+)?\d+\.\s*[a-zæøå]+\s+\d{4}(?:\s+om\s+[^.,;()]{3,90})?|"
        r"lov\s+for\s+(?:grønland|færøerne)\s+om\s+[^.,;()]{3,90}|"
        r"lov\s+om\s+[^.,;()]+?(?:\s+m\.(?:v|m|fl)\.?)?(?=\s*(?:,|jf\.|jfr\.|som|fastsættes|og\s+(?:§|efter|i))|[.,;()]|$)|"
        rf"{COMPOUND_LOV_STEM}\s+for\s+(?:grønland|færøerne)|"
        rf"{COMPOUND_LOV_STEM}(?:en|ens)"
        r")\b",
        re.I,
    )
    distinct_mentions: set[str] = set()
    resolved_accns: set[str] = set()
    for m in statute_pat.finditer(cleaned):
        cand = norm_ws(m.group(1))
        cl = cand.lower()
        if cl in ("loven", "lovens", "denne lov", "nærværende lov"):
            continue
        # Normalize canonical identity so "taxiloven, lov nr. 1538 ..." counts carefully
        accn, terr_skip = resolve_external_phrase(
            cand,
            registry,
            source_territory=source_territory,
            indl_anordning_laws=anordning_laws,
            source_is_secondary=True,
        )
        if terr_skip:
            distinct_mentions.add(f"TERR:{norm_title(cand)}")
        elif accn and accn != doc_accn:
            distinct_mentions.add(f"ACCN:{accn}")
            resolved_accns.add(accn)
        else:
            # Unresolved distinct statute phrase still counts!
            # Avoid double-counting appositive "taxiloven, lov nr. 1538 ..." right after a resolved act
            pre_m = cleaned[max(0, m.start() - 4): m.start()]
            if re.match(r"^lov\s+nr\.", cl) and "," in pre_m and len(distinct_mentions) >= 1:
                continue
            distinct_mentions.add(f"UNRES:{norm_title(cand)}")

    parent_accn: str | None = None
    if len(distinct_mentions) == 1 and len(resolved_accns) == 1:
        parent_accn = next(iter(resolved_accns))

    return parent_accn, anordning_laws, distinct_mentions


def split_multi_law_group(
    g_text: str,
    has_prefix_scope: bool,
    has_postfix_scope: bool,
) -> list[tuple[str, str]]:
    """
    Syntactically split a coordinated citation group when it spans two laws in a
    single sentence:
      - Case A: Prefix law + Postfix law with 'jf.' inside:
          'denne lovs § 12, stk. 6, jf. § 345, stk. 12, nr. 4 og 6, i lov om ...'
          'Overgangslovens § 86, jf. § 7, stk. 3, § 66 a, stk. 4, ... i lov om ...'
        -> split at top-level 'jf.' into ('prefix', left) and ('postfix', right).
      - Case B: Prefix law + Postfix law with 'og'/'eller' inside:
          'Selskabslovens §§ 133 og 144-149 og § 74, § 78, stk. 5, ..., og § 194 i lov om ...'
          'lovens § 85 e, ..., og § 87 b, stk. 3, og § 11, stk. 7, i bekendtgørelse ...'
          'denne lovs § 9 eller § 7 c i lov om kreditaftaler'
        -> split at the boundary between the prefix sub-list and the postfix sub-list!
      - Case C: No prefix law, Postfix law present, AND double top-level 'og'/'eller'
        between §-entries (e.g. '§ 15, stk. 2, § 39, § 42, stk. 3, eller § 54, stk. 1-5, eller § 4, stk. 1, i lov om ...'):
        -> everything before the final separating conjunction is ('internal', left),
           tail is ('postfix', right).
    Returns list of (side_tag, sub_group_text) where side_tag in ('prefix', 'postfix', 'internal', 'whole').
    """
    if has_prefix_scope and has_postfix_scope:
        # Case A: split at top-level ", jf." / "jf." followed by §
        m_jf = re.search(r"^(.*?)[\s,]+jfr?\.\s+(§§?.*)$", g_text, re.I)
        if m_jf:
            return [("prefix", m_jf.group(1).strip().rstrip(",")), ("postfix", m_jf.group(2).strip())]

        # Find all top-level conjunction boundaries before a §/§§ symbol
        conj_matches = list(re.finditer(r"(?:,\s*|\s+)(?:og|eller|samt)\s+(?=§§?\s*\d)", g_text, re.I))
        if len(conj_matches) >= 2:
            # Check if the first sub-list already starts with §§ ... og ... (e.g. "§§ 133 og 144-149 og § 74, ..., og § 194"):
            # If the FIRST conj is followed by multiple comma-separated § items ending in the LAST conj,
            # split at the FIRST conj; otherwise (e.g. "§ 85 e, § 86, og § 87 b, og § 11") split at the LAST conj!
            first_c = conj_matches[0]
            last_c = conj_matches[-1]
            left_of_first = g_text[: first_c.start()]
            between = g_text[first_c.end() : last_c.start()]
            if "," not in left_of_first and "," in between:
                cut = first_c
            else:
                cut = last_c
            return [
                ("prefix", g_text[: cut.start()].strip().rstrip(",")),
                ("postfix", g_text[cut.end() :].strip()),
            ]
        elif len(conj_matches) == 1:
            cut = conj_matches[0]
            return [
                ("prefix", g_text[: cut.start()].strip().rstrip(",")),
                ("postfix", g_text[cut.end() :].strip()),
            ]

    # Case C: No prefix scope, postfix scope present, double top-level conjunction before §
    # e.g. "§ 15, stk. 2, § 39, § 42, stk. 3, eller § 54, stk. 1-5, eller § 4, stk. 1" + " i lov om ..."
    if (not has_prefix_scope) and has_postfix_scope:
        conj_matches = list(re.finditer(r"(?:,\s*|\s+)(?:og|eller)\s+(?=§§?\s*\d)", g_text, re.I))
        if len(conj_matches) >= 2:
            # Only split when there is a repeated SAME conjunction (e.g. ", eller § X, eller § Y" or ", og § X, og § Y")
            # and the second-to-last conjunction is preceded by comma-separated § items (closing the first list)
            c_prev = conj_matches[-2]
            c_last = conj_matches[-1]
            w_prev = re.search(r"\b(og|eller)\b", c_prev.group(0), re.I).group(1).lower()
            w_last = re.search(r"\b(og|eller)\b", c_last.group(0), re.I).group(1).lower()
            # Ensure the clause between c_prev and c_last has only ONE § item (not a multi-item list)
            between = g_text[c_prev.end() : c_last.start()]
            if w_prev == w_last and "§" in between and between.count("§") <= 2 and "," in g_text[: c_prev.start()]:
                return [
                    ("internal", g_text[: c_last.start()].strip().rstrip(",")),
                    ("postfix", g_text[c_last.end() :].strip()),
                ]

    return [("whole", g_text)]


def extract_citations_from_doc(
    accn: str,
    stk_texts: list[dict],
    registry: dict,
    doc_type: str = "LBKH",
    parent_law_accn: str | None = None,
    source_territory: str = "DK",
    indl_anordning_laws: set[str] | None = None,
    doc_title: str = "",
) -> tuple[list[dict], list[dict], dict]:
    """
    Purely syntactic Layer 2 citation extractor (100% blind to target paragraph tables).
    Never peeks at any document's `paras` dictionary to filter or suppress faults.
    """
    is_bek = doc_type in ("BEKH", "BEKC", "BEKI")
    is_and = doc_type in ("ANDH", "ANDC", "ANDI")
    is_secondary = is_bek or is_and
    int_refs: list[dict] = []
    ext_refs: list[dict] = []
    int_seen: set[tuple[str, str, int]] = set()
    ext_seen: set[tuple[str, str, str, int]] = set()
    stats = Counter()

    # Paragraph-level syntactic anaphora memory for BEKH/ANDH:
    # maps para_num_key -> (ext_phrase, target_accn, territorial_skipped)
    # reset whenever we move to a new <Paragraf>!
    current_para_num: str | None = None
    para_ext_memory: dict[str, tuple[str, str | None, bool]] = {}

    for entry in stk_texts:
        raw_text = entry["text"]
        if RE_AMENDING_CLAUSE.search(raw_text):
            stats["skipped_amending_stks"] += 1
            continue
        if RE_REPEAL_CLAUSE.search(raw_text):
            stats["skipped_repeal_stks"] += 1
            continue

        text = norm_citation_text(strip_guillemets(raw_text))
        site = entry["site"]
        cur_para = entry["para"]

        if cur_para != current_para_num:
            current_para_num = cur_para
            para_ext_memory = {}

        cit_spans: list[tuple[int, int]] = []

        # Detect <Stk>-level numbered external list header (delegation / applicability / sanction lists)
        stk_list_ext_phrase: str | None = None
        stk_list_start: int = -1
        head_win = text[:700]
        m_dir = RE_STK_LIST_EXT_HEADER_DIRECT.search(head_win)
        if m_dir:
            hdr_cand = norm_ws(m_dir.group(1))
            colon_pos = head_win.rfind(":", m_dir.start(), m_dir.end())
            if hdr_cand.lower() in ("loven", "denne lov") and is_secondary:
                stk_list_ext_phrase = "lovens (enabling parent act)"
                stk_list_start = colon_pos + 1
            elif hdr_cand.lower() not in ("loven", "denne lov", "nærværende lov", "bekendtgørelsen", "denne bekendtgørelse"):
                stk_list_ext_phrase = hdr_cand
                stk_list_start = colon_pos + 1
        else:
            m_list_hdr = RE_STK_LIST_EXT_HEADER.search(head_win)
            if m_list_hdr and not RE_APPEAL_LIST_GUARD.search(m_list_hdr.group(0)):
                hdr_cand = norm_ws(m_list_hdr.group(1))
                colon_pos = head_win.rfind(":", m_list_hdr.start(), m_list_hdr.end())
                if hdr_cand.lower() not in ("loven", "denne lov", "nærværende lov", "bekendtgørelsen", "denne bekendtgørelse"):
                    stk_list_ext_phrase = hdr_cand
                    stk_list_start = colon_pos + 1
                elif is_secondary and hdr_cand.lower() in ("loven", "denne lov"):
                    stk_list_ext_phrase = "lovens (enabling parent act)"
                    stk_list_start = colon_pos + 1

        # Detect BEKH single-sentence delegation clause ("Ministerens beføjelser efter § ... delegeres til ...")
        is_bek_delegation_stk = is_secondary and has_bek_delegation_clause(text)

        # Sentence-level external law tracking (only within same sentence, never across finite verbs!)
        last_ext_phrase: str | None = None
        last_ext_accn: str | None = None
        last_ext_end: int = -1
        last_ext_is_lovens: bool = False

        def emit_resolved(
            sub_items: list[tuple[str, int, bool]],
            scope_kind: str,
            ext_p: str,
            forced_accn: str | None,
            hist_tail: str,
            gm_start: int,
            gm_end: int,
            pre_w: str,
        ) -> None:
            nonlocal last_ext_phrase, last_ext_accn, last_ext_end, last_ext_is_lovens

            # Skip explicit historical qualifiers ("efter den tidligere gældende § 131, stk. 2")
            if site != "Indledning (hjemmel)" and RE_HIST_PRE_QUAL.search(pre_w):
                stats["historical_qual_skipped"] += len(sub_items)
                return

            if scope_kind == "external":
                if hist_tail and RE_TERRITORIAL_EXT.match(hist_tail):
                    stats["territorial_version_skipped"] += len(sub_items)
                    for pk, _, _ in sub_items:
                        para_ext_memory[pk] = (ext_p, None, True)
                    last_ext_phrase = ext_p
                    last_ext_accn = None
                    last_ext_end = gm_end
                    return

                if hist_tail and site != "Indledning (hjemmel)":
                    m_hlbk = RE_HIST_LBK_QUAL.match(hist_tail)
                    if m_hlbk:
                        kind_s = (m_hlbk.group(1) or m_hlbk.group(4) or "").lower()
                        num_s = int(m_hlbk.group(2) or m_hlbk.group(5))
                        yr_s = int(m_hlbk.group(3) or m_hlbk.group(6))
                        kind_code = "LBK" if kind_s == "lovbekendtgørelse" else ("BEK" if kind_s == "bekendtgørelse" else "LOV")
                        # Only treat "jf. bekendtgørelse nr. N" as a version pin when ext_p itself is a bekendtgørelse
                        # (not when a statute citation like "sundhedslovens § 140 a, jf. bekendtgørelse nr. 710" cross-references an implementing order!)
                        if kind_code == "BEK" and "bekendtgørelse" not in ext_p.lower():
                            pass
                        else:
                            pinned_accn = registry["by_num_year"].get((kind_code, num_s, yr_s))
                            if pinned_accn is None:
                                stats["historical_lbk_skipped"] += len(sub_items)
                                last_ext_phrase = ext_p
                                last_ext_accn = None
                                last_ext_end = gm_end
                                return
                            else:
                                forced_accn = pinned_accn

                last_ext_phrase = ext_p
                last_ext_end = gm_end
                if forced_accn is not None:
                    target_accn, terr_skip = forced_accn, False
                elif ext_p == "lovens (enabling parent act)":
                    target_accn, terr_skip = parent_law_accn, False
                else:
                    target_accn, terr_skip = resolve_external_phrase(
                        ext_p,
                        registry,
                        source_territory=source_territory,
                        indl_anordning_laws=indl_anordning_laws,
                        source_is_secondary=is_secondary,
                    )

                if terr_skip:
                    stats["territorial_version_skipped"] += len(sub_items)
                    last_ext_accn = None
                    for pk, _, _ in sub_items:
                        para_ext_memory[pk] = (ext_p, None, True)
                    return

                last_ext_accn = target_accn
                if target_accn == accn:
                    scope_kind = "internal"
                    stats["self_by_title"] += len(sub_items)
                elif target_accn is not None:
                    for p_key, s_num, is_rng in sub_items:
                        para_ext_memory[p_key] = (ext_p, target_accn, False)
                        k = (site, target_accn, p_key, s_num)
                        if k not in ext_seen:
                            ext_seen.add(k)
                            ext_refs.append({
                                "site": site,
                                "targetAccn": target_accn,
                                "targetPara": p_key,
                                "targetStk": s_num,
                                "isRange": is_rng,
                                "phrase": ext_p[:80],
                                "snippet": norm_ws(text[max(0, gm_start - 45) : min(len(text), gm_end + 65)])[:180],
                            })
                    stats["ext_resolved"] += len(sub_items)
                    return
                else:
                    for p_key, _, _ in sub_items:
                        para_ext_memory[p_key] = (ext_p, None, False)
                    stats["ext_unresolved"] += len(sub_items)
                    return

            if scope_kind == "internal":
                # Skip explicit annex-internal section refs ("§ 3 i bilag 1 til denne bekendtgørelse")
                # because <Bilag> is excluded from body <Paragraf> BSTs.
                if hist_tail and re.match(r"^\s*,?\s*i\s+bilag\s+(?:\d+|[IVXLCDM]+|[A-Z])\b", hist_tail, re.I):
                    stats["annex_ref_skipped"] += len(sub_items)
                    return

                # Check if post_tail right after this internal citation pins a historical amending act
                # ("som affattet ved lov nr. 1716 af 27. december 2018")
                if hist_tail and site != "Indledning (hjemmel)" and RE_HIST_LBK_QUAL.match(hist_tail):
                    stats["historical_lbk_skipped"] += len(sub_items)
                    return

                # Syntactic guard: skip if immediately preceded by non-DK instrument/repeal trigger
                if RE_NON_DK_CONTEXT.search(pre_w[-70:]):
                    stats["ext_unresolved"] += len(sub_items)
                    return

                for p_key, s_num, is_rng in sub_items:
                    k = (site, p_key, s_num)
                    if k not in int_seen:
                        int_seen.add(k)
                        int_refs.append({
                            "site": site,
                            "targetPara": p_key,
                            "targetStk": s_num,
                            "isRange": is_rng,
                            "snippet": norm_ws(text[max(0, gm_start - 45) : min(len(text), gm_end + 65)])[:180],
                        })
                stats["int_extracted"] += len(sub_items)

        for gm in RE_CIT_GROUP.finditer(text) if "§" in text else ():
            cit_spans.append((gm.start(), gm.end()))
            g_text = gm.group(1)

            pre_start = max(0, gm.start() - 180)
            pre_win = text[pre_start : gm.start()]
            # Sentence break: period followed by space + uppercase letter OR §!
            sent_breaks = list(re.finditer(
                r"(?<!jf)(?<!jfr)(?<!nr)(?<!stk)(?<!pkt)(?<!litra)(?<!af)(?<!ca)(?<!bl\.a)(?<!f\.eks)(?<!m\.v)(?<!m\.m)\.\s+(?:[A-ZÆØÅ]|§)",
                pre_win,
            ))
            if sent_breaks:
                cut_offset = sent_breaks[-1].end() - 1
                pre_win = pre_win[cut_offset:]
                if last_ext_end < pre_start + sent_breaks[-1].end():
                    last_ext_phrase = None
                    last_ext_accn = None
                    last_ext_is_lovens = False

            # Extend post_win up to the end of the current sentence (max 3500 chars)
            # so long delegation enumerations (B20230051905, B20250078705, B20260118205)
            # reach their trailing "i lov om ...".
            raw_post = text[gm.end() : min(len(text), gm.end() + 3500)]
            m_post_sent = re.search(
                r"(?<!jf)(?<!jfr)(?<!nr)(?<!stk)(?<!pkt)(?<!litra)(?<!af)(?<!ca)(?<!bl\.a)(?<!f\.eks)(?<!m\.v)(?<!m\.m)\.\s+(?:[A-ZÆØÅ]|§)",
                raw_post,
            )
            post_win = raw_post[: m_post_sent.start() + 1] if m_post_sent else raw_post

            items = parse_items_in_group(g_text)
            if not items:
                continue

            # --- Determine prefix markers ---
            is_bare_lov_pre = (
                bool(re.search(r"(?<![a-zæøå\-])lovens\s*$", pre_win, re.I))
                and not re.search(r"(?:denne|nærværende)\s+lovs\s*$", pre_win, re.I)
            )
            is_bare_lov_post = bool(re.match(r"^\s*,?\s*i\s+loven\b", post_win, re.I))
            is_denne_lov_in_bek_pre = is_secondary and bool(
                re.search(r"(?:denne|nærværende)\s+lovs\s*$", pre_win, re.I)
            )
            is_denne_lov_in_bek_post = is_secondary and bool(
                re.match(r"^\s*,?\s*i\s+(?:denne|nærværende)\s+lov\b", post_win, re.I)
            )
            is_bek_explicit_self_pre = is_bek and bool(re.search(r"denne\s+bekendtgørelses\s*$", pre_win, re.I))
            is_bek_bare_pre = is_bek and bool(re.search(r"(?<![a-zæøå\-])bekendtgørelsens\s*$", pre_win, re.I)) and not is_bek_explicit_self_pre
            is_bek_self_pre = is_bek_explicit_self_pre or (
                is_bek_bare_pre
                and not (
                    stk_list_ext_phrase is not None
                    and gm.start() >= stk_list_start
                    and "bekendtgørelse" in stk_list_ext_phrase.lower()
                )
            )
            is_bek_ext_list_bek_pre = (
                is_bek_bare_pre
                and stk_list_ext_phrase is not None
                and gm.start() >= stk_list_start
                and "bekendtgørelse" in stk_list_ext_phrase.lower()
            )
            is_bek_self_post = is_bek and bool(
                re.match(r"^\s*,?\s*i\s+(?:denne\s+bekendtgørelse|bekendtgørelsen(?!\s+om\b))\b", post_win, re.I)
            )
            is_and_self_pre = is_and and bool(
                re.search(r"(?:denne\s+anordnings|(?<![a-zæøå\-])anordningens)\s*$", pre_win, re.I)
            )
            is_and_self_post = is_and and bool(
                re.match(r"^\s*,?\s*i\s+(?:denne\s+anordning|anordningen(?!\s+om\b))\b", post_win, re.I)
            )
            is_act_self_pre = (not is_secondary) and bool(RE_INTERNAL_PREFIX.search(pre_win))
            is_act_self_post = (not is_secondary) and bool(RE_INTERNAL_POSTFIX.search(post_win))

            # Check STRONG prefix scope ONLY (possessive / internal / bare lovens — NEVER RE_PREFIX_EXT/BARE_LOV
            # before RE_POSTFIX_EXT, so trailing law names from previous clauses never override explicit postfix!)
            prefix_scope: tuple[str, str, str | None] | None = None
            if is_bek_self_pre or is_and_self_pre or is_act_self_pre:
                prefix_scope = ("internal", "", None)
            elif is_bek_ext_list_bek_pre:
                prefix_scope = ("external", stk_list_ext_phrase or "external bekendtgørelse", None)
            elif is_denne_lov_in_bek_pre:
                prefix_scope = ("external", "denne lovs (inside BEKH)", None)
            elif is_secondary and is_bare_lov_pre:
                if stk_list_ext_phrase is not None and gm.start() >= stk_list_start:
                    prefix_scope = ("external", stk_list_ext_phrase, None)
                else:
                    prefix_scope = ("external", "lovens (enabling parent act)", parent_law_accn)
            else:
                m_pp = RE_PREFIX_POSSESSIVE.search(pre_win)
                if m_pp:
                    prefix_scope = ("external", m_pp.group(1), None)

            # Check postfix external/internal scope
            postfix_scope: tuple[str, str, str | None, str] | None = None
            if is_bek_self_post or is_and_self_post or is_act_self_post:
                postfix_scope = ("internal", "", None, post_win)
            elif is_denne_lov_in_bek_post:
                postfix_scope = ("external", "denne lov (inside BEKH)", None, post_win)
            elif is_secondary and is_bare_lov_post:
                if stk_list_ext_phrase is not None and gm.start() >= stk_list_start:
                    postfix_scope = ("external", stk_list_ext_phrase, None, post_win)
                else:
                    postfix_scope = ("external", "lovens (enabling parent act)", parent_law_accn, post_win)
            else:
                m_post = RE_POSTFIX_EXT.match(post_win)
                if m_post:
                    cand = norm_ws(m_post.group(1))
                    tail = post_win[m_post.end() :]
                    if cand.lower() in ("loven", "denne lov", "nærværende lov"):
                        if is_secondary:
                            if stk_list_ext_phrase is not None and gm.start() >= stk_list_start:
                                postfix_scope = ("external", stk_list_ext_phrase, None, tail)
                            else:
                                postfix_scope = ("external", cand, parent_law_accn, tail)
                        else:
                            postfix_scope = ("internal", "", None, tail)
                    else:
                        postfix_scope = ("external", cand, None, tail)
                else:
                    enum_hit = find_trailing_enum_law(post_win)
                    if enum_hit is not None:
                        cand, tail = enum_hit
                        postfix_scope = ("external", cand, None, tail)
                    if postfix_scope is None:
                        m_trail = RE_TRAILING_OM_LAW.match(post_win)
                        if (
                            m_trail
                            and not RE_FINITE_VERB.search(post_win[: m_trail.start(1)])
                            and not re.search(r"\b(?:denne\s+lov|denne\s+bekendtgørelse)\b", m_trail.group(0), re.I)
                        ):
                            cand = norm_ws(m_trail.group(1))
                            tail = post_win[m_trail.end() :]
                            if cand.lower() not in ("loven", "denne lov", "nærværende lov"):
                                postfix_scope = ("external", cand, None, tail)

            # Fallback prefix checks ONLY when no strong prefix AND no postfix matched!
            if prefix_scope is None and postfix_scope is None:
                m_pe = RE_PREFIX_EXT.search(pre_win)
                if m_pe:
                    if re.search(r"som\s+sat\s+i\s+kraft", m_pe.group(0), re.I):
                        stats["territorial_version_skipped"] += len(items)
                        continue
                    prefix_scope = ("external", norm_ws(m_pe.group(1)), None)
                else:
                    m_bl = RE_PREFIX_BARE_LOV.search(pre_win)
                    if m_bl:
                        if re.search(r"som\s+sat\s+i\s+kraft", m_bl.group(0), re.I):
                            stats["territorial_version_skipped"] += len(items)
                            continue
                        prefix_scope = ("external", norm_ws(m_bl.group(1)), None)

            # --- Multi-law single-sentence split! ---
            # Trigger when BOTH prefix and postfix scopes exist and differ,
            # OR when a double conjunction separates an internal list from an external tail.
            has_pre = prefix_scope is not None
            has_post = postfix_scope is not None and postfix_scope[0] == "external"
            if has_pre and has_post and (
                prefix_scope[0] != postfix_scope[0]
                or norm_title(prefix_scope[1]) != norm_title(postfix_scope[1])
            ):
                splits = split_multi_law_group(g_text, has_prefix_scope=True, has_postfix_scope=True)
                if len(splits) > 1:
                    stats["multi_law_splits"] += 1
                    for side_tag, sub_g in splits:
                        sub_items = parse_items_in_group(sub_g)
                        if not sub_items:
                            continue
                        if side_tag == "prefix":
                            emit_resolved(
                                sub_items, prefix_scope[0], prefix_scope[1], prefix_scope[2],
                                "", gm.start(), gm.end(), pre_win,
                            )
                        else:
                            emit_resolved(
                                sub_items, postfix_scope[0], postfix_scope[1], postfix_scope[2],
                                postfix_scope[3], gm.start(), gm.end(), pre_win,
                            )
                    continue
            elif (not has_pre) and has_post:
                # Special inline external jf. inside a continuing internal list:
                # e.g. "§§ 34, 36, ..., § 67 jf. § 73 i lov om offentlige veje, § 68, stk. 1, og § 69, stk. 3"
                # Detected purely syntactically because the list continues with ", § N" right after "i <EXT_LAW>"!
                m_inline_jf = (
                    re.search(r"^(.*?)[\s,]+jfr?\.\s+(§§?.*)$", g_text, re.I)
                    if re.match(r"^\s*,\s*(?:og\s+|eller\s+)?§§?\s*\d", postfix_scope[3])
                    else None
                )
                if m_inline_jf:
                    stats["multi_law_splits"] += 1
                    left_items = parse_items_in_group(m_inline_jf.group(1).strip().rstrip(","))
                    right_items = parse_items_in_group(m_inline_jf.group(2).strip())
                    if left_items:
                        emit_resolved(left_items, "internal", "", None, "", gm.start(), gm.end(), pre_win)
                    if right_items:
                        emit_resolved(
                            right_items, postfix_scope[0], postfix_scope[1], postfix_scope[2],
                            postfix_scope[3], gm.start(), gm.end(), pre_win,
                        )
                    continue
                splits = split_multi_law_group(g_text, has_prefix_scope=False, has_postfix_scope=True)
                if len(splits) > 1:
                    stats["multi_law_splits"] += 1
                    for side_tag, sub_g in splits:
                        sub_items = parse_items_in_group(sub_g)
                        if not sub_items:
                            continue
                        if side_tag == "internal":
                            emit_resolved(
                                sub_items, "internal", "", None,
                                "", gm.start(), gm.end(), pre_win,
                            )
                        else:
                            emit_resolved(
                                sub_items, postfix_scope[0], postfix_scope[1], postfix_scope[2],
                                postfix_scope[3], gm.start(), gm.end(), pre_win,
                            )
                    continue

            # --- Standard single-scope resolution ---
            scope = "internal"
            ext_phrase = ""
            forced_target_accn: str | None = None
            hist_lbk_tail = post_win

            if prefix_scope is not None:
                scope, ext_phrase, forced_target_accn = prefix_scope
                if scope == "internal":
                    last_ext_phrase = None
                    last_ext_accn = None
                    last_ext_is_lovens = False
                elif ext_phrase == "lovens (enabling parent act)" or ext_phrase.lower() == "anordningens":
                    last_ext_is_lovens = True
            elif postfix_scope is not None:
                scope, ext_phrase, forced_target_accn, hist_lbk_tail = postfix_scope
                if scope == "internal":
                    last_ext_phrase = None
                    last_ext_accn = None
                    last_ext_is_lovens = False
            else:
                # Contextual syntactic inheritance (strictly blind to target tables!)
                gap = text[last_ext_end : gm.start()] if last_ext_end >= 0 else ""

                # 1. Tight same-sentence coordination with NO finite verb barrier
                #    e.g. "efter lovens § 33, stk. 1, eller påbud efter § 41, stk. 1"
                #    or "skatteforvaltningslovens § 13 om ... og §§ 40-46"
                m_coord_noun = (
                    re.search(r"(?:,|og|eller|samt)\s+([a-zæøå\-]{2,30})\s+(?:efter|i|fra)\s+$", pre_win, re.I)
                    if is_secondary
                    else None
                )
                coord_noun_ok = False
                if m_coord_noun:
                    w_cand = m_coord_noun.group(1).lower()
                    # Reject finite verbs and Danish passive -es verbs ("forlænges", "meddeles", etc.)
                    if not RE_FINITE_VERB.fullmatch(w_cand) and not (
                        w_cand.endswith("es") and w_cand not in ("proces", "succes")
                    ):
                        coord_noun_ok = True
                if (
                    last_ext_phrase is not None
                    and 0 <= gm.start() - last_ext_end <= 110
                    and not RE_FINITE_VERB.search(gap)
                    and not re.search(
                        r"\b(?:denne\s+lov|denne\s+bekendtgørelse|bekendtgørelsen|jf\.\s+dog|jfr\.\s+dog)\b",
                        gap,
                        re.I,
                    )
                    and (
                        re.search(r"(?:,|og|eller|samt|idet|herunder)\s*(?:bestemmelserne\s+i\s+)?$", pre_win, re.I)
                        or coord_noun_ok
                    )
                ):
                    ext_phrase = last_ext_phrase
                    forced_target_accn = last_ext_accn
                    scope = "external"

                # 2. BEKH rate-adjustment bullet pattern ("1) Det i lovens § 28, stk. 3 nævnte ... kr., jf. § 29, stk. 1.")
                elif (
                    is_secondary
                    and last_ext_is_lovens
                    and 0 <= gm.start() - last_ext_end <= 130
                    and re.search(r"(?:kr\.|beløb|sats|forhøjes|nedsættes|reguleres)[^.]{0,45}jfr?\.\s*$", pre_win, re.I)
                ):
                    ext_phrase = "lovens (enabling parent act)"
                    forced_target_accn = parent_law_accn
                    scope = "external"

                # 3. <Stk>-level numbered external delegation/applicability list
                elif stk_list_ext_phrase is not None and gm.start() >= stk_list_start:
                    ext_phrase = stk_list_ext_phrase
                    scope = "external"
                    if ext_phrase == "lovens (enabling parent act)":
                        forced_target_accn = parent_law_accn

                # 4. BEKH single-sentence ministerial delegation clause
                elif is_bek_delegation_stk:
                    ext_phrase = "lovens (enabling parent act)"
                    forced_target_accn = parent_law_accn
                    scope = "external"

                # 5. Same-paragraph anaphoric repetition in BEKH/ANDH:
                #    e.g. § 21, stk. 2 cites "§§ 125, 128, § 128 b ... i lov om social service",
                #    then § 21, stk. 3 repeats "§§ 125, 128, § 128 b ..." bare!
                elif is_secondary and para_ext_memory and all(pk in para_ext_memory for pk, _, _ in items):
                    mem_vals = {para_ext_memory[pk] for pk, _, _ in items}
                    if len(mem_vals) == 1:
                        m_phrase, m_accn, m_terr = next(iter(mem_vals))
                        if m_terr:
                            stats["territorial_version_skipped"] += len(items)
                            continue
                        ext_phrase = m_phrase
                        forced_target_accn = m_accn
                        scope = "external"
                        stats["bek_para_anaphora"] += len(items)

                else:
                    # 6. Immediate clause right before citation naming an external statute
                    #    STRICT verb barrier: NEVER cross a finite verb or another § citation!
                    pre_tail = pre_win[-75:]
                    m_same_sent = re.search(
                        r"\b(lov\s+nr\.\s*\d+\s+af\s+(?:den\s+)?\d+\.\s*[a-zæøå]+\s+\d{4}|"
                        r"lov\s+af\s+(?:den\s+)?\d+\.\s*[a-zæøå]+\s+\d{4}|"
                        r"bekendtgørelsen?\s+(?:om|nr\.)\s+[^.,;()]{3,65}|"
                        rf"{COMPOUND_BEK_STEM}n|"
                        r"(?:kongelig\s+)?anordning\s+(?:om|nr\.)\s+[^.,;()]{3,65}|"
                        r"(?:eu|ef|eøf)-?(?:forordning|direktiv)|"
                        r"(?:den\s+)?(?:nævnte|samme|ovennævnte|sidstnævnte|tidligere|hidtil\s+gældende)\s+lov|"
                        rf"{COMPOUND_LOV_STEM}(?:en|ens))\b",
                        pre_tail,
                        re.I,
                    )
                    if m_same_sent:
                        after_law = pre_tail[m_same_sent.end() :]
                        if (
                            "§" not in after_law
                            and ":" not in after_law
                            and not re.search(r"\b\d+\)", after_law)
                            and not RE_FINITE_VERB.search(after_law)
                            and not re.search(
                                r",\s*(?:at|der|som|hvis|når|hvor|mens|fordi|selv\s+om|uden\s+at)\b",
                                after_law,
                                re.I,
                            )
                            and not re.search(
                                r"\b(?:bestemme|fastsætte|fravige|beslutte|meddele|træffe|udstede|pålægge|"
                                r"påbyde|forbyde|tillade|godkende|bevilge|inddrage|tilbagekalde|ophæve|"
                                r"ændre|forlænge|undtage|fritage|kræve|anvende|bruge|overføre|delegere|henlægge)\b",
                                after_law,
                                re.I,
                            )
                            and not re.search(
                                r"\b(?:denne\s+lov|nærværende\s+lov|denne\s+bekendtgørelse|jf\.\s+dog|jfr\.\s+dog|"
                                r"straffes\s+(?:med\s+bøde\s+)?(?:den,\s+der\s+)?overtræde|for\s+overtrædelse\s+af|overtrædelse\s+af|"
                                r"straffelovens\s+5\.\s+kapitel|højere\s+straf\s+er\s+forskyldt)\b",
                                pre_tail,
                                re.I,
                            )
                        ):
                            cand = norm_ws(m_same_sent.group(1))
                            if cand.lower() not in ("loven", "lovens", "bekendtgørelsen", "bekendtgørelsens"):
                                ext_phrase = cand
                                scope = "external"

            emit_resolved(items, scope, ext_phrase, forced_target_accn, hist_lbk_tail, gm.start(), gm.end(), pre_win)

        # Intra-paragraph bare "stk. N" references (outside any § citation group)
        if "stk." in text.lower():
            for sm in RE_INTRA_STK.finditer(text):
                if any(a - 5 <= sm.start() <= b + 20 for a, b in cit_spans):
                    continue
                pre_s = text[max(0, sm.start() - 180) : sm.start()]
                # Trim pre_s to current sentence
                sb_s = list(re.finditer(r"(?<!jf)(?<!jfr)(?<!nr)(?<!stk)(?<!pkt)\.\s+[A-ZÆØÅ]", pre_s))
                if sb_s:
                    pre_s = pre_s[sb_s[-1].end() - 1 :]
                if (
                    "§" in pre_s[-45:]
                    or RE_NON_DK_CONTEXT.search(pre_s)
                    or re.search(
                        r"\b(?:artikel|art\.|kapitel|bilag|punkt|pkt\.|samme\s+lov|nævnte\s+lov|bekendtgørelse|[a-zæøå\-]{3,}lov(?:en|ens))\b",
                        pre_s[-90:],
                        re.I,
                    )
                ):
                    continue
                stk_nums = parse_stk_block(sm.group(1))
                for sn in stk_nums:
                    if sn <= 0:
                        continue
                    k = (site, cur_para, sn)
                    if k not in int_seen:
                        int_seen.add(k)
                        int_refs.append({
                            "site": site,
                            "targetPara": cur_para,
                            "targetStk": sn,
                            "isRange": False,
                            "snippet": norm_ws(text[max(0, sm.start() - 45) : min(len(text), sm.end() + 65)])[:180],
                        })
                        stats["intra_stk_extracted"] += 1

    return int_refs, ext_refs, dict(stats)


# ---------------------------------------------------------------------------
# Main corpus parsing driver
# ---------------------------------------------------------------------------

def parse_corpus(
    limit: int | None = None,
    accns_filter: set[str] | None = None,
    out_path: Path = DEFAULT_OUT_PATH,
    manifest_path: Path = MANIFEST_PATH,
    xml_dir: Path = XML_DIR,
    html_fallback_dir: Path = HTML_FALLBACK_DIR,
    allow_missing: bool = False,
) -> dict:
    if not manifest_path.exists():
        raise SystemExit(f"No manifest found at {manifest_path}")
    manifest = json.loads(manifest_path.read_text(encoding="utf-8"))
    files = manifest["files"]
    if accns_filter:
        files = [f for f in files if f["accn"] in accns_filter]
    if limit:
        files = files[:limit]

    print(f"[parse {PARSER_VERSION}] Pass 1: Parsing structure & metadata for {len(files)} documents...")
    raw_docs: list[dict] = []
    missing_files: list[str] = []
    mode_counts = Counter()

    for f in files:
        accn = f["accn"]
        xml_path = xml_dir / f["filename"]
        if not xml_path.exists():
            missing_files.append(str(xml_path))
            if not allow_missing:
                raise FileNotFoundError(f"Missing required corpus XML file for {accn}: {xml_path}")
            continue
        raw_bytes = xml_path.read_bytes()
        root = ET.fromstring(raw_bytes)
        meta_refs = parse_meta_refs(root)

        if f.get("has_xml_body", b"<DokumentIndhold" in raw_bytes):
            paras, stk_texts, anomalies = parse_xml_body(root)
            parse_mode = "xml"
        else:
            fb_name = f.get("html_fallback")
            if fb_name and (html_fallback_dir / fb_name).exists():
                paras, stk_texts, anomalies, parse_mode = parse_html_fallback(html_fallback_dir / fb_name)
            else:
                paras, stk_texts, anomalies, parse_mode = {}, [], ["missing_body"], "meta_only"

        indl_el = root.find(".//Indledning")
        indl_txt = norm_ws(text_without_nota(indl_el)) if indl_el is not None else ""
        has_staged_note, staged_excerpt = detect_staged_entry_note(indl_txt)
        udelades_paras = sorted([pk for pk, pinfo in paras.items() if pinfo.get("udelades")])
        has_udelades = bool(udelades_paras)
        territory = detect_territory(f["title"], f.get("popularTitle", "") or "", indl_txt)

        mode_counts[parse_mode] += 1
        raw_docs.append({
            "accn": accn,
            "eli": f["retsinfoLink"],
            "docType": f["documentTypeEliCode"],
            "shortName": f["shortName"],
            "title": f["title"],
            "popularTitle": f.get("popularTitle", "") or "",
            "ressort": f.get("ressortName", "") or "",
            "sha256": f["sha256"],
            "parseMode": parse_mode,
            "territory": territory,
            "hasStagedEntryNote": has_staged_note,
            "stagedEntryNote": staged_excerpt,
            "hasUdelades": has_udelades,
            "udeladesParas": udelades_paras,
            "metaRefs": meta_refs,
            "paras": paras,
            "stkTexts": stk_texts,
            "indledning": indl_txt,
            "anomalies": anomalies,
        })

    print(f"[parse {PARSER_VERSION}] Pass 1 done. Modes: {dict(mode_counts)}")
    print(f"[parse {PARSER_VERSION}] Pass 2: Building territorial law registry & extracting citations...")
    registry = build_law_registry(raw_docs)
    unambiguous_names = sum(1 for v in registry["by_name"].values() if v is not None)
    ambiguous_names = sum(1 for v in registry["by_name"].values() if v is None)
    print(
        f"[parse {PARSER_VERSION}] Registry: {unambiguous_names} unambiguous DK names, "
        f"{len(registry['by_name_fo'])} FO keys, {len(registry['by_name_gl'])} GL keys, "
        f"{ambiguous_names} ambiguous"
    )

    total_stats = Counter()
    parsed_docs = []
    total_paras = 0
    total_repealed_paras = 0
    total_meta_refs = 0
    total_int_refs = 0
    total_ext_refs = 0
    docs_staged_note = 0
    docs_udelades = 0

    for doc in raw_docs:
        parent_law_accn: str | None = None
        indl_anordning_laws: set[str] = set()
        if doc["docType"] in ("BEKH", "BEKC", "BEKI", "ANDH", "ANDC", "ANDI") and doc["indledning"]:
            parent_law_accn, indl_anordning_laws, _ = analyze_indledning_enabling_laws(
                doc["indledning"],
                registry,
                doc["accn"],
                doc["territory"],
            )
            if parent_law_accn:
                total_stats["bek_parent_resolved"] += 1
            if indl_anordning_laws:
                total_stats["bek_territorial_anordning_docs"] += 1

        int_refs, ext_refs, st = extract_citations_from_doc(
            doc["accn"],
            doc["stkTexts"],
            registry,
            doc_type=doc["docType"],
            parent_law_accn=parent_law_accn,
            source_territory=doc["territory"],
            indl_anordning_laws=indl_anordning_laws,
            doc_title=doc["title"],
        )

        # Verify BEKH / ANDH enabling authority ("hjemmel") citations in <Indledning>
        if doc["docType"] in ("BEKH", "ANDH") and doc["indledning"] and "§" in doc["indledning"]:
            _, indl_ext, _ = extract_citations_from_doc(
                doc["accn"],
                [{"para": "0", "stk": 0, "site": "Indledning (hjemmel)", "text": doc["indledning"]}],
                registry,
                doc_type=doc["docType"],
                parent_law_accn=parent_law_accn,
                source_territory=doc["territory"],
                indl_anordning_laws=indl_anordning_laws,
                doc_title=doc["title"],
            )
            if indl_ext:
                ext_refs.extend(indl_ext)
                total_stats["bek_hjemmel_refs"] += len(indl_ext)

        for k, v in st.items():
            total_stats[k] += v

        n_p = len(doc["paras"])
        n_rep = sum(1 for p in doc["paras"].values() if p["status"] == "repealed")
        total_paras += n_p
        total_repealed_paras += n_rep
        total_meta_refs += len(doc["metaRefs"])
        total_int_refs += len(int_refs)
        total_ext_refs += len(ext_refs)
        if doc["hasStagedEntryNote"]:
            docs_staged_note += 1
        if doc["hasUdelades"]:
            docs_udelades += 1

        parsed_docs.append({
            "accn": doc["accn"],
            "eli": doc["eli"],
            "docType": doc["docType"],
            "shortName": doc["shortName"],
            "title": doc["title"],
            "popularTitle": doc["popularTitle"],
            "ressort": doc["ressort"],
            "sha256": doc["sha256"],
            "parseMode": doc["parseMode"],
            "territory": doc["territory"],
            "hasStagedEntryNote": doc["hasStagedEntryNote"],
            "stagedEntryNote": doc["stagedEntryNote"],
            "hasUdelades": doc["hasUdelades"],
            "udeladesParas": doc["udeladesParas"],
            "metaRefs": doc["metaRefs"],
            "paras": doc["paras"],
            "intRefs": int_refs,
            "extRefs": ext_refs,
            "anomalies": doc["anomalies"],
        })

    summary = {
        "parser_version": PARSER_VERSION,
        "documents": len(parsed_docs),
        "parse_modes": dict(mode_counts),
        "total_paragraphs": total_paras,
        "repealed_paragraphs": total_repealed_paras,
        "docs_with_staged_entry_note": docs_staged_note,
        "docs_with_udelades": docs_udelades,
        "total_meta_refs": total_meta_refs,
        "total_int_refs": total_int_refs,
        "total_ext_refs": total_ext_refs,
        "extractor_stats": dict(total_stats),
    }
    out = {"summary": summary, "documents": parsed_docs}
    if out_path:
        out_path.parent.mkdir(parents=True, exist_ok=True)
        tmp = out_path.with_suffix(".json.tmp")
        tmp.write_text(json.dumps(out, ensure_ascii=False), encoding="utf-8")
        tmp.replace(out_path)
        print(f"[parse {PARSER_VERSION}] Saved -> {out_path}")
    print(f"[parse {PARSER_VERSION}] Summary: {json.dumps(summary, ensure_ascii=False, indent=2)}")
    return out


def main() -> None:
    ap = argparse.ArgumentParser(description=f"Parser {PARSER_VERSION} for Danish Lex Dania XML corpus")
    ap.add_argument("--limit", type=int, default=0)
    ap.add_argument("--out", type=Path, default=DEFAULT_OUT_PATH)
    ap.add_argument("--manifest", type=Path, default=MANIFEST_PATH)
    args = ap.parse_args()
    parse_corpus(limit=args.limit or None, out_path=args.out, manifest_path=args.manifest)


if __name__ == "__main__":
    main()
