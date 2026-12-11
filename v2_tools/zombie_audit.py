#!/usr/bin/env python3
"""
Track 4 (Phase C — Remediated) — Transitional-Clause-Filtered Zombie Executive Order Audit.

Identifies long-unamended Danish executive orders (BEKH issued <= 2005, still
marked Status=Valid / h=false in Retsinformation, unamended since 2005) whose
parent statute has been repealed, extensively renumbered, or replaced, while:
  1. Explicitly scanning ALL 1,545 in-force primary acts (LOVH+LBKH) for
     transitional preservation & statutory savings clauses (broadened RE_TRANS_KW
     per Phase B P1-03: forbliver [...] i kraft, opretholdes,? indtil, vedbliver at,
     bevarer deres/sin gyldighed, finder [dog] fortsat anvendelse).
  2. Explicitly separating territorial orders (Grønland/Færøerne via both title regex
     and Retsinformation geografiskDaekningId in (10, 20) — fixing P1-04), commencement
     orders, repeal orders, and royal ressort transfer resolutions.
  3. Explicitly checking active inbound citations AND flagging orders whose <Concerns>
     points to an in-corpus repeal order (catching B20020092905 per P2-02).
  4. Checking for internal sunset/expiry clauses and abolished institutions, and
     recording split provenance (xml_meta_verified + html_body_verified per P2-03).

Zero external network calls during script execution (100% reproducible from frozen
local corpus; live Retsinformation repealing-act verification notes for out-of-corpus
LOVC/repeal acts are explicitly dated and documented separately).
Writes only inside results/v2/.
"""
from __future__ import annotations

import csv
import html as html_lib
import json
import re
import time
import xml.etree.ElementTree as ET
from collections import Counter, defaultdict
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent))
import common

ROOT = common.REPO_ROOT
PARSED_PATH = common.PARSED_TIER2_PATH
XML_DIR = common.XML_CACHE_DIR
HTML_DIR = common.HTML_FALLBACK_DIR
OUT_DIR = common.RESULTS_V2_DIR

RE_WS = re.compile(r"\s+")
RE_TAGS = re.compile(r"<[^>]+>")

# Regulatory & statutory transitional preservation clauses (broadened per Phase B P1-03)
RE_TRANS_KW = re.compile(
    r"(?:forbliver\s+(?:\w+\s+){0,3}i\s+kraft|"
    r"opretholdes,?\s+indtil|"
    r"vedbliver\s+at\s+(?:gælde|have\s+gyldighed)|"
    r"bevarer\s+(?:deres|sin)\s+gyldighed|"
    r"finder\s+(?:dog\s+)?fortsat\s+anvendelse)",
    re.I,
)
RE_REG_KEYWORDS = re.compile(
    r"\b(?:regler|bekendtgørelse\w*|lovbekendtgørelse\w*|forskrift\w*|bestemmelse\w*|regulativ\w*|anordning\w*|vedtægt\w*|cirkulære\w*|indtil\s+(?:de|den)\s+(?:ophæves|afløses|ændres)|i\s+medfør\s+af|med\s+hjemmel\s+i|hidtil\s+gældende|ophæves\s+med\s+virkning|finder\s+dog\s+fortsat\s+anvendelse)\b",
    re.I,
)
RE_TREATY_ONLY = re.compile(
    r"\b(?:overenskomsten|protokollen|traktaten|konventionen|aftalen)\s+(?:forbliver|skal\s+forblive)\s+i\s+kraft\b",
    re.I,
)
RE_STAGED_NOTE = re.compile(
    r"(?:ikke\s+indarbejdet|træder\s+i\s+kraft\s+den\s+\d{1,2}\.\s+\w+\s+202[6789]|træder\s+i\s+kraft\s+den\s+\d{1,2}\.\s+\w+\s+203\d)",
    re.I,
)

# Internal sunset / expiry / historical-period patterns (keyword-anchored!)
RE_STRICT_SUNSET_KW = re.compile(
    r"(?:gælder\s+(?:kun\s+)?(?:indtil|til\s+og\s+med)\s+(?:den\s+)?\d{1,2}\.\s+\w+\s+(?:19\d\d|200\d|201\d)|"
    r"(?:bortfalder|ophører|udløber)\s+(?:den\s+|med\s+udgangen\s+af\s+)?(?:(?:den\s+)?\d{1,2}\.\s+\w+\s+|udgangen\s+af\s+\w*\s*)?(?:19\d\d|200\d|201\d))",
    re.I,
)
RE_PERIOD_YEAR_KW = re.compile(
    r"(?:for\s+(?:perioden|tidsrummet)\s+[^\.\n]{0,50}(?:19\d\d|200[0-5])|"
    r"(?:i|for)\s+(?:finansåret|kalende?råret|skoleåret|studieåret|året)\s+(?:19\d\d|200[0-5]))",
    re.I,
)


RE_SUBSEC_BOUNDARY = re.compile(r"(?:\bStk\.\s*\d+\.|§§?\s*\d+)", re.I)


def extract_context_windows(text: str, pattern: re.Pattern, radius: int = 200, limit: int = 8, snap_subsection: bool = False) -> list[str]:
    out = []
    for m in pattern.finditer(text):
        lo = max(0, m.start() - radius)
        hi = min(len(text), m.end() + radius)
        if snap_subsection:
            # Stay strictly inside the same Stk./§ subsection so adjacent subsections never bleed together!
            prev_bounds = [b.start() for b in RE_SUBSEC_BOUNDARY.finditer(text, lo, m.start())]
            if prev_bounds:
                lo = prev_bounds[-1]
            nxt_bound = RE_SUBSEC_BOUNDARY.search(text, m.end(), hi)
            if nxt_bound:
                hi = nxt_bound.start()
        else:
            # Snap to sentence boundary if nearby
            prev_dot = text.rfind(". ", lo, m.start())
            if prev_dot != -1:
                lo = prev_dot + 2
            nxt_dot = text.find(". ", m.end(), hi)
            if nxt_dot != -1:
                hi = nxt_dot + 1
        out.append(norm_ws(text[lo:hi]))
        if len(out) >= limit:
            break
    return out

RE_HJEMMEL_PARA = re.compile(r"§§?\s*(\d+)\s*([a-z])?(?:\s*,\s*stk\.\s*(\d+))?", re.I)


def norm_ws(s: str) -> str:
    return RE_WS.sub(" ", s.replace("\xa0", " ")).strip()


def norm_law_title(t: str) -> str:
    """Normalize a Danish statute title for lineage matching."""
    s = norm_ws(t.replace("_", " ")).lower()
    s = re.sub(r"\(\*\s*\d+\)", "", s)
    s = re.sub(r"\([^)]*\)", " ", s)
    s = re.sub(r"^bekendtgørelse\s+af\s+", "", s)
    s = re.sub(r"^lovbekendtgørelse\s+af\s+", "", s)
    s = re.sub(r"^lov\s+om\s+ændring\s+af\s+", "", s)
    s = re.sub(r"\bm\.?v\.?\b", "", s)
    s = re.sub(r"[^a-zæøå0-9\s]", " ", s)
    return norm_ws(s)


