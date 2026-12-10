#!/usr/bin/env python3
"""
Deterministic Danish Lex Dania XML (+ pre-2008 HTML fallback) structural parser
and legal cross-reference extractor for lean-danish-law.

Maintains a strict boundary between:
  - Layer 1: Official XML <Meta> metadata & <Ref_Accn> document relations, plus
    official structural elements (Paragraf, Stk, status).
  - Layer 2: Deterministic paragraph & stk citation extraction (internal and
    unambiguously resolved external references), with conservative filtering so
    external/unresolved/amending/repeal clauses are never misclassified as
    internal dangling references.
"""
from __future__ import annotations

import argparse
import html as html_lib
import json
import re
import xml.etree.ElementTree as ET
from collections import Counter, defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DATA_DIR = ROOT / "data"
XML_DIR = DATA_DIR / "xml_cache"
HTML_FALLBACK_DIR = DATA_DIR / "html_fallback"
MANIFEST_PATH = DATA_DIR / "manifest.json"
PARSED_PATH = DATA_DIR / "parsed_corpus.json"

# ---------------------------------------------------------------------------
# Paragraph / Stk normalization helpers
# ---------------------------------------------------------------------------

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


RE_INVISIBLE = re.compile(r"[\u200b\u200c\u200d\ufeff\u00ad]")


def norm_ws(s: str) -> str:
    s = RE_INVISIBLE.sub("", s)
    return RE_WS.sub(" ", s.replace("\xa0", " ")).strip()


def norm_para_key(num: str, letter: str | None = None) -> str:
    n = str(int(num))
    if letter:
        return f"{n} {letter.lower()}"
    return n


def expand_para_header(exp_text: str) -> list[str]:
    """Expand a Paragraf Explicatus like '§ 14 a.' or '§§ 24-24 c.' into normalized keys."""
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
        keys: list[str] = []
        if n1 == n2 and l2:
            if l1 is None:
                keys.append(str(n1))
                start_ord = ord("a")
            else:
                start_ord = ord(l1)
            end_ord = ord(l2)
            if 0 <= end_ord - start_ord <= 26:
                for c in range(start_ord, end_ord + 1):
                    keys.append(f"{n1} {chr(c)}")
            return keys
        elif n1 < n2 and (n2 - n1) <= 100:
            if l1:
                keys.append(f"{n1} {l1}")
                for n in range(n1 + 1, n2 + 1):
                    keys.append(str(n))
            else:
                for n in range(n1, n2 + 1):
                    keys.append(str(n))
            if l2:
                for c in range(ord("a"), ord(l2) + 1):
                    keys.append(f"{n2} {chr(c)}")
            return keys
        else:
            return [norm_para_key(str(n1), l1), norm_para_key(str(n2), l2)]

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
            for k in keys:
                paras[k] = {
                    "status": "repealed" if rep else "active",
                    "maxStk": 0 if rep else 1,
                    "repealedStks": [],
                }
            if not rep and body_txt:
                stk_texts.append({"para": keys[0], "stk": 1, "site": f"§ {keys[0]}", "text": body_txt})
            continue

        max_stk = 0
        repealed_stks: list[int] = []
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
                active_stks_content.append((stk_nums[0], st_txt))

        if all_repealed:
            for k in keys:
                paras[k] = {"status": "repealed", "maxStk": 0, "repealedStks": []}
        else:
            rep_sorted = sorted(set(repealed_stks))
            for k in keys:
                if k in paras:
                    anomalies.append(f"duplicate_para:{k}")
                paras[k] = {
                    "status": "active",
                    "maxStk": max(max_stk, 1),
                    "repealedStks": rep_sorted,
                }
            for sn, st_txt in active_stks_content:
                site = f"§ {keys[0]}" if max_stk <= 1 else f"§ {keys[0]}, stk. {sn}"
                stk_texts.append({"para": keys[0], "stk": sn, "site": site, "text": st_txt})

    # Also index <AendringCentreretParagraf> elements (omnibus amending sections in LOVH acts,
    # e.g. "§ 19. I lov om ... foretages følgende ændringer:") as active structural sections,
    # without extracting internal citations from their external amendment bodies.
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

    # Match <B>§ 1.</B>, <STRONG>§ 1.</STRONG>, or repealed plain lines like §§ 21-22. (Ophævet)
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

        # Also harvest inline repealed section headers like "§§ 21-22. (Ophævet)." that lacked <B> tags
        for m_rep in re.finditer(
            r"(?:^|\n)\s*(§§?\s*\d+(?:\s*[a-z])?(?:\s*(?:[-–—]|og)\s*(?:§\s*)?\d+(?:\s*[a-z])?)?)\s*\.?\s*\((?:Ophævet|Udeladt)\)\.?",
            seg_txt,
            re.I,
        ):
            for rk in expand_para_header(m_rep.group(1)):
                if rk not in paras:
                    paras[rk] = {"status": "repealed", "maxStk": 0, "repealedStks": []}
        # Strip those trailing unbolded chapter/repealed headers from the segment body
        seg_txt = re.sub(
            r"(?:^|\n)\s*§§?\s*\d+(?:\s*[a-z])?(?:\s*(?:[-–—]|og)\s*(?:§\s*)?\d+(?:\s*[a-z])?)?\s*\.?\s*\((?:Ophævet|Udeladt)\)\.?",
            "",
            seg_txt,
            flags=re.I,
        )

        stk_split = re.split(r"(?=(?:^|\n)\s*Stk\.\s*\d+(?:\s*[-–—]\s*\d+)?\.)", seg_txt)
        max_stk = 0
        repealed_stks: list[int] = []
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
                active_chunks.append((stk_nums[0], body_c))

        if all_repealed:
            for k in keys:
                paras[k] = {"status": "repealed", "maxStk": 0, "repealedStks": []}
        else:
            rep_sorted = sorted(set(repealed_stks))
            for k in keys:
                if k not in paras:
                    paras[k] = {
                        "status": "active",
                        "maxStk": max(max_stk, 1),
                        "repealedStks": rep_sorted,
                    }
            for sn, body_c in active_chunks:
                site = f"§ {keys[0]}" if max_stk <= 1 else f"§ {keys[0]}, stk. {sn}"
                stk_texts.append({"para": keys[0], "stk": sn, "site": site, "text": body_c})

    return paras, stk_texts, anomalies, "html_fallback"