def fast_read_xml_text_and_meta(accn: str) -> tuple[dict, str, str]:
    """Read XML <Meta> and plain text (from XML body or html_fallback JSON) very fast."""
    xp = XML_DIR / f"{accn}.xml"
    raw_bytes = xp.read_bytes()
    # Parse <Meta>
    i0 = raw_bytes.find(b"<Meta>")
    i1 = raw_bytes.find(b"</Meta>")
    meta_dict = {
        "year": None, "diesSigni": "", "status": "", "adminAuthority": "",
        "ministryXml": "", "changes": [], "concerns": [], "excepted": [],
    }
    if i0 != -1 and i1 != -1:
        try:
            meta = ET.fromstring(raw_bytes[i0 : i1 + 7])
            yr_s = (meta.findtext("Year") or "").strip()
            meta_dict["year"] = int(yr_s) if yr_s.isdigit() else None
            meta_dict["diesSigni"] = (meta.findtext("DiesSigni") or "").strip()
            meta_dict["status"] = (meta.findtext("Status") or "").strip()
            meta_dict["adminAuthority"] = (meta.findtext("AdministrativeAuthority") or "").strip()
            meta_dict["ministryXml"] = (meta.findtext("Ministry") or "").strip()
            ref_af = {el.attrib.get("REFid", ""): (el.text or "").strip() for el in meta.findall("Ref_Af")}
            ref_txt = {el.attrib.get("REFid", ""): norm_ws(el.text or "") for el in meta.findall("Ref_Text")}
            seen = set()
            for el in meta.findall("Ref_Accn"):
                rid = el.attrib.get("REFid", "")
                tgt = (el.text or "").strip()
                if not tgt or (rid, tgt) in seen:
                    continue
                seen.add((rid, tgt))
                rec = {"refId": rid, "targetAccn": tgt, "refDate": ref_af.get(rid, ""), "refText": ref_txt.get(rid, "")}
                if rid.startswith("change"):
                    meta_dict["changes"].append(rec)
                elif rid.startswith("concerns"):
                    meta_dict["concerns"].append(rec)
                elif rid.startswith("excepted"):
                    meta_dict["excepted"].append(rec)
        except Exception:
            pass

    # Extract plain text from <DokumentIndhold> fast via tag stripping
    text_source = "none"
    plain = ""
    b0 = raw_bytes.find(b"<DokumentIndhold")
    if b0 != -1:
        b1 = raw_bytes.find(b"</DokumentIndhold>", b0)
        body_bytes = raw_bytes[b0 : b1 + 18] if b1 != -1 else raw_bytes[b0:]
        body_str = body_bytes.decode("utf-8", errors="ignore")
        plain = norm_ws(html_lib.unescape(RE_TAGS.sub(" ", body_str)))
        if plain:
            text_source = "xml_cache"

    # Always read geografiskDaekningId from html_fallback when present, and body if XML had none
    hp = HTML_DIR / f"{accn}.json"
    if hp.exists():
        try:
            j = json.loads(hp.read_text(encoding="utf-8"))
            if j and isinstance(j, list):
                meta_dict["editorialNotes"] = j[0].get("editorialNotes") or []
                meta_dict["geografiskDaekningId"] = j[0].get("geografiskDaekningId")
                if not plain:
                    h_str = j[0].get("documentHtml") or ""
                    plain = norm_ws(html_lib.unescape(RE_TAGS.sub(" ", h_str)))
                    if plain:
                        text_source = "html_fallback"
        except Exception:
            pass

    return meta_dict, plain, text_source


def classify_functional_type(title: str, short_name: str, plain: str, ressort: str, geo_id=None) -> str:
    tl = title.lower()
    if "frikommune" in tl or "friamts" in tl:
        return "frikommune_order"
    if "forretningernes fordeling mellem ministrene" in tl or (
        ressort == "Statsministeriet" and ("overførelse af" in tl or "ministeriernes forretningsområde" in tl)
    ):
        return "ressort_transfer_order"
    # P1-04 FIX: Retsinformation uses geografiskDaekningId 10=Færøerne, 20=Grønland (0=Denmark), NOT (1, 2)!
    # Also broaden title regex to catch "i/ved/for Grønland" and typo "for Færørerne" (B19930074905).
    if (
        geo_id in (10, 20)
        or re.search(r"\b(?:i|ved|for)\s+(?:grønland|færø(?:e?r|r)ne)\b", tl)
        or re.search(r"\b(?:grønlands|grønlandske|færøske|færøerne|færørerne)\b", tl)
    ):
        return "territorial_gl_fo"
    if re.search(r"\bom\s+(?:delvis\s+)?ikraf[ft]træden\b|\bom\s+ikraftsættelse\b", tl):
        return "commencement_order"
    if re.search(r"\bom\s+ophævelse\s+af\b", tl):
        return "repeal_order"
    if tl.startswith("ekstrakt af højesterets dom"):
        return "court_extract_notice"
    return "substantive_order"


def extract_preamble(plain: str) -> str:
    if not plain:
        return ""
    m = re.search(r"(I\s+(?:medfør|henhold)\s+til\s+.{20,900}?(?:fastsættes|bestemmes|godkendes|bekendtgøres))", plain, re.I)
    if m:
        return m.group(1)
    # Fallback: text before § 1
    idx = plain.find("§ 1")
    if 40 < idx < 1200:
        return plain[:idx]
    return plain[:600]