# ---------------------------------------------------------------------------
# Stage 2: Deterministic Danish Law Title / Popular-Title / ShortName Registry
# ---------------------------------------------------------------------------

def norm_title(s: str) -> str:
    s = norm_ws(s).lower()
    s = re.sub(r"\(\*\s*\d+\)", "", s)
    s = re.sub(r"\s*\([^)]*\)\s*$", "", s)
    s = re.sub(r"[.,;:]+$", "", s)
    return norm_ws(s)


def build_law_registry(docs: list[dict]) -> dict[str, dict]:
    candidates: dict[str, list[dict]] = defaultdict(list)

    def add_key(key: str, doc: dict) -> None:
        k = norm_title(key)
        if len(k) < 4:
            return
        candidates[k].append(doc)

    for doc in docs:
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
                        add_key(base[: -len(suf)].strip(), doc)
                break
        else:
            if t_norm.startswith(("lov om ", "danmarks riges grundlov", "bekendtgørelse om ")):
                add_key(t_norm, doc)
                for suf in (" m.v", " m.m", " m.v.", " m.m."):
                    if t_norm.endswith(suf):
                        add_key(t_norm[: -len(suf)].strip(), doc)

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

        consolidated = [d for d in uniq.values() if d["docType"] in ("LBKH", "DSKH")]
        if len(consolidated) == 1:
            resolved[k] = consolidated[0]["accn"]
            continue

        resolved[k] = None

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

    return {"by_name": resolved, "by_num_year": by_num_year}


# ---------------------------------------------------------------------------
# Stage 3: Precision Danish Legal Citation Extractor (v2)
# ---------------------------------------------------------------------------

# Omnibus amending clauses & bulk repeal clauses (which reference old/external acts!)
RE_AMENDING_CLAUSE = re.compile(
    r"(?:^|\b)(?:I\s+(?:lov|lovbekendtgørelse|bekendtgørelse|anordning|kriminallov|borgerlig\s+straffelov|retsplejelov|forvaltningslov|[a-zæøå\-]+loven)\b.{0,220}?(?:foretages\s+følgende\s+ændringer|ændres\s+således|udgår\s+»|indsættes\s+»|affattes\s+således))",
    re.I,
)
RE_REPEAL_CLAUSE = re.compile(
    r"(?:^|\b)(?:Ved\s+(?:denne\s+lovs|lovens)\s+ikrafttræden\s+ophæves|Følgende\s+(?:love|lovbestemmelser|bestemmelser)\s+ophæves|Samtidig\s+ophæves|Hermed\s+ophæves|Fra\s+samme\s+tidspunkt\s+ophæves)",
    re.I,
)

# Paragraph letter suffix:
# CRITICAL: Never grab the lowercase Danish preposition "i" when followed by a space + word/digit
# (e.g. "§ 5 i lov om ...", "§ 16 i 3 sammenhængende måneder" is § 5 / § 16 + preposition "i"!).
PARA_LETTER = r"(?:[a-zA-Z](?![a-zæøåA-ZÆØÅ])|\s+(?:[a-hj-zA-Z]|i(?!\s+[a-zæøåA-ZÆØÅ0-9]))(?![a-zæøåA-ZÆØÅ]))"
# Guard (?!\d|\s*\)) ensures numbered list items like "2)" or "3)" are NEVER consumed as paragraph numbers!
PARA_NUM = rf"\d+(?!\d|\s*\))(?:{PARA_LETTER})?"

# Stk number guard: (?!\d) prevents regex backtracking from splitting "350 kr." into "35"!
# Also NEVER match list item "5)", sentence ordinal "3. pkt." / "2. punktum",
# currency/units "234 kr.", paragraph-with-letter "8 B", or next paragraph "16, 17, stk."!
STK_NUM = (
    r"\d+(?!\d|\s*\)|\s*\.\s*(?:pkt|punktum|led|og|eller|[-–—])|\s+(?:[a-hj-zA-Z]|i(?!\s+[a-zæøåA-ZÆØÅ0-9]))(?![a-zæøå])|\s*,\s*stk\b"
    r"|\s*(?:kr\.?|pct\.?|%|mio\.?|mia\.?|dage\b|måneder\b|år\b|timer\b|minutter\b|ha\b|km\b|kg\b|ton\b|kWh\b|MWh\b|GWh\b))"
)
STK_ITEM = rf"{STK_NUM}(?:\s*[-–—]\s*{STK_NUM})?"
# Allow multiple stk specs like "stk. 2, 5-6, 10 og stk. 11" or "stk. 1 og 2"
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

# Single § item (with optional range "§ 12-15 b" or pair "§§ 3 og 4")
# Also handle multi-item plural "§§ 7, 13 og 14" or "§§ 14, stk. 2 og 4, 16, 17, stk. 2-4, og 18, stk. 2"
BARE_PARA_ITEM = (
    rf"{PARA_NUM}(?:\s*[-–—]\s*(?:§\s*)?{PARA_NUM})?{STK_SPEC}{EXTRA_SUB}"
)
ONE_SINGULAR = (
    rf"§\s*{BARE_PARA_ITEM}"
)
ONE_PLURAL = (
    rf"§§\s*{BARE_PARA_ITEM}"
    rf"(?:(?:\s*,\s*(?:og|eller|samt|henholdsvis)?\s*|\s+(?:og|eller|samt|henholdsvis)\s+)(?:§§?\s*)?{BARE_PARA_ITEM})*"
)
ONE_ENTRY = rf"(?:{ONE_PLURAL}|{ONE_SINGULAR})"

RE_CIT_GROUP = re.compile(
    rf"({ONE_ENTRY}(?:(?:\s*,\s*(?:(?:og|eller|samt|henholdsvis|jfr?\.(?!\s+dog))\s+)?|\s+(?:og|eller|samt|henholdsvis|jfr?\.(?!\s+dog))\s+){ONE_ENTRY})*)",
)

# Internal sub-parser for each paragraph item inside a matched group
RE_SUB_ITEM = re.compile(
    rf"(?:(§§?)\s*)?(\d+)(?:({PARA_LETTER}))?"
    rf"(?:\s*([-–—])\s*(?:§\s*)?(\d+)(?:({PARA_LETTER}))?)?"
    rf"((?:,\s*stk\.\s*{STK_ITEM}(?:(?:\s*,\s*(?:stk\.\s*)?|\s+(?:og|eller)\s+(?:stk\.\s*)?){STK_ITEM})*)*)",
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
RE_PREFIX_EXT = re.compile(
    r"(?:^|[\s(,;])(?:i|efter|jf\.|jfr\.|ved|af)\s+"
    r"(lov\s+nr\.\s*\d+\s+af\s+\d+\.\s*[a-zæøå]+\s+\d{4}(?:\s+om\s+[^,;.()]{3,80})?|"
    r"lov\s+af\s+\d+\.\s*[a-zæøå]+\s+\d{4}(?:\s+om\s+[^,;.()]{3,80})?|"
    r"lovbekendtgørelse\s+nr\.\s*\d+\s+af\s+\d+\.\s*[a-zæøå]+\s+\d{4}|"
    r"lov\s+om\s+[^,;.()]{3,100}?|"
    r"bekendtgørelsen?\s+(?:om|nr\.)\s+[^,;.()]{3,100}?|"
    r"(?:kongelig\s+)?anordning\s+[^,;.()]{3,80}?|"
    r"(?:aftale|overenskomst|traktat|konvention|cirkulæreskrivelse|cirkulære)\s+(?:af|nr\.|om)\s+[^,;.()]{3,100}?|"
    r"landstingslov\s+[^,;.()]{3,80}?|"
    r"inatsisartutlov\s+[^,;.()]{3,80}?|"
    r"kriminallov\s+for\s+grønland|"
    r"den\s+(?:tidligere|hidtil\s+gældende|dagældende)\s+[a-zæøå\-\s]{0,30}lov[a-zæøå]*|"
    r"(?:eu|ef|eøf)-?(?:forordning|direktiv)[^,;.()]{0,80}?|"
    r"europa-parlamentets\s+og\s+rådets\s+(?:forordning|direktiv)[^,;.()]{0,100}?)"
    r"\s*,?\s*$",
    re.I,
)
# Also detect external law name right before § WITHOUT preposition, e.g.
# "lov om tjenestemænd i staten, folkeskolen og folkekirken § 23"
# "lov om boligtilsyn § 19"
# "lov om mortifikation af værdipapirer § 15"
RE_PREFIX_BARE_LOV = re.compile(
    r"(?:^|[\s(,;])("
    r"lov\s+nr\.\s*\d+\s+af\s+\d+\.\s*[a-zæøå]+\s+\d{4}|"
    r"lov\s+af\s+\d+\.\s*[a-zæøå]+\s+\d{4}|"
    r"lov\s+for\s+(?:grønland|færøerne)\s+om\s+[^,;.()]{3,100}?|"
    r"lov\s+om\s+[^;.()]{3,100}?|"
    r"[a-zæøå][a-zæøå\-]{2,45}lov\s+for\s+(?:grønland|færøerne)|"
    r"borgerlig\s+straffelov|"
    r"bekendtgørelsen?\s+(?:om|nr\.)\s+[^,;.()]{3,80}?|"
    r"[a-zæøå][a-zæøå\-]{2,45}bekendtgørelsen|"
    r"[a-zæøå][a-zæøå\-]{2,45}loven"
    r")\s*,?\s*$",
    re.I,
)

RE_INTERNAL_PREFIX = re.compile(
    r"(?:denne\s+lovs|nærværende\s+lovs|denne\s+bekendtgørelses|denne\s+anordnings|(?<![a-zæøå\-])lovens)\s*$",
    re.I,
)
RE_INTERNAL_POSTFIX = re.compile(
    r"^\s*,?\s*i\s+(?:denne\s+lov|nærværende\s+lov|loven|denne\s+bekendtgørelse|bekendtgørelsen|denne\s+anordning)\b",
    re.I,
)

RE_POSTFIX_BRIDGE = (
    r"(?:,?\s+om\s+(?:(?!\.\s+[A-ZÆØÅ])[^;()]){2,75}?|"
    r",?\s*(?:og|samt)\s+regler\s+(?:udstedt|fastsat)\s+i\s+medfør\s+(?:heraf|af\s+§§?\s*[^.,;()]{1,40})|"
    r",?\s*(?:og|samt)?\s*kapitel\s+(?:\d+|[IVXLCDM]+)(?:\s*[-–—]\s*(?:\d+|[IVXLCDM]+))?|"
    r",?\s*jfr?\.\s+dog\s+§§?\s*\d+(?:\s*[a-z])?(?:,\s*stk\.\s*\d+(?:\s*(?:[-–—]|og|eller|,)\s*\d+)*)?){0,3}"
)

EXT_INSTRUMENT_CORE = (
    r"lov\s+om\s+[^.,;:()]+?(?:\s+m\.(?:v|m|fl)\.?)?(?=\s+(?:som|der|hvis|når|med|eller|og\s+(?:i|efter|som|hvis|for|ved|fra|til|af|§)|for\s+så\s+vidt|er\b|skal|kan|må|gælder|finder|omfatter|fastsætter|henlægges|delegeres|udøves|jf\.|jfr\.|nævnte|omhandlede|angivne)|[.,;:()]|$)|"
    r"lov\s+for\s+(?:grønland|færøerne)\s+om\s+[^.,;()]{3,100}|"
    r"[a-zæøå][a-zæøå\-]{2,45}lov\s+for\s+(?:grønland|færøerne)|"
    r"lov\s+nr\.\s*\d+\s+af\s+\d+\.\s*[a-zæøå]+\s+\d{4}|"
    r"lov\s+af\s+\d+\.\s*[a-zæøå]+\s+\d{4}|"
    r"lovbekendtgørelse\s+nr\.\s*\d+\s+af\s+\d+\.\s*[a-zæøå]+\s+\d{4}|"
    r"forordning\s+af\s+\d+\.\s*[a-zæøå]+\s+\d{4}|"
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
    rf"^\s*{RE_POSTFIX_BRIDGE},?\s*(?:i|efter)\s+({EXT_INSTRUMENT_CORE})",
    re.I,
)

# Long enumeration of §§/kapitler in a single clause ending in "i <external law>",
# e.g. "§ 50, stk. 1-6, § 51, stk. 1, ... kapitel 23 i barnets lov" or "§ 62 a, kapitel XII og § 80 i lov om leje"
RE_TRAILING_ENUM_LAW = re.compile(
    rf"^\s*(?:(?:,\s*|\s+(?:og|eller|samt|henholdsvis|jfr?\.(?:\s+dog)?)\s+)"
    rf"(?:§§?\s*[^.;()]+?|kapitel\s+(?:\d+|[IVXLCDM]+)(?:\s*[-–—]\s*(?:\d+|[IVXLCDM]+))?|regler\s+(?:udstedt|fastsat)\s+i\s+medfør\s+(?:heraf|af\s+[^.;()]+?)|om\s+(?:(?!\.\s+[A-ZÆØÅ])[^;()]){{2,80}}?)){{1,18}}"
    rf",?\s*i\s+({EXT_INSTRUMENT_CORE})",
    re.I,
)

# Territorial extension qualifier (Faroe Islands / Greenland royal decree versions of Danish acts)
RE_TERRITORIAL_EXT = re.compile(
    r"^\s*,?\s*(?:som\s+sat\s+i\s+kraft\s+for|sat\s+i\s+kraft\s+for|som\s+anordnet\s+for|gældende\s+for)\s+(?:færøerne|grønland)\b",
    re.I,
)

# Explicit historical consolidation qualifier right after an external law name,
# e.g. ", jf. lovbekendtgørelse nr. 1177 af 9. oktober 2015"
RE_HIST_LBK_QUAL = re.compile(
    r"^\s*,?\s*jfr?\.\s+lovbekendtgørelse\s+nr\.\s*(\d+)\s+af\s+\d+\.\s*[a-zæøå]+\s+(\d{4})",
    re.I,
)

# Coordinated descriptive list trailing law name in same sentence:
# e.g. "§ 28, stk. 3, om rigsrevisors undersøgelser, § 28 a, stk. 2, om ekstraordinær økonomisk opfølgning og § 37, stk. 1-6, om ... i lov om ..."
RE_TRAILING_OM_LAW = re.compile(
    rf"^\s*,?\s*om\s+(?:(?!\.\s+[A-ZÆØÅ])[^;()]){{2,240}}?\s+i\s+({EXT_INSTRUMENT_CORE})",
    re.I,
)

# Numbered delegation/applicability list header at the start of a <Stk>, e.g.:
# "Følgende bestemmelser i lov om ... finder anvendelse: 1) § 5 ... 2) § 10 ..."
RE_STK_LIST_EXT_HEADER = re.compile(
    rf"(?:følgende\s+(?:bestemmelser|beføjelser|dispensationer|afgørelser|regler|opgaver|krav|forbud)[^:]{{0,140}}?|"
    rf"(?:henlægges|delegeres|udøves|omfatter|finder\s+anvendelse|gælder)[^:]{{0,120}}?)"
    rf"\b(?:i|efter|af|fra)\s+({EXT_INSTRUMENT_CORE})[^:]{{0,80}}:\s*1\)",
    re.I,
)

RE_NON_DK_CONTEXT = re.compile(
    r"\b(?:forordning|direktiv|traktat|konvention|overenskomst|færøsk|grønlandsk|norsk|svensk|tysk|tyskland|"
    r"landstingslov|inatsisartutlov|børnelov\s+for\s+grønland|kriminallov\s+for\s+grønland|"
    r"retsplejelov\s+for\s+grønland|retsplejelov\s+for\s+færøerne|lov\s+for\s+færøerne|lov\s+for\s+grønland|"
    r"vedtægt(?:en|er)?|forretningsorden(?:en)?|overenskomsten|hovedaftalen|regulativ(?:et)?|"
    r"cirkulære|vejledning|bekendtgørelse\s+nr\.|bekendtgørelse\s+om|anordning\s+nr\.|anordning\s+om|"
    r"tidligere\s+lov|hidtil\s+gældende|dagældende|ophævede\s+lov|lov\s+nr\.\s*\d+\s+af|lov\s+af\s+\d+\.)\b",
    re.I,
)

# Intra-paragraph bare "stk. N" references (e.g. "jf. stk. 2 og 3", "nævnt i stk. 6")
# Applied ONLY to text spans outside any § citation group!
RE_INTRA_STK = re.compile(
    rf"\b(?:efter|jf\.|jfr\.|nævnt\s+i|omhandlet\s+i|angivet\s+i|fastsat\s+i|omfattet\s+af|anført\s+i|opregnet\s+i|beskrevet\s+i|bestemt\s+i|de\s+i|den\s+i|det\s+i)\s+"
    rf"(stk\.\s*{STK_ITEM}(?:(?:\s*,\s*(?:stk\.\s*)?|\s+(?:og|eller)\s+(?:stk\.\s*)?){STK_ITEM})*)",
    re.I,
)


def resolve_external_phrase(phrase: str, registry: dict) -> str | None:
    p = norm_title(phrase)
    if p.endswith("lovens"):
        p = p[:-1]
    elif p.endswith("lovs"):
        p = p[:-1]
    elif p.endswith("bekendtgørelsens"):
        p = p[:-1]
    if p.startswith("bekendtgørelsen om "):
        p = "bekendtgørelse om " + p[len("bekendtgørelsen om "):]

    by_name = registry["by_name"]
    if p in by_name:
        return by_name[p]

    for suf in (" m.v", " m.m", " m.v.", " m.m.", " m.fl", " m.fl."):
        if p.endswith(suf):
            p2 = p[: -len(suf)].strip()
            if p2 in by_name:
                return by_name[p2]

    for suf in (" m.v", " m.m"):
        if (p + suf) in by_name:
            return by_name[p + suf]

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
    if p in aliases and aliases[p] in by_name:
        return by_name[aliases[p]]

    m_ny = re.match(r"^(lovbekendtgørelse|lov|bekendtgørelse)\s+nr\.\s*(\d+)\s+af\s+\d+\.\s*[a-zæøå]+\s+(\d{4})", p)
    if m_ny:
        kind_map = {"lov": "LOV", "lovbekendtgørelse": "LBK", "bekendtgørelse": "BEK"}
        key = (kind_map[m_ny.group(1)], int(m_ny.group(2)), int(m_ny.group(3)))
        return registry["by_num_year"].get(key)

    return None


def parse_stk_block(stk_block: str) -> list[int]:
    if not stk_block or "stk." not in stk_block.lower():
        return [0]
    nums: list[int] = []
    # Strip "stk." labels and parse numbers/ranges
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
    """
    Parse a coordinated citation group cleanly into [(targetPara, targetStk, isRangeEndpoint), ...].
    Handles:
      - "§ 3" -> [("3", 0, False)]
      - "§ 4, stk. 1 og 2" -> [("4", 1, False), ("4", 2, False)]
      - "§§ 12-15 b" -> [("12", 0, True), ("15 b", 0, True)]
      - "§§ 26 og 38, stk. 1 og 4" -> [("26", 0, False), ("38", 1, False), ("38", 4, False)]
      - "§§ 14, stk. 2 og 4, 16, 17, stk. 2-4, og 18, stk. 2" ->
        14 stk 2, 14 stk 4, 16 stk 0, 17 stk 2..4, 18 stk 2!
    """
    # Strip trailing nr./litra/pkt./punktum/led sub-clauses before splitting so their numbers are never confused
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
        # Skip separators (including henholdsvis and jfr./jf. dog)
        m_sep = re.match(r"^[\s,]*(?:(?:og|eller|samt|henholdsvis|jfr?\.(?:\s+dog)?)\s+)?", clean[pos:], re.I)
        if m_sep:
            pos += m_sep.end()
        if pos >= len(clean):
            break

        # Must start with § / §§ OR (if in_plural) a bare paragraph number
        sub = clean[pos:]
        m_sym = re.match(r"^(§§?)\s*", sub)
        if m_sym:
            in_plural = (m_sym.group(1) == "§§")
            pos += m_sym.end()
            sub = clean[pos:]
        elif not in_plural:
            break

        # Match paragraph number (+ optional letter + optional range)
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

        # Match optional stk specification directly attached to THIS paragraph item
        m_stk = re.match(
            rf"^((?:,\s*stk\.\s*{STK_ITEM}(?:(?:\s*,\s*(?:stk\.\s*)?|\s+(?:og|eller)\s+(?:stk\.\s*)?){STK_ITEM})*)+)",
            clean[pos:],
            re.I,
        )
        stks = [0]
        if m_stk:
            stk_raw = m_stk.group(1)
            # In plural lists like "§§ 13, 15, stk. 4, 17 og 19" or "§§ 3-9, 12-13, 15, stk. 1, 16-18 og 20",
            # stop stk_raw before numbers that belong to the NEXT paragraph in the §§ list!
            if in_plural:
                p1_int = int(m_p.group(1))
                # 1. After "og/eller <num>", any subsequent ", <num>" is a new paragraph
                m_cut = re.search(r"((?:og|eller)\s+(?:stk\.\s*)?\d+(?:\s*[-–—]\s*\d+)?)\s*,\s*\d+", stk_raw, re.I)
                if m_cut:
                    stk_raw = stk_raw[: m_cut.end(1)]
                # 2. If a comma-separated item without explicit "stk." jumps past p1_int (when p1_int >= 5)
                #    or jumps by >= 5 from the previous stk number, it's the next paragraph (e.g. "15, stk. 1, 16-18")
                m_first = re.match(r"^,\s*stk\.\s*(\d+)(?:\s*[-–—]\s*(\d+))?", stk_raw, re.I)
                if m_first:
                    prev_s = int(m_first.group(2) or m_first.group(1))
                    scan_pos = m_first.end()
                    while scan_pos < len(stk_raw):
                        m_nx = re.match(r"^(\s*,\s*(?:stk\.\s*)?|\s+(?:og|eller)\s+(?:stk\.\s*)?)(\d+)(?:\s*[-–—]\s*(\d+))?", stk_raw[scan_pos:], re.I)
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


def extract_enabling_law(root: ET.Element, registry: dict) -> str | None:
    """
    For a Bekendtgørelse (BEKH) or Anordning (ANDH), deterministically extract the
    sole authorizing parent act from <Indledning> ("I medfør af ... i lov om ...")
    when unambiguous, so "lovens § X" inside the BEKH resolves to its parent act!
    """
    indl = root.find(".//Indledning")
    if indl is None:
        return None
    txt = norm_ws(text_without_nota(indl))
    if not txt:
        return None
    found: set[str] = set()
    for m in re.finditer(
        r"\b(lov\s+om\s+[^.,;()]+?(?:\s+m\.(?:v|m|fl)\.?)?(?=\s*(?:,|jf\.|jfr\.|som|fastsættes)|[.,;()]|$)|"
        r"[a-zæøå][a-zæøå\-]{3,40}lov(?:en|ens))\b",
        txt,
        re.I,
    ):
        cand = norm_ws(m.group(1))
        if cand.lower() in ("loven", "lovens", "denne lov"):
            continue
        accn = resolve_external_phrase(cand, registry)
        if accn:
            found.add(accn)
    return next(iter(found)) if len(found) == 1 else None


def extract_citations_from_doc(
    accn: str,
    stk_texts: list[dict],
    registry: dict,
    doc_type: str = "LBKH",
    parent_law_accn: str | None = None,
) -> tuple[list[dict], list[dict], dict]:
    """
    Purely syntactic Layer 2 citation extractor (blind to target paragraph tables).
    Never peeks at `doc_paras` to filter or suppress faults.
    Respects document kind: inside a Bekendtgørelse (BEKH) or Anordning (ANDH),
    "bekendtgørelsens"/"anordningens" is internal while bare "lovens"/"i loven"
    refers to the enabling parent statute (resolved if unambiguous, else external).
    """
    is_bek = doc_type in ("BEKH", "BEKC", "BEKI")
    is_and = doc_type in ("ANDH", "ANDC", "ANDI")
    int_refs: list[dict] = []
    ext_refs: list[dict] = []
    int_seen: set[tuple[str, str, int]] = set()
    ext_seen: set[tuple[str, str, str, int]] = set()
    stats = Counter()

    for entry in stk_texts:
        raw_text = entry["text"]
        if RE_AMENDING_CLAUSE.search(raw_text):
            stats["skipped_amending_stks"] += 1
            continue
        if RE_REPEAL_CLAUSE.search(raw_text):
            stats["skipped_repeal_stks"] += 1
            continue

        text = RE_INVISIBLE.sub("", strip_guillemets(raw_text))
        site = entry["site"]
        cur_para = entry["para"]

        # Track spans covered by § citation groups so intra-paragraph stk. checks never double-count them
        cit_spans: list[tuple[int, int]] = []

        # Detect if this <Stk> opens a numbered delegation/applicability list for an external statute,
        # e.g. "Følgende bestemmelser i lov om ... finder anvendelse: 1) § 5 ... 2) § 10 ..."
        stk_list_ext_phrase: str | None = None
        stk_list_start: int = -1
        m_list_hdr = RE_STK_LIST_EXT_HEADER.search(text[:500])
        if m_list_hdr:
            hdr_cand = norm_ws(m_list_hdr.group(1))
            if hdr_cand.lower() not in ("loven", "denne lov", "nærværende lov", "bekendtgørelsen", "denne bekendtgørelse"):
                stk_list_ext_phrase = hdr_cand
                stk_list_start = m_list_hdr.end() - 2
            elif (is_bek or is_and) and hdr_cand.lower() in ("loven", "denne lov"):
                stk_list_ext_phrase = "lovens (enabling parent act)"
                stk_list_start = m_list_hdr.end() - 2

        # Track sentence-level external law inheritance for coordinated phrases like:
        # "skatteforvaltningslovens § 13 om Landsskatterettens virke og §§ 40-46 om klager"
        last_ext_phrase: str | None = None
        last_ext_end: int = -1

        for gm in RE_CIT_GROUP.finditer(text) if "§" in text else ():
            cit_spans.append((gm.start(), gm.end()))
            g_text = gm.group(1)
            pre_start = max(0, gm.start() - 160)
            pre_win = text[pre_start : gm.start()]
            sent_breaks = list(re.finditer(
                r"(?<!jf)(?<!jfr)(?<!nr)(?<!stk)(?<!pkt)(?<!litra)(?<!af)(?<!ca)(?<!bl\.a)(?<!f\.eks)(?<!m\.v)(?<!m\.m)\.\s+[A-ZÆØÅ]",
                pre_win,
            ))
            if sent_breaks:
                pre_win = pre_win[sent_breaks[-1].end() - 1 :]
                if last_ext_end < pre_start + sent_breaks[-1].end():
                    last_ext_phrase = None

            post_end = min(len(text), gm.end() + 500)
            post_win = text[gm.end() : post_end]

            items = parse_items_in_group(g_text)
            if not items:
                continue

            scope = "internal"
            ext_phrase = ""
            forced_target_accn: str | None = None
            hist_lbk_tail = ""

            # Document-kind aware internal/parent markers
            is_bare_lov_pre = bool(re.search(r"(?<![a-zæøå\-])lovens\s*$", pre_win, re.I)) and not re.search(r"(?:denne|nærværende)\s+lovs\s*$", pre_win, re.I)
            is_bare_lov_post = bool(re.match(r"^\s*,?\s*i\s+loven\b", post_win, re.I))
            is_denne_lov_in_bek = (is_bek or is_and) and (
                bool(re.search(r"(?:denne|nærværende)\s+lovs\s*$", pre_win, re.I))
                or bool(re.match(r"^\s*,?\s*i\s+(?:denne|nærværende)\s+lov\b", post_win, re.I))
            )
            is_bek_self_pre = is_bek and bool(re.search(r"(?:denne\s+bekendtgørelses|(?<![a-zæøå\-])bekendtgørelsens)\s*$", pre_win, re.I))
            is_bek_self_post = is_bek and bool(re.match(r"^\s*,?\s*i\s+(?:denne\s+bekendtgørelse|bekendtgørelsen(?!\s+om\b))\b", post_win, re.I))
            is_and_self_pre = is_and and bool(re.search(r"(?:denne\s+anordnings|(?<![a-zæøå\-])anordningens)\s*$", pre_win, re.I))
            is_and_self_post = is_and and bool(re.match(r"^\s*,?\s*i\s+(?:denne\s+anordning|anordningen(?!\s+om\b))\b", post_win, re.I))

            if is_bek_self_pre or is_bek_self_post or is_and_self_pre or is_and_self_post:
                scope = "internal"
                last_ext_phrase = None
            elif is_denne_lov_in_bek:
                # Inside a Bekendtgørelse listing external acts ("92) Lov om ... efter denne lovs § 4"),
                # "denne lovs" refers to an external act, never to the Bekendtgørelse itself!
                scope = "external"
                ext_phrase = "denne lovs (inside BEKH)"
            elif (is_bek or is_and) and (is_bare_lov_pre or is_bare_lov_post):
                scope = "external"
                ext_phrase = "lovens (enabling parent act)"
                forced_target_accn = parent_law_accn
            elif (not is_bek and not is_and) and (RE_INTERNAL_PREFIX.search(pre_win) or RE_INTERNAL_POSTFIX.search(post_win)):
                scope = "internal"
                last_ext_phrase = None
            else:
                m_pp = RE_PREFIX_POSSESSIVE.search(pre_win)
                if m_pp:
                    ext_phrase = m_pp.group(1)
                    hist_lbk_tail = post_win
                    scope = "external"
                else:
                    m_post = RE_POSTFIX_EXT.match(post_win)
                    if m_post:
                        cand = norm_ws(m_post.group(1))
                        hist_lbk_tail = post_win[m_post.end() :]
                        if cand.lower() in ("loven", "denne lov", "nærværende lov"):
                            if is_bek or is_and:
                                scope = "external"
                                ext_phrase = cand
                                forced_target_accn = parent_law_accn
                            else:
                                scope = "internal"
                        else:
                            ext_phrase = cand
                            scope = "external"
                    else:
                        m_enum = RE_TRAILING_ENUM_LAW.match(post_win)
                        if m_enum and not re.search(r"\b(?:denne\s+lov|denne\s+bekendtgørelse)\b", m_enum.group(0), re.I):
                            cand = norm_ws(m_enum.group(1))
                            hist_lbk_tail = post_win[m_enum.end() :]
                            if cand.lower() not in ("loven", "denne lov", "nærværende lov"):
                                ext_phrase = cand
                                scope = "external"
                        if scope == "internal":
                            m_trail = RE_TRAILING_OM_LAW.match(post_win)
                            if m_trail and not re.search(r"\b(?:denne\s+lov|denne\s+bekendtgørelse)\b", m_trail.group(0), re.I):
                                cand = norm_ws(m_trail.group(1))
                                hist_lbk_tail = post_win[m_trail.end() :]
                                if cand.lower() not in ("loven", "denne lov", "nærværende lov"):
                                    ext_phrase = cand
                                    scope = "external"
                        if scope == "internal":
                            m_pe = RE_PREFIX_EXT.search(pre_win)
                            if m_pe:
                                ext_phrase = norm_ws(m_pe.group(1))
                                scope = "external"
                            else:
                                m_bl = RE_PREFIX_BARE_LOV.search(pre_win)
                                if m_bl:
                                    ext_phrase = norm_ws(m_bl.group(1))
                                    scope = "external"
                                elif (
                                    last_ext_phrase is not None
                                    and gm.start() - last_ext_end <= 100
                                    and not re.search(r"\b(?:denne\s+lov|loven|denne\s+bekendtgørelse|jf\.\s+dog|jfr\.\s+dog)\b", text[last_ext_end : gm.start()], re.I)
                                    and re.search(r"(?:,|og|eller|samt|idet|herunder|samt\s+bestemmelserne\s+i)\s*(?:bestemmelserne\s+i\s+)?$", pre_win, re.I)
                                ):
                                    ext_phrase = last_ext_phrase
                                    scope = "external"
                                elif stk_list_ext_phrase is not None and gm.start() >= stk_list_start:
                                    ext_phrase = stk_list_ext_phrase
                                    scope = "external"
                                    if ext_phrase == "lovens (enabling parent act)":
                                        forced_target_accn = parent_law_accn
                                else:
                                    # Check if the immediate clause right before this citation explicitly named another statute
                                    # e.g. "forskrifterne i patentloven, idet bestemmelserne i §§ 19-23 ..."
                                    m_same_sent = re.search(
                                        r"\b(lov\s+nr\.\s*\d+\s+af\s+\d+\.\s*[a-zæøå]+\s+\d{4}|"
                                        r"lov\s+af\s+\d+\.\s*[a-zæøå]+\s+\d{4}|"
                                        r"bekendtgørelsen?\s+(?:om|nr\.)\s+[^.,;()]{3,65}|"
                                        r"[a-zæøå][a-zæøå\-]{3,40}bekendtgørelsen|"
                                        r"(?:kongelig\s+)?anordning\s+(?:om|nr\.)\s+[^.,;()]{3,65}|"
                                        r"(?:eu|ef|eøf)-?(?:forordning|direktiv)|"
                                        r"(?:nævnte|samme|ovennævnte|sidstnævnte|tidligere|hidtil\s+gældende)\s+lov|"
                                        r"[a-zæøå][a-zæøå\-]{3,40}lov(?:en|ens))\b",
                                        pre_win[-65:],
                                        re.I,
                                    )
                                    if (
                                        m_same_sent
                                        and not re.search(
                                            r"\b(?:denne\s+lov|nærværende\s+lov|denne\s+bekendtgørelse|jf\.\s+dog|jfr\.\s+dog|"
                                            r"straffes\s+(?:med\s+bøde\s+)?(?:den,\s+der\s+)?overtræde|for\s+overtrædelse\s+af|overtrædelse\s+af|"
                                            r"straffelovens\s+5\.\s+kapitel|højere\s+straf\s+er\s+forskyldt)\b",
                                            pre_win[-65:],
                                            re.I,
                                        )
                                    ):
                                        cand = norm_ws(m_same_sent.group(1))
                                        if cand.lower() not in ("loven", "lovens", "bekendtgørelsen", "bekendtgørelsens"):
                                            ext_phrase = cand
                                            scope = "external"

            if scope == "external":
                # Skip Faroe Islands / Greenland royal-decree versions ("som sat i kraft for Færøerne/Grønland")
                # so they are never checked against the mainland Danish act's paragraph table.
                if hist_lbk_tail and RE_TERRITORIAL_EXT.match(hist_lbk_tail):
                    stats["territorial_version_skipped"] += len(items)
                    last_ext_phrase = ext_phrase
                    last_ext_end = gm.end()
                    continue

                # In operative body text (NOT BEKH/ANDH Indledning enabling clauses), if the statute
                # explicitly pins a specific historical consolidation ("jf. lovbekendtgørelse nr. N af <date>")
                # that is NOT the currently valid consolidation in the corpus, do not falsely evaluate
                # frozen transitional section numbers against the newer consolidation.
                if hist_lbk_tail and site != "Indledning (hjemmel)":
                    m_hlbk = RE_HIST_LBK_QUAL.match(hist_lbk_tail)
                    if m_hlbk:
                        lbk_key = ("LBK", int(m_hlbk.group(1)), int(m_hlbk.group(2)))
                        pinned_accn = registry["by_num_year"].get(lbk_key)
                        if pinned_accn is None:
                            stats["historical_lbk_skipped"] += len(items)
                            last_ext_phrase = ext_phrase
                            last_ext_end = gm.end()
                            continue
                        else:
                            forced_target_accn = pinned_accn

                last_ext_phrase = ext_phrase
                last_ext_end = gm.end()
                target_accn = forced_target_accn if forced_target_accn is not None else resolve_external_phrase(ext_phrase, registry)
                if target_accn == accn:
                    scope = "internal"
                    stats["self_by_title"] += len(items)
                elif target_accn is not None:
                    for p_key, s_num, is_rng in items:
                        k = (site, target_accn, p_key, s_num)
                        if k not in ext_seen:
                            ext_seen.add(k)
                            ext_refs.append({
                                "site": site,
                                "targetAccn": target_accn,
                                "targetPara": p_key,
                                "targetStk": s_num,
                                "isRange": is_rng,
                                "phrase": ext_phrase[:80],
                                "snippet": norm_ws(text[max(0, gm.start()-45):min(len(text), gm.end()+65)])[:180],
                            })
                    stats["ext_resolved"] += len(items)
                    continue
                else:
                    stats["ext_unresolved"] += len(items)
                    continue

            if scope == "internal":
                # Purely syntactic guard: skip if immediately preceded by non-DK instrument/repeal trigger
                if RE_NON_DK_CONTEXT.search(pre_win[-70:]):
                    stats["ext_unresolved"] += len(items)
                    continue
                for p_key, s_num, is_rng in items:
                    k = (site, p_key, s_num)
                    if k not in int_seen:
                        int_seen.add(k)
                        int_refs.append({
                            "site": site,
                            "targetPara": p_key,
                            "targetStk": s_num,
                            "isRange": is_rng,
                            "snippet": norm_ws(text[max(0, gm.start()-45):min(len(text), gm.end()+65)])[:180],
                        })
                stats["int_extracted"] += len(items)

        # Also extract explicit intra-paragraph "stk. N" references (e.g. "jf. stk. 2 og 3")
        # strictly outside any § citation group and without external-law/article context
        if "stk." in text.lower():
            for sm in RE_INTRA_STK.finditer(text):
                # Skip if overlapping or immediately after a § citation group
                if any(a - 5 <= sm.start() <= b + 20 for a, b in cit_spans):
                    continue
                pre_s = text[max(0, sm.start() - 80) : sm.start()]
                if (
                    "§" in pre_s[-45:]
                    or RE_NON_DK_CONTEXT.search(pre_s)
                    or re.search(r"\b(?:artikel|art\.|kapitel|bilag|punkt|pkt\.|samme\s+lov|nævnte\s+lov|bekendtgørelse|[a-zæøå\-]{3,}lov(?:en|ens))\b", pre_s, re.I)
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
                            "snippet": norm_ws(text[max(0, sm.start()-45):min(len(text), sm.end()+65)])[:180],
                        })
                        stats["intra_stk_extracted"] += 1

    return int_refs, ext_refs, dict(stats)