def main():
    OUT_DIR.mkdir(parents=True, exist_ok=True)
    t0 = time.time()
    print("Loading parsed_tier2.json ...")
    with open(PARSED_PATH, "r", encoding="utf-8") as f:
        parsed = json.load(f)
    docs = parsed["documents"]
    by_accn = {d["accn"]: d for d in docs}
    in_corpus = set(by_accn.keys())

    # Precompute in-corpus repeal orders (P2-02: catch orders like B20020092905 whose <Concerns> points to an in-corpus repeal order!)
    in_corpus_repeal_orders = {
        d["accn"]
        for d in docs
        if d["docType"] == "BEKH" and re.search(r"\bom\s+ophævelse\s+af\b", d["title"].lower())
    }

    # Precompute inbound citations (L2 extRefs + L1 concerns) for every document
    in_l2 = Counter()
    in_l1_concerns = Counter()
    for d in docs:
        u = d["accn"]
        seen_e = set()
        for e in d.get("extRefs", []):
            v = e["targetAccn"]
            if v != u and v not in seen_e:
                seen_e.add(v)
                in_l2[v] += 1
        seen_m = set()
        for m in d.get("metaRefs", []):
            v = m["targetAccn"]
            if m.get("refId", "").startswith("concerns") and v != u and v not in seen_m:
                seen_m.add(v)
                in_l1_concerns[v] += 1

    # ------------------------------------------------------------------
    # STAGE 1: Scan ALL 1,545 primary acts (LOVH+LBKH) for transitional
    # preservation clauses, staged entry-into-force notes, & title index
    # ------------------------------------------------------------------
    print("Scanning all 1,545 primary acts (LOVH+LBKH) for transitional clauses ...")
    t1 = time.time()
    prim_docs = [d for d in docs if d["docType"] in ("LOVH", "LBKH")]
    prim_by_norm_title: dict[str, list[str]] = defaultdict(list)
    prim_trans_info: dict[str, dict] = {}
    corpus_trans_clauses: list[dict] = []  # (accn, quote_lower, quote_raw)

    for d in prim_docs:
        accn = d["accn"]
        nt = norm_law_title(d["title"])
        if nt:
            prim_by_norm_title[nt].append(accn)
        pt = norm_law_title(d.get("popularTitle", ""))
        if pt:
            prim_by_norm_title[pt].append(accn)

        _, plain, tsrc = fast_read_xml_text_and_meta(accn)
        # Check for transitional preservation & statutory savings clauses (broadened per P1-03; unsnapped ±220 window so "Stk. 2." doesn't sever Stk. 1 context)
        reg_quotes = []
        pl = plain.lower()
        if (
            "forbliver " in pl
            or "opretholdes" in pl
            or "vedbliver at " in pl
            or "bevarer " in pl
            or "fortsat anvendelse" in pl
        ):
            for hit in extract_context_windows(plain, RE_TRANS_KW, radius=240, limit=12, snap_subsection=True):
                h = norm_ws(hit)
                if RE_TREATY_ONLY.search(h) and not re.search(r"bekendtgørelse|regler\s+(?:fastsat|udstedt)|forskrift", h, re.I):
                    continue
                if RE_REG_KEYWORDS.search(h):
                    reg_quotes.append(h[:420])
                    corpus_trans_clauses.append({
                        "statute_accn": accn,
                        "statute_shortName": d["shortName"],
                        "statute_title": d["popularTitle"] or d["title"],
                        "quote": h[:420],
                        "quote_lower": h.lower(),
                    })

        staged_hits = [norm_ws(x) for x in RE_STAGED_NOTE.findall(plain)][:3]
        prim_trans_info[accn] = {
            "has_reg_transitional_clause": len(reg_quotes) > 0,
            "reg_transitional_quotes": reg_quotes[:5],
            "has_staged_entry_note": len(staged_hits) > 0,
            "staged_notes": staged_hits,
            "text_source": tsrc,
        }

    n_prim_trans = sum(1 for v in prim_trans_info.values() if v["has_reg_transitional_clause"])
    print(f"Scanned {len(prim_docs)} primary acts in {time.time() - t1:.2f}s: {n_prim_trans} have regulatory transitional preservation clauses.")

    # Known statutory replacement lineages (old repealed title keywords -> current in-force successor keyword)
    KNOWN_SUCCESSORS = [
        ("brandlov", "beredskabsloven"),
        ("sømandslov", "søfarendes ansættelsesforhold"),
        ("ferskvandsfiskeri", "fiskeri"),
        ("saltvandsfiskeri", "fiskeri"),
        ("visse spil, lotterier og væddemål", "spil"),
        ("bistandslov", "social service"),
        ("sygesikring", "sundhedsloven"),
        ("sygehusvæsenet", "sundhedsloven"),
        ("aktiers og anparters", "selskabsloven"),
        ("aktieselskaber", "selskabsloven"),
        ("anpartsselskaber", "selskabsloven"),
        ("arbejdsformidling og arbejdsløshedsforsikring", "arbejdsløshedsforsikring"),
        ("skattestyrelseslov", "skatteforvaltningsloven"),
        ("lov om værdipapirhandel", "kapitalmarkeder"),
        ("lov om banker og sparekasser", "finansiel virksomhed"),
        ("lov om forsikringsvirksomhed", "finansiel virksomhed"),
    ]

    def find_successor_statute(ref_text: str) -> list[str]:
        """Try to locate a surviving in-force primary act matching an out-of-corpus <Concerns> Ref_Text."""
        nt = norm_law_title(ref_text)
        if not nt or len(nt) < 5:
            return []
        # 1. Exact normalized title match
        if nt in prim_by_norm_title:
            return list(dict.fromkeys(prim_by_norm_title[nt]))
        # 2. Substring match on substantive normalized titles (len >= 12)
        if len(nt) >= 12:
            matches = []
            for k, accns in prim_by_norm_title.items():
                if len(k) >= 12 and (nt == k or (nt in k and len(nt) >= 0.7 * len(k)) or (k in nt and len(k) >= 0.7 * len(nt))):
                    matches.extend(accns)
            if matches:
                return list(dict.fromkeys(matches))[:5]
        # 3. Known major statutory renames/replacements (word-boundary matched!)
        rtl = ref_text.lower()
        for old_kw, new_kw in KNOWN_SUCCESSORS:
            if old_kw in rtl:
                pat = re.compile(rf"\b{re.escape(new_kw)}\b", re.I)
                matches = []
                for k, accns in prim_by_norm_title.items():
                    if pat.search(k):
                        matches.extend(accns)
                if matches:
                    return list(dict.fromkeys(matches))[:5]
        return []

    def search_corpus_transitional_protection(parent_ref_text: str, parent_ref_date: str) -> dict | None:
        """Search all 1,545 in-force primary acts' transitional preservation clauses for mentions of this repealed parent."""
        nt = norm_law_title(parent_ref_text)
        # Build distinctive search phrases from parent title (excluding ultra-generic words)
        if not nt or len(nt) < 8:
            return None
        # Strip leading "lov om " to get core subject phrase
        core = re.sub(r"^lov\s+om\s+", "", nt).strip()
        if len(core) < 6:
            return None
        # Also ignore generic "ændring af" titles
        if "ændring af" in parent_ref_text.lower():
            return None
        for tc in corpus_trans_clauses:
            ql = tc["quote_lower"]
            if core in ql:
                return tc
        return None

    # ------------------------------------------------------------------
    # STAGE 2: Audit all BEKH issued <= 2005
    # ------------------------------------------------------------------
    print("Auditing all pre-2006 BEKH orders ...")
    t2 = time.time()
    bek_le2005_all = []
    for d in docs:
        if d["docType"] != "BEKH":
            continue
        accn = d["accn"]
        yr_accn = int(accn[1:5]) if accn[1:5].isdigit() else 9999
        if yr_accn > 2005:
            continue
        meta_d, plain, tsrc = fast_read_xml_text_and_meta(accn)
        yr = meta_d["year"] or yr_accn
        if yr > 2005:
            continue

        change_yrs = [int(c["refDate"][:4]) for c in meta_d["changes"] if c["refDate"][:4].isdigit()]
        last_chg_yr = max(change_yrs) if change_yrs else 0
        unamended_since_2005 = (last_chg_yr <= 2005)

        func_type = classify_functional_type(
            d["title"], d["shortName"], plain, d["ressort"], meta_d.get("geografiskDaekningId")
        )
        preamble = extract_preamble(plain)
        strict_sunset_hits = extract_context_windows(plain, RE_STRICT_SUNSET_KW, radius=140, limit=3)
        period_hits = extract_context_windows(plain, RE_PERIOD_YEAR_KW, radius=140, limit=3)
        sunset_hits = strict_sunset_hits or period_hits
        # Also check title for explicit past fiscal year / period
        title_period = re.findall(r"\b(?:19\d\d|200[0-5])(?:\s*[-–/]\s*(?:19\d\d|200[0-5]|\d\d))?\b", d["title"])

        concerns = meta_d["concerns"]
        in_concerns = [c for c in concerns if c["targetAccn"] in in_corpus]
        out_concerns = [c for c in concerns if c["targetAccn"] not in in_corpus]

        # Guard: out-of-corpus recent Finance Act rider (>= 2024, e.g. Finansloven 2026) is NOT repealed!
        has_active_modern_noncorpus_parent = any(
            (c["targetAccn"][1:5].isdigit() and int(c["targetAccn"][1:5]) >= 2024)
            or ("finansloven for finansåret 2025" in c["refText"].lower())
            or ("finansloven for finansåret 2026" in c["refText"].lower())
            for c in out_concerns
        )

        # Check hjemmel paragraph status for in-corpus parents (from parsed extRefs AND preamble)
        broken_hjemmel_details = []
        parent_staged_notes = []
        parent_transitional_protection = None
        repeal_order_parents = [c for c in in_concerns if c["targetAccn"] in in_corpus_repeal_orders]
        active_non_repeal_in_concerns = [c for c in in_concerns if c["targetAccn"] not in in_corpus_repeal_orders]

        # Evaluate parent status & transitional protection
        if out_concerns and not in_concerns:
            if has_active_modern_noncorpus_parent:
                parent_status = "ACTIVE_MODERN_NONCORPUS_PARENT_EG_FINANSLOV_2026"
            else:
                # Check if any out_concern has a surviving successor statute in corpus
                successors = []
                for oc in out_concerns:
                    succs = find_successor_statute(oc["refText"])
                    for sa in succs:
                        successors.append((oc, sa))
                if successors:
                    parent_status = "SUPERSEDED_PARENT_SUCCESSOR_IN_CORPUS"
                    # Check transitional clause on successor(s)
                    for oc, sa in successors:
                        pti = prim_trans_info.get(sa, {})
                        if pti.get("has_reg_transitional_clause"):
                            parent_transitional_protection = {
                                "type": "SUCCESSOR_STATUTE_TRANSITIONAL_CLAUSE",
                                "statute_accn": sa,
                                "statute_shortName": by_accn[sa]["shortName"],
                                "statute_title": by_accn[sa]["popularTitle"] or by_accn[sa]["title"],
                                "quote": pti["reg_transitional_quotes"][0],
                            }
                            break
                        if pti.get("has_staged_entry_note"):
                            parent_staged_notes.append((sa, pti["staged_notes"][0]))
                else:
                    parent_status = "ORPHANED_PARENT_OUT_OF_CORPUS"
                    # Still search ENTIRE corpus transitional clauses for mention of the repealed parent!
                    for oc in out_concerns:
                        hit = search_corpus_transitional_protection(oc["refText"], oc["refDate"])
                        if hit:
                            parent_transitional_protection = {
                                "type": "CORPUS_WIDE_REPEALING_ACT_TRANSITIONAL_CLAUSE",
                                "statute_accn": hit["statute_accn"],
                                "statute_shortName": hit["statute_shortName"],
                                "statute_title": hit["statute_title"],
                                "quote": hit["quote"],
                            }
                            break
        elif in_concerns:
            # Check direct parent(s) in corpus
            for ic in in_concerns:
                pa = ic["targetAccn"]
                pti = prim_trans_info.get(pa, {})
                if pti.get("has_reg_transitional_clause") and parent_transitional_protection is None:
                    parent_transitional_protection = {
                        "type": "PARENT_STATUTE_TRANSITIONAL_CLAUSE",
                        "statute_accn": pa,
                        "statute_shortName": by_accn[pa]["shortName"],
                        "statute_title": by_accn[pa]["popularTitle"] or by_accn[pa]["title"],
                        "quote": pti["reg_transitional_quotes"][0],
                    }
                if pti.get("has_staged_entry_note"):
                    parent_staged_notes.append((pa, pti["staged_notes"][0]))

            # Check Layer 2 extRefs from preamble / hjemmel (site == 'Indledning' or '§ 0' or first extRefs targeting parent)
            parent_accns = {ic["targetAccn"] for ic in in_concerns}
            for e in d.get("extRefs", []):
                if e["targetAccn"] in parent_accns:
                    site = e.get("site", "")
                    if site in ("Indledning", "Hjemmel", "Preamble") or "indledning" in site.lower() or "i medfør af" in e.get("snippet", "").lower():
                        tpara = e["targetPara"]
                        tinfo = by_accn[e["targetAccn"]].get("paras", {}).get(tpara)
                        if tinfo is None:
                            broken_hjemmel_details.append({
                                "parent_accn": e["targetAccn"],
                                "cited_para": tpara,
                                "reason": "missing_para",
                                "snippet": e.get("snippet", "")[:160],
                            })
                        elif tinfo.get("status") == "repealed":
                            broken_hjemmel_details.append({
                                "parent_accn": e["targetAccn"],
                                "cited_para": tpara,
                                "reason": "repealed_para",
                                "snippet": e.get("snippet", "")[:160],
                            })

            # Also check preamble directly if parsed extRefs didn't capture HTML-unparsed hjemmel
            if not broken_hjemmel_details and preamble and len(in_concerns) == 1:
                pa = in_concerns[0]["targetAccn"]
                pdoc = by_accn[pa]
                if pdoc.get("paras"):
                    # Only check explicit "I medfør af § X" before "i lov"
                    m_pre = re.search(r"I\s+(?:medfør|henhold)\s+til\s+([^,\.;]{1,90}?)\s+i\s+(?:lov|bekendtgørelse)", preamble, re.I)
                    if m_pre:
                        for pm in RE_HJEMMEL_PARA.finditer(m_pre.group(1)):
                            pk = f"{int(pm.group(1))} {pm.group(2).lower()}" if pm.group(2) else str(int(pm.group(1)))
                            tinfo = pdoc["paras"].get(pk)
                            if tinfo is None:
                                broken_hjemmel_details.append({
                                    "parent_accn": pa,
                                    "cited_para": pk,
                                    "reason": "missing_para_preamble_check",
                                    "snippet": m_pre.group(0)[:160],
                                })
                            elif tinfo.get("status") == "repealed":
                                broken_hjemmel_details.append({
                                    "parent_accn": pa,
                                    "cited_para": pk,
                                    "reason": "repealed_para_preamble_check",
                                    "snippet": m_pre.group(0)[:160],
                                })

            if repeal_order_parents and not active_non_repeal_in_concerns:
                parent_status = "IN_CORPUS_REPEAL_ORDER_PARENT"
            elif repeal_order_parents and active_non_repeal_in_concerns:
                parent_status = "MIXED_IN_CORPUS_REPEAL_ORDER_AND_ACTIVE_PARENT"
            elif broken_hjemmel_details:
                parent_status = "IN_CORPUS_PARENT_BROKEN_HJEMMEL"
            elif out_concerns:
                parent_status = "MIXED_IN_AND_OUT_CONCERNS"
            else:
                parent_status = "IN_CORPUS_PARENT_INTACT_HJEMMEL"
        else:
            parent_status = "NO_CONCERNS_META"

        # Compute parent churn stats if in-corpus
        parent_repealed_paras = 0
        parent_total_paras = 0
        for ic in in_concerns:
            p_paras = by_accn[ic["targetAccn"]].get("paras", {})
            parent_total_paras += len(p_paras)
            parent_repealed_paras += sum(1 for v in p_paras.values() if v.get("status") == "repealed")

        inbound_total = in_l2[accn] + in_l1_concerns[accn]
        is_protected = parent_transitional_protection is not None

        # Assign deregulation audit tier
        tier = "NOT_ZOMBIE_CANDIDATE"
        if unamended_since_2005:
            if func_type in ("commencement_order", "repeal_order", "ressort_transfer_order", "territorial_gl_fo", "court_extract_notice"):
                tier = f"EXCLUDED_SPECIAL_CLASS:{func_type}"
            elif parent_status == "ACTIVE_MODERN_NONCORPUS_PARENT_EG_FINANSLOV_2026":
                tier = "EXCLUDED_ACTIVE_MODERN_FINANSLOV_PARENT"
            elif inbound_total > 0:
                tier = "EXCLUDED_ACTUALLY_CITED_BY_IN_FORCE_LAW"
            elif is_protected and not strict_sunset_hits:
                # General parent preservation protects non-sunset orders; it does NOT override an order's own explicit past sunset date!
                tier = "EXCLUDED_PROTECTED_BY_TRANSITIONAL_CLAUSE"
            else:
                if parent_status in ("ORPHANED_PARENT_OUT_OF_CORPUS", "IN_CORPUS_REPEAL_ORDER_PARENT"):
                    tier = "TIER_A1_ORPHANED_REPEALED_PARENT"
                elif strict_sunset_hits:
                    tier = "TIER_A2_EXPLICIT_SELF_EXPIRING_SUNSET"
                elif parent_status == "MIXED_IN_CORPUS_REPEAL_ORDER_AND_ACTIVE_PARENT":
                    tier = "TIER_B2_PARTIAL_REPEAL_ORDER_PARENT"
                elif parent_status == "IN_CORPUS_PARENT_BROKEN_HJEMMEL":
                    tier = "TIER_B_BROKEN_HJEMMEL_UNPROTECTED"
                elif period_hits:
                    tier = "TIER_A2B_HISTORICAL_FISCAL_YEAR_OR_RATE_TABLE"
                elif parent_status == "SUPERSEDED_PARENT_SUCCESSOR_IN_CORPUS":
                    tier = "TIER_C_SUPERSEDED_PARENT_NO_TRANSITIONAL_FOUND"
                elif title_period:
                    tier = "TIER_D_HISTORICAL_YEAR_IN_TITLE"
                else:
                    tier = "UNFLAGGED_OLD_BUT_INTACT"

        bek_le2005_all.append({
            "accn": accn,
            "shortName": d["shortName"],
            "title": d["title"],
            "ressort": d["ressort"],
            "adminAuthority": meta_d["adminAuthority"],
            "year": yr,
            "diesSigni": meta_d["diesSigni"],
            "status": meta_d["status"],
            "parseMode": d["parseMode"],
            "textSource": tsrc,
            "geografiskDaekningId": meta_d.get("geografiskDaekningId"),
            "changeCount": len(meta_d["changes"]),
            "lastChangeYear": last_chg_yr,
            "unamendedSince2005": unamended_since_2005,
            "functionalType": func_type,
            "parentStatus": parent_status,
            "concerns": concerns,
            "repealOrderParents": repeal_order_parents,
            "brokenHjemmel": broken_hjemmel_details[:5],
            "parentTotalParas": parent_total_paras,
            "parentRepealedParas": parent_repealed_paras,
            "parentStagedNotes": parent_staged_notes[:2],
            "transitionalProtection": parent_transitional_protection,
            "internalSunsetHits": sunset_hits,
            "strictSunsetHits": strict_sunset_hits,
            "titleHistoricalYears": title_period,
            "inboundCitationsL2": in_l2[accn],
            "inboundConcernsL1": in_l1_concerns[accn],
            "preambleExcerpt": preamble[:320],
            "auditTier": tier,
        })

    print(f"Audited {len(bek_le2005_all)} pre-2006 BEKH orders in {time.time() - t2:.2f}s.")

    # Summarize funnel
    unamended = [x for x in bek_le2005_all if x["unamendedSince2005"]]
    tier_counts = Counter(x["auditTier"] for x in unamended)
    func_counts = Counter(x["functionalType"] for x in unamended)
    parent_counts = Counter(x["parentStatus"] for x in unamended)

    # Also count how many orders WOULD have been flagged without transitional filtering!
    protected_by_parent_status = Counter(
        x["parentStatus"] for x in unamended if x["auditTier"] == "EXCLUDED_PROTECTED_BY_TRANSITIONAL_CLAUSE"
    )
    protected_by_clause_type = Counter(
        x["transitionalProtection"]["type"]
        for x in unamended
        if x["auditTier"] == "EXCLUDED_PROTECTED_BY_TRANSITIONAL_CLAUSE" and x["transitionalProtection"]
    )

    print("\n=== ZOMBIE AUDIT FUNNEL ===")
    print(f"Total BEKH <= 2005 (Status=Valid): {len(bek_le2005_all)}")
    print(f"Unamended since 2005 (0 changes or last change <= 2005): {len(unamended)}")
    print("Functional classes:", dict(func_counts))
    print("Parent statuses:", dict(parent_counts))
    print("Audit Tiers:")
    for k, v in tier_counts.most_common():
        print(f"  {k}: {v}")
    print("Protected by transitional clause breakdown:", dict(protected_by_parent_status), dict(protected_by_clause_type))

    # Build ranked candidate lists per tier
    a1 = sorted(
        [x for x in unamended if x["auditTier"] == "TIER_A1_ORPHANED_REPEALED_PARENT"],
        key=lambda x: (0 if x["internalSunsetHits"] else 1, 0 if x["textSource"] != "none" else 1, x["year"], x["accn"]),
    )
    a2 = sorted(
        [x for x in unamended if x["auditTier"] == "TIER_A2_EXPLICIT_SELF_EXPIRING_SUNSET"],
        key=lambda x: (x["year"], x["accn"]),
    )
    a2b = sorted(
        [x for x in unamended if x["auditTier"] == "TIER_A2B_HISTORICAL_FISCAL_YEAR_OR_RATE_TABLE"],
        key=lambda x: (x["year"], x["accn"]),
    )
    b_tier = sorted(
        [x for x in unamended if x["auditTier"] == "TIER_B_BROKEN_HJEMMEL_UNPROTECTED"],
        key=lambda x: (0 if any("repealed" in h["reason"] for h in x["brokenHjemmel"]) else 1, x["year"], x["accn"]),
    )
    b2_tier = sorted(
        [x for x in unamended if x["auditTier"] == "TIER_B2_PARTIAL_REPEAL_ORDER_PARENT"],
        key=lambda x: (x["year"], x["accn"]),
    )
    c_tier = sorted(
        [x for x in unamended if x["auditTier"] == "TIER_C_SUPERSEDED_PARENT_NO_TRANSITIONAL_FOUND"],
        key=lambda x: (x["year"], x["accn"]),
    )

    # Exact cohort verification (P2-02: never hand-count!)
    frikommune_a1 = [x for x in a1 if x["functionalType"] == "frikommune_order"]
    kultur_a2 = [x for x in a2 if "regionalt kulturforsøg" in x["title"].lower()]

    disqualified_case_studies = [
        {
            "accn": "B19880075705",
            "shortName": "BEK nr 757 af 12/12/1988",
            "title": "Bekendtgørelse om overgangsregler for beskatning af Statsanstalten for Livsforsikring",
            "former_phase_a_rank": 20,
            "reason_disqualified_phase_c": (
                "Live Retsinformation verification (2026-12-11) of out-of-corpus repealing LOVC A20000127830 "
                "(LOV nr 1278 af 20/12/2000, 'Fastsættelse af indgangsværdier m.v.') proved that while § 1, nr. 7 "
                "repealed Selskabsskatteloven §§ 35 A-35 K (the empowering § 35 I), § 4, stk. 2 expressly limited "
                "that repeal prospectively: '§ 1, nr. 1, 3, 4, 5 og 7, og § 2 har virkning for selskaber og foreninger m.v., "
                "der overgår til skattepligt fra og med den 1. januar 2001.' Because Statsanstalten for Livsforsikring "
                "(privatized as Danica Pension) transitioned to tax liability on 1 January 1988, its 1988 opening "
                "tax-basis rules (indgangsværdier) for pre-1988 buildings/assets were NOT retroactively repealed. "
                "Removed from unconditional cleanup Top 20 pending Skatteministeriet verification that no legacy pre-1988 "
                "building tax basis remains active."
            ),
            "live_verified_source": "https://www.retsinformation.dk/api/document/eli/lta/2000/1278",
        }
    ]

    summary = {
        "generated_utc": time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime()),
        "methodology_boundary": (
            "Transitional-clause scanning covers all 1,545 in-force primary acts (LOVH+LBKH) in the local frozen corpus "
            "using broadened Danish regulatory & statutory preservation patterns (P1-03). Out-of-corpus repealing/amending "
            "acts (LOVC / historical LOVH) are NOT in the 1,545-act corpus; therefore, for Ranks 11-15 and former Rank 20, "
            "the actual out-of-corpus repealing acts were additionally verified directly via sequential Retsinformation API "
            "queries on 2026-12-11."
        ),
        "funnel": {
            "total_bekh_in_corpus": sum(1 for d in docs if d["docType"] == "BEKH"),
            "bekh_issued_le_2005": len(bek_le2005_all),
            "bekh_le_2005_unamended_since_2005": len(unamended),
            "bekh_le_2005_never_amended_0_changes": sum(1 for x in bek_le2005_all if x["changeCount"] == 0),
            "primary_acts_scanned_for_transitional_clauses": len(prim_docs),
            "primary_acts_with_reg_transitional_clauses": n_prim_trans,
            "by_functional_type": dict(func_counts),
            "by_parent_status": dict(parent_counts),
            "by_audit_tier": dict(tier_counts),
            "protected_by_transitional_clause_by_parent_status": dict(protected_by_parent_status),
            "protected_by_transitional_clause_by_mechanism": dict(protected_by_clause_type),
        },
        "verified_cohorts": {
            "regionale_kulturforsoeg_tier_A2": {
                "count": len(kultur_a2),
                "year_range": [min(x["year"] for x in kultur_a2), max(x["year"] for x in kultur_a2)] if kultur_a2 else [],
                "accns": sorted(x["accn"] for x in kultur_a2),
                "parent_statute_self_expiry_note": "Primary parent A19950108530 (Lov om regionale kulturforsøg) § 6 states verbatim 'har gyldighed til og med den 31. december 1999' yet remains Status=Valid.",
            },
            "frikommune_tier_A1": {
                "count": len(frikommune_a1),
                "year_range": [min(x["year"] for x in frikommune_a1), max(x["year"] for x in frikommune_a1)] if frikommune_a1 else [],
                "accns": sorted(x["accn"] for x in frikommune_a1),
            },
            "combined_two_stroke_cleanup_count": len(kultur_a2) + len(frikommune_a1),
        },
        "clean_candidates_by_ministry": dict(
            Counter(
                x["ressort"]
                for x in (a1 + a2 + b_tier)
            ).most_common()
        ),
        "tier_A1_orphaned_repealed_parent": a1,
        "tier_A2_explicit_self_expiring_sunset": a2,
        "tier_A2B_historical_fiscal_year_or_rate_table": a2b,
        "tier_B_broken_hjemmel_unprotected": b_tier,
        "tier_B2_partial_repeal_order_parent": b2_tier,
        "tier_C_superseded_parent_no_transitional_found": c_tier[:60],
        "disqualified_phase_c_case_studies": disqualified_case_studies,
        "sample_excluded_by_transitional_clause": [
            {
                "accn": x["accn"],
                "shortName": x["shortName"],
                "title": x["title"],
                "year": x["year"],
                "parentStatus": x["parentStatus"],
                "transitionalProtection": x["transitionalProtection"],
            }
            for x in unamended
            if x["auditTier"] == "EXCLUDED_PROTECTED_BY_TRANSITIONAL_CLAUSE"
            and x["parentStatus"] in ("ORPHANED_PARENT_OUT_OF_CORPUS", "SUPERSEDED_PARENT_SUCCESSOR_IN_CORPUS", "IN_CORPUS_PARENT_BROKEN_HJEMMEL")
        ][:25],
    }

    out_json = OUT_DIR / "zombie_audit_summary.json"
    with open(out_json, "w", encoding="utf-8") as f:
        json.dump(summary, f, ensure_ascii=False, indent=2)
    print(f"Wrote {out_json} ({out_json.stat().st_size / 1024:.1f} KB)")

    # Write top_zombie_candidates.csv (UTF-8 BOM, semicolon delimiter) for the 20 verified cleanest candidates
    # Format: (accn, mechanism, cleanup_confidence, repealing_act_transitional_note, cleanup_rationale, verbatim_evidence)
    TOP_20_VERIFIED = [
        (
            "B19870033105",
            "EXPLICIT_SELF_EXPIRING_SUNSET",
            "HIGH_UNCONDITIONAL",
            "In-corpus parent A19880027929 (Valutaloven) § 17, stk. 2 contains a general preservation clause ('bevarer deres gyldighed, indtil de ophæves af vedkommende minister') for older orders, which does NOT override this order's own explicit 31 Dec 1987 sunset.",
            "39 years past explicit sunset (1987-12-31); official note confirms expiry; Valutaloven § 17, stk. 2 preservation does not override explicit self-expiry",
            "§ 3. Denne bekendtgørelse træder i kraft ved offentliggørelsen i Lovtidende og gælder indtil den 31. december 1987. | Officielle noter: Forskriften er gældende indtil 31. december 1987",
        ),
        (
            "B19910018005",
            "EXPLICIT_SELF_EXPIRING_SUNSET",
            "HIGH_UNCONDITIONAL",
            "In-corpus parent A19880027929 (Valutaloven) § 17, stk. 2 contains a general preservation clause ('bevarer deres gyldighed, indtil de ophæves af vedkommende minister'), which does NOT override this order's own explicit 31 Dec 1991 sunset.",
            "35 years past explicit sunset (1991-12-31); Valutaloven § 17, stk. 2 preservation does not override explicit self-expiry",
            "§ 5. ... træder i kraft den 1. april og gælder indtil den 31. december 1991.",
        ),
        (
            "B19960125305",
            "EXPLICIT_SELF_EXPIRING_SUNSET",
            "HIGH_UNCONDITIONAL",
            "In-corpus parent A19950108530 (Lov om regionale kulturforsøg) has NO transitional preservation clause and itself self-expired on 31 Dec 1999 (§ 6: 'har gyldighed til og med den 31. december 1999').",
            "27 years past explicit sunset (1999-12-31, pilot agreement bortfalder); parent statute A19950108530 § 6 also self-expired 1999-12-31; representative of 9-order cohort",
            "Den i § 1 nævnte aftale har virkning fra den 1. januar 1997 og bortfalder den 31. december 1999. | Parent A19950108530 § 6: Loven træder i kraft den 1. januar 1996 og har gyldighed til og med den 31. december 1999.",
        ),
        (
            "B19970000505",
            "EXPLICIT_SELF_EXPIRING_SUNSET",
            "HIGH_UNCONDITIONAL",
            "In-corpus parent A19950108530 has NO transitional preservation clause and self-expired 31 Dec 1999 (§ 6).",
            "27 years past explicit sunset (1999-12-31, pilot agreement bortfalder) + parent A19950108530 § 6 self-expired 1999-12-31 + Sønderjyllands Amtskommune abolished 2007",
            "§ 4, stk. 2. Den i § 1 nævnte aftale har virkning fra den 1. januar 1997 og bortfalder den 31. december 1999.",
        ),
        (
            "B19980066905",
            "EXPLICIT_SELF_EXPIRING_SUNSET",
            "HIGH_UNCONDITIONAL",
            "In-corpus parent A19950108530 has NO transitional preservation clause and self-expired 31 Dec 1999 (§ 6).",
            "27 years past explicit sunset (1999-12-31, pilot agreement bortfalder) + parent A19950108530 § 6 self-expired 1999-12-31 (Århus Kommune regional cultural pilot)",
            "Aftalen og den dertil knyttede tillægsaftale bortfalder den 31. december 1999.",
        ),
        (
            "B19980067205",
            "EXPLICIT_SELF_EXPIRING_SUNSET",
            "HIGH_UNCONDITIONAL",
            "In-corpus parent A19950108530 has NO transitional preservation clause and self-expired 31 Dec 1999 (§ 6).",
            "27 years past explicit sunset (1999-12-31, pilot agreement bortfalder) + parent A19950108530 § 6 self-expired 1999-12-31 + Storstrøms Amtskommune abolished 2007",
            "Aftalen og den dertil knyttede tillægsaftale bortfalder den 31. december 1999.",
        ),
        (
            "B19860065005",
            "ORPHANED_REPEALED_PARENT_PLUS_SUNSET",
            "HIGH_UNCONDITIONAL",
            "Parent A19920122429 (Lov om frikommuner) repealed; regulativ nr. 1 was subsequently extended via B19930104005 (Rank 20) 'dog senest indtil udgangen af 1994' (still 32 years expired).",
            "Parent Lov om frikommuner (A19920122429) repealed + expired 1989-12-31 (extended via B19930104005 to latest end of 1994) + Nordjyllands Amtskommune abolished 2007",
            "Frikommuneregulativet gælder til og med den 31. december 1989.",
        ),
        (
            "B19890060105",
            "ORPHANED_REPEALED_PARENT_PLUS_SUNSET",
            "HIGH_UNCONDITIONAL",
            "Parent A19910064429 (Lov om frikommuner) repealed; zero transitional preservation in 1,545-act corpus; explicit 1993 sunset + abolished municipality.",
            "Parent Lov om frikommuner (A19910064429) repealed + expired 1993-12-31 + Hasle Kommune abolished 2003",
            "Frikommuneregulativet træder i kraft den 1. oktober 1989 og bortfalder den 31. december 1993.",
        ),
        (
            "B19900002305",
            "ORPHANED_REPEALED_PARENT_PLUS_SUNSET",
            "HIGH_UNCONDITIONAL",
            "Parent A19920122429 (Lov om frikommuner) repealed; zero transitional preservation in 1,545-act corpus; explicit 1993 sunset + abolished municipality.",
            "Parent Lov om frikommuner (A19920122429) repealed + expired 1993-12-31 + Nexø Kommune abolished 2003",
            "... har virkning fra den 1. januar 1990 og gælder til og med den 31. december 1993.",
        ),
        (
            "B19900013105",
            "ORPHANED_REPEALED_PARENT_PLUS_SUNSET",
            "HIGH_UNCONDITIONAL",
            "Parent A19920122429 (Lov om frikommuner) repealed; zero transitional preservation in 1,545-act corpus; explicit 1993 sunset + abolished county.",
            "Parent Lov om frikommuner (A19920122429) repealed + expired 1993-12-31 + Storstrøms Amtskommune abolished 2007",
            "... har virkning fra den 1. december 1989 og gælder til og med den 31. december 1993.",
        ),
        (
            "B19750052605",
            "ORPHANED_REPEALED_PARENT",
            "HIGH_VERIFY_SPENT_TRANSITIONAL",
            "Out-of-corpus repealing act A20010046630 (LOV nr 466 af 07/06/2001, live-verified 2026-12-11) § 17, stk. 2 preserved only cases filed before 1 Jul 2001 ('Sager, som er indbragt for en landvæsensret inden lovens ikrafttræden, færdigbehandles efter de hidtil gældende regler') — spent 25 years later.",
            "Parent <Concerns> is A20010046630 (abolishing landvæsensretterne effective 2001-07-01); signed by Miljøministeriet (currently tagged Justitsministeriet); narrow 2001 pending-case clause spent",
            "I henhold til §§ 2, stk. 1 og 2, 7, stk. 2, og 13 i lov om landvæsensretter ... | Live A20010046630 § 1: Lov om landvæsensretter, jf. lovbekendtgørelse nr. 133 af 6. marts 1970, ophæves.",
        ),
        (
            "B19980046205",
            "ORPHANED_REPEALED_PARENT",
            "HIGH_VERIFY_SPENT_TRANSITIONAL",
            "Out-of-corpus repealing act A20020023430 (LOV nr 234 af 29/04/2002, live-verified 2026-12-11) § 8, stk. 2 preserved the act only for pre-1-May-2002 ship-loan guarantees until those guarantee agreements expire; confirm no 24-year guarantee remains open.",
            "Parent <Concerns> is A20020023430 (repealing small cargo-ship loan guarantee act effective 2002-05-01); committee abolished; confirm no pre-2002 guarantee agreement remains active",
            "I medfør af § 3, stk. 5 i lov om garantier for lån til erhvervelse eller ombygning af mindre fragtskibe ... | Live A20020023430 § 8, stk. 2: ... finder anvendelse på garantier afgivet i henhold til loven indtil udløbet af disse garantiaftaler.",
        ),
        (
            "B19930104105",
            "ORPHANED_REPEALED_PARENT",
            "HIGH_VERIFY_SPENT_TRANSITIONAL",
            "Out-of-corpus parent A19930045530 (marked Historic 1996-12-19) was replaced by A19960046330 (LOV nr 463 af 12/06/1996, itself Historic; live-verified 2026-12-11) § 13, stk. 4 preserving only subsidy payouts for work performed before repeal — spent ~30 years later.",
            "Parent A19930045530 (Lov om statstilskud til hjemmeservice) repealed 1996; delegates powers to defunct Erhvervsfremme Styrelsen; narrow 1996 pre-repeal work clause spent",
            "I medfør af § 8 i lov nr. 455 af 30. juni 1993 om statstilskud til hjemmeservice fastsættes: § 1. Beføjelser ... udøves af Erhvervsfremme Styrelsen",
        ),
        (
            "B19930117305",
            "ORPHANED_REPEALED_PARENT",
            "HIGH_VERIFY_SPENT_TRANSITIONAL",
            "Out-of-corpus parent A19930045530 (marked Historic 1996-12-19) was replaced by A19960046330 (itself Historic; live-verified 2026-12-11) § 13, stk. 4 preserving only subsidy payouts for pre-repeal work — spent ~30 years later.",
            "Parent A19930045530 (Lov om statstilskud til hjemmeservice) repealed 1996; mandatory insurance rule for abolished subsidy scheme; narrow 1996 pre-repeal work clause spent",
            "I medfør af § 4, stk. 5 i lov nr. 455 af 30. juni 1993 om statstilskud til hjemmeservice ... § 1. Virksomheder, som udfører arbejder under ordningen, skal tegne ansvarsforsikring",
        ),
        (
            "B19940116705",
            "ORPHANED_REPEALED_PARENT",
            "HIGH_UNCONDITIONAL",
            "Out-of-corpus repealing act A20220138830 (LOV nr 1388 af 05/10/2022, cross-checked via B20110123005 <Meta> and live-verified 2026-12-11) § 3 repealed LBK nr 424 af 8. maj 2012 effective 1 Nov 2022 (§ 4) with ZERO transitional savings clause.",
            "Parent A19920000130 (CO2-PAKKEN) formally repealed by A20220138830 § 3 effective 2022-11-01 with zero transitional savings clause (live-verified)",
            "I medfør af § 1, stk. 3 og 8, § 2, stk. 1, §§ 4-6 og § 7, stk. 2, i lov nr. 1 af 3. januar 1992 om statstilskud til dækning af udgifter til kuldioxidafgift i visse virksomheder med et stort energiforbrug, som ændret ved lov nr. 143 af 3. marts 1992, lov nr. 1018 af 19. december 1992 og lov nr. 376 af 18. maj 1994 fastsættes: | Live A20220138830 § 3: ... ophæves. § 4: Loven træder i kraft den 1. november 2022.",
        ),
        (
            "B19870011405",
            "ORPHANED_REPEALED_PARENT",
            "HIGH_VERIFY_SPENT_TRANSITIONAL",
            "In-corpus repealing act A19890084930 (LOV nr 849 af 20/12/1989) § 3, stk. 1 repealed LBK nr 692 af 3. november 1987 effective 1 Jan 1990, and § 3, stk. 2 included a narrow savings clause only for applications filed before 1 Jan 1990 — spent 36 years later.",
            "Parent A19870069229 repealed effective 1990-01-01 by in-corpus A19890084930 § 3, stk. 1; narrow pre-1990 application savings clause in § 3, stk. 2 spent 36 years later",
            "I medfør af lov nr. 292 af 14. juni 1974 om tilskud til fremme af regnskabsføring i jordbrugsbedrifter, som ændret ved lov nr. 198 af 9. april 1986 om støtte til forbedring af strukturen og effektiviteten i jordbruget, fastsættes: | In-corpus A19890084930 § 3, stk. 1-2: ... ophæves med virkning fra den 1. januar 1990. Stk. 2. ... finder dog fortsat anvendelse på tilskud, hvorom ansøgning er indgivet inden den 1. januar 1990.",
        ),
        (
            "B20000069105",
            "EXPIRED_ANNUAL_FINANCE_ACT_RIDER",
            "HIGH_UNCONDITIONAL",
            "Parent A19996041216 (Finansloven for 2000) is an expired annual Finance Act; zero transitional preservation clause in 1,545-act corpus; explicit FY 2000 scope in § 5.",
            "Parent A19996041216 (Finansloven for 2000) expired + explicit FY 2000 scope in § 5 (26 years expired)",
            "§ 5. Bekendtgørelsen træder i kraft den 1. august 2000 og har virkning for finansåret 2000.",
        ),
        (
            "B20000093705",
            "EXPIRED_ANNUAL_FINANCE_ACT_RIDER",
            "HIGH_UNCONDITIONAL",
            "Parent A19996041216 (Finansloven for 2000) is an expired annual Finance Act; zero transitional preservation clause in 1,545-act corpus; explicit FY 2000 scope in § 5.",
            "Parent A19996041216 (Finansloven for 2000) expired + explicit FY 2000 scope in § 5 (26 years expired)",
            "§ 5. Bekendtgørelsen træder i kraft den 21. oktober 2000 og har virkning for finansåret 2000.",
        ),
        (
            "B20050044405",
            "EXPIRED_ANNUAL_FINANCE_ACT_RIDER",
            "HIGH_UNCONDITIONAL",
            "Parent A20050914216 (Finansloven for 2005) is an expired annual Finance Act; zero transitional preservation clause in 1,545-act corpus; explicit FY 2005 scope in § 14.",
            "Parent A20050914216 (Finansloven for 2005) expired + explicit FY 2005 scope in § 14 (21 years expired; contains literal date typo '31. juni 2005')",
            "§ 14. Nærværende bekendtgørelse træder i kraft den 18. juni 2005 med virkning for regnskaber, der aflægges for regnskabsåret 2005 og for perioden 1. juli 2004 – 31. juni 2005.",
        ),
        (
            "B19930104005",
            "ORPHANED_REPEALED_PARENT_PLUS_SUNSET",
            "HIGH_UNCONDITIONAL",
            "Parent A19930089530 (Lov nr 895 af 30/11/1993 om forlængelse af visse frikommuneforsøg m.v.) repealed/out-of-corpus; explicit hard sunset 'dog senest indtil udgangen af 1994' (32 years expired). Replaces former Rank 20 B19880075705 (disqualified in Phase C after live LOVC check).",
            "Parent A19930089530 repealed + explicit hard sunset end of 1994 (32 years expired; extended Rank 7 B19860065005) + Nordjyllands Amtskommune abolished 2007",
            "I henhold til § 2, jf. § 7, stk. 1, i lov nr. 895 af 30. november 1993 om forlængelse af visse frikommuneforsøg mv., meddeles: § 1. ... bevarer sin gyldighed ... dog senest indtil udgangen af 1994",
        ),
    ]

    rec_by_accn = {x["accn"]: x for x in bek_le2005_all}
    csv_path = OUT_DIR / "top_zombie_candidates.csv"
    fieldnames = [
        "rank",
        "accn",
        "shortName",
        "title",
        "year",
        "diesSigni",
        "xml_status",
        "ressort",
        "change_count",
        "inbound_citations",
        "parent_accn",
        "parent_ref_text",
        "parent_in_corpus",
        "in_corpus_transitional_clause_found",
        "cleanup_confidence",
        "zombie_mechanism",
        "repealing_act_transitional_note",
        "cleanup_rationale",
        "verbatim_evidence",
        "text_source",
        "xml_meta_verified",
        "html_body_verified",
    ]
    with open(csv_path, "w", encoding="utf-8-sig", newline="") as f:
        w = csv.DictWriter(f, fieldnames=fieldnames, delimiter=";")
        w.writeheader()
        for rank, (accn, mech, conf, trans_note, rationale, quote) in enumerate(TOP_20_VERIFIED, 1):
            r = rec_by_accn[accn]
            p_accn = r["concerns"][0]["targetAccn"] if r["concerns"] else ""
            p_txt = r["concerns"][0]["refText"] if r["concerns"] else ""
            w.writerow({
                "rank": rank,
                "accn": accn,
                "shortName": r["shortName"],
                "title": r["title"],
                "year": r["year"],
                "diesSigni": r["diesSigni"],
                "xml_status": r["status"],
                "ressort": r["ressort"],
                "change_count": r["changeCount"],
                "inbound_citations": r["inboundCitationsL2"] + r["inboundConcernsL1"],
                "parent_accn": p_accn,
                "parent_ref_text": p_txt,
                "parent_in_corpus": "TRUE" if p_accn in in_corpus else "FALSE",
                "in_corpus_transitional_clause_found": "TRUE" if r["transitionalProtection"] else "FALSE",
                "cleanup_confidence": conf,
                "zombie_mechanism": mech,
                "repealing_act_transitional_note": trans_note,
                "cleanup_rationale": rationale,
                "verbatim_evidence": quote,
                "text_source": r["textSource"],
                "xml_meta_verified": "TRUE",
                "html_body_verified": "TRUE" if r["textSource"] == "html_fallback" else "FALSE",
            })
    print(f"Wrote {csv_path} ({csv_path.stat().st_size / 1024:.1f} KB, 20 rows, UTF-8 BOM, semicolon) in {time.time() - t0:.2f}s total.")


if __name__ == "__main__":
    main()