# ---------------------------------------------------------------------------
# Main corpus parsing driver
# ---------------------------------------------------------------------------

def parse_corpus(limit: int | None = None, accns_filter: set[str] | None = None, out_path: Path = PARSED_PATH) -> dict:
    if not MANIFEST_PATH.exists():
        raise SystemExit("No manifest.json found. Run harvest.py first.")
    manifest = json.loads(MANIFEST_PATH.read_text(encoding="utf-8"))
    files = manifest["files"]
    if accns_filter:
        files = [f for f in files if f["accn"] in accns_filter]
    if limit:
        files = files[:limit]

    print(f"[parse] Pass 1: Parsing structure & metadata for {len(files)} documents...")
    raw_docs: list[dict] = []
    mode_counts = Counter()

    for f in files:
        accn = f["accn"]
        xml_path = XML_DIR / f["filename"]
        if not xml_path.exists():
            continue
        raw_bytes = xml_path.read_bytes()
        root = ET.fromstring(raw_bytes)
        meta_refs = parse_meta_refs(root)

        if f.get("has_xml_body", b"<DokumentIndhold" in raw_bytes):
            paras, stk_texts, anomalies = parse_xml_body(root)
            parse_mode = "xml"
        else:
            fb_name = f.get("html_fallback")
            if fb_name and (HTML_FALLBACK_DIR / fb_name).exists():
                paras, stk_texts, anomalies, parse_mode = parse_html_fallback(HTML_FALLBACK_DIR / fb_name)
            else:
                paras, stk_texts, anomalies, parse_mode = {}, [], ["missing_body"], "meta_only"

        indl_el = root.find(".//Indledning")
        indl_txt = norm_ws(text_without_nota(indl_el)) if indl_el is not None else ""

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
            "metaRefs": meta_refs,
            "paras": paras,
            "stkTexts": stk_texts,
            "indledning": indl_txt,
            "anomalies": anomalies,
        })

    print(f"[parse] Pass 1 done. Modes: {dict(mode_counts)}")
    print(f"[parse] Pass 2: Building deterministic external law registry & extracting citations...")
    registry = build_law_registry(raw_docs)
    unambiguous_names = sum(1 for v in registry["by_name"].values() if v is not None)
    ambiguous_names = sum(1 for v in registry["by_name"].values() if v is None)
    print(f"[parse] Registry: {unambiguous_names} unambiguous law titles, {ambiguous_names} ambiguous (skipped safely)")

    total_stats = Counter()
    parsed_docs = []
    total_paras = 0
    total_repealed_paras = 0
    total_meta_refs = 0
    total_int_refs = 0
    total_ext_refs = 0

    for doc in raw_docs:
        parent_law_accn: str | None = None
        if doc["docType"] in ("BEKH", "BEKC", "BEKI", "ANDH", "ANDC", "ANDI") and doc["indledning"]:
            found_p: set[str] = set()
            for m in re.finditer(
                r"\b(lov\s+om\s+[^.,;()]+?(?:\s+m\.(?:v|m|fl)\.?)?(?=\s*(?:,|jf\.|jfr\.|som|fastsættes)|[.,;()]|$)|"
                r"[a-zæøå][a-zæøå\-]{3,40}lov(?:en|ens))\b",
                doc["indledning"],
                re.I,
            ):
                cand = norm_ws(m.group(1))
                if cand.lower() in ("loven", "lovens", "denne lov"):
                    continue
                pa = resolve_external_phrase(cand, registry)
                if pa and pa != doc["accn"]:
                    found_p.add(pa)
            if len(found_p) == 1:
                parent_law_accn = next(iter(found_p))
                total_stats["bek_parent_resolved"] += 1

        int_refs, ext_refs, st = extract_citations_from_doc(
            doc["accn"],
            doc["stkTexts"],
            registry,
            doc_type=doc["docType"],
            parent_law_accn=parent_law_accn,
        )
        # For BEKH / ANDH, also verify statutory enabling authority ("hjemmel") citations in <Indledning>
        # ONLY external references (never internal), so Lean 4 checks whether the parent Act's enabling § still exists!
        if doc["docType"] in ("BEKH", "ANDH") and doc["indledning"] and "§" in doc["indledning"]:
            _, indl_ext, _ = extract_citations_from_doc(
                doc["accn"],
                [{"para": "0", "stk": 0, "site": "Indledning (hjemmel)", "text": doc["indledning"]}],
                registry,
                doc_type=doc["docType"],
                parent_law_accn=parent_law_accn,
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
            "metaRefs": doc["metaRefs"],
            "paras": doc["paras"],
            "intRefs": int_refs,
            "extRefs": ext_refs,
            "anomalies": doc["anomalies"],
        })

    summary = {
        "documents": len(parsed_docs),
        "parse_modes": dict(mode_counts),
        "total_paragraphs": total_paras,
        "repealed_paragraphs": total_repealed_paras,
        "total_meta_refs": total_meta_refs,
        "total_int_refs": total_int_refs,
        "total_ext_refs": total_ext_refs,
        "extractor_stats": dict(total_stats),
    }
    out = {"summary": summary, "documents": parsed_docs}
    tmp = out_path.with_suffix(".json.tmp")
    tmp.write_text(json.dumps(out, ensure_ascii=False), encoding="utf-8")
    tmp.replace(out_path)
    print(f"[parse] Saved -> {out_path}")
    print(f"[parse] Summary: {json.dumps(summary, ensure_ascii=False, indent=2)}")
    return out


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--limit", type=int, default=0)
    ap.add_argument("--out", type=Path, default=PARSED_PATH)
    args = ap.parse_args()
    parse_corpus(limit=args.limit or None, out_path=args.out)


if __name__ == "__main__":
    main()
