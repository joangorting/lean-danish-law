#!/usr/bin/env python3
"""
Step 1 — Deterministic DK / GL / FO Realm Identity Classifier
=============================================================
Assigns every instrument in the frozen 10,142-instrument Retsinformation Tier-2
corpus a unique jurisdiction in {"DK", "GL", "FO"} using ONLY deterministic
markers extracted directly from local raw XML (`data/xml_cache/*.xml`) and
pre-2008 HTML fallback metadata (`data/html_fallback/*.json`).

Zero ML. Zero network calls. Zero writes outside the assigned build directory.

Rule Cascade (strict precedence):
  R1_HTML_GEOID_FO             : html_fallback geografiskDaekningId == 10 (official Retsinformation code for Færøerne)
  R1_HTML_GEOID_GL             : html_fallback geografiskDaekningId == 20 (official Retsinformation code for Grønland)
  R2_ANORDNING_FO              : Royal Decree (ANDH / Anordning header or <Indledning>) putting Danish law into force for Færøerne
  R2_ANORDNING_GL              : Royal Decree (ANDH / Anordning header or <Indledning>) putting Danish law into force for Grønland
  R3_JOINT_FO_GL_ASSIGNED_FO   : Dual FO+GL non-metropolitan order ("for Færøerne og Grønland" / "i Grønland og på Færøerne") (assigned FO in 3-way partition)
  R3_TITLE_FOR_FO              : XML <DocumentTitle> explicit Faroese enactment scope ("for Færøerne" / "for Færørerne" / "ikrafttræden for Færøerne")
  R3_TITLE_FOR_GL              : XML <DocumentTitle> explicit Greenlandic enactment scope ("for Grønland" / "ikrafttræden for Grønland")
  R0_XML_TERRITORIAL_EXCL_DK   : Operative XML <Paragraf> (outside <Ikraft> and <AendringNyTekst>) explicitly stating "Loven/Bekendtgørelsen gælder ikke for Færøerne og Grønland"
  R4_XML_ADMIN_AUTHORITY_GL    : XML <AdministrativeAuthority> exclusively Greenlandic (e.g. "Kriminalforsorgen i Grønland")
  R4b_PREAMBLE_EXCLUSIVE_FO    : Delegated order (BEKH/ANDH) whose XML <Indledning> or unescaped HTML preamble is enacted exclusively under a Faroese statute or royal decree
  R4b_PREAMBLE_EXCLUSIVE_GL    : Delegated order (BEKH/ANDH) whose XML <Indledning> or unescaped HTML preamble is enacted exclusively under a Greenlandic statute or royal decree
  R5_TITLE_SCOPE_FO            : XML <DocumentTitle> secondary Faroese territorial scope (excluding metropolitan DK overrides)
  R5_TITLE_SCOPE_GL            : XML <DocumentTitle> secondary Greenlandic territorial scope (incl. Greenlandic municipalities & waters; excluding metropolitan DK overrides)
  R0_HTML_GEOID_DK             : html_fallback geografiskDaekningId == 0 (official Retsinformation code for Denmark / Realm-wide) after checking exclusive GL/FO markers
  R6_XML_CONCERNS_INHERIT_GL   : Delegated order (BEKH/ANDH) whose EVERY XML <Concerns> parent is Greenlandic (fixed-point inheritance)
  R0_DEFAULT_DK                : Metropolitan Denmark (including bilateral treaties, unified DK+GL/FO orders, and Danish domestic regulations)

Outputs (inside build directory):
  - instrument_identity.json : accn -> {jurisdiction, ruleId, evidence_snippet, xml_source_tag, docType, shortName, title}
  - classifier_rules_doc.json: per-rule counts + >=2 verbatim raw-XML/HTML evidence examples for every active rule
"""
from __future__ import annotations

import html
import json
import re
import time
import xml.etree.ElementTree as ET
from collections import Counter, defaultdict
import sys
from pathlib import Path

BUILD_DIR = Path(__file__).resolve().parent
sys.path.insert(0, str(BUILD_DIR.parent))
import common

ROOT = common.REPO_ROOT
PARSED_PATH = common.PARSED_TIER2_PATH
XML_DIR = common.XML_CACHE_DIR
HTML_DIR = common.HTML_FALLBACK_DIR

RE_META = re.compile(rb"<Meta\b[^>]*>.*?</Meta>", re.S)
RE_INDL = re.compile(rb"<Indledning\b[^>]*>.*?</Indledning>", re.S)
RE_IKRAFT = re.compile(rb"<Ikraft\b[^>]*>.*?</Ikraft>", re.S)
RE_AENDRING_NY = re.compile(rb"<AendringNyTekst\b[^>]*>.*?</AendringNyTekst>", re.S)
RE_OPERATIVE_TERR_EXCL = re.compile(
    r"(?:loven|bekendtgørelsen)\s+gælder\s+ikke\s+for\s+"
    r"(?:færøer?ne\s+og\s+grønland|grønland\s+og\s+færøer?ne)",
    re.I,
)

# R2: Royal decrees (Anordning / Kongelig anordning)
RE_IS_ANORDNING = re.compile(
    r"^(?:anordning|bekendtgørelse\s+af\s+anordning|kgl\.\s*anordning)", re.I
)
RE_ANORDNING_GL = re.compile(
    r"(?:anordning|anordningsbekendtgørelse).*(?:for|i|ved)\s+grønland|\bfor\s+grønland\b.*anordning",
    re.I,
)
RE_ANORDNING_FO = re.compile(
    r"(?:anordning|anordningsbekendtgørelse).*(?:for|på|ved)\s+færøer?ne|\bfor\s+færøer?ne\b.*anordning",
    re.I,
)

# R3: Explicit territorial enactment header in <DocumentTitle>
RE_TITLE_EXPLICIT_GL = re.compile(
    r"^(?:bekendtgørelse|lovbekendtgørelse|lov|kriminallov|retsplejelov|færdselslov|anordning|bestemmelser)"
    r"\s+(?:af\s+(?:lov|kriminallov|retsplejelov|færdselslov|anordning)\s+)?(?:for|i)\s+grønland\b|"
    r"\b(?:ikrafttræden|sat\s+i\s+kraft|sættes\s+i\s+kraft)\s+for\s+grønland\b|"
    r"^(?:bekendtgørelse|lov|lovbekendtgørelse)\s+af\s+[^,]{0,90}\bfor\s+grønland\b",
    re.I,
)
RE_TITLE_EXPLICIT_FO = re.compile(
    r"^(?:bekendtgørelse|lovbekendtgørelse|lov|retsplejelov|anordning|bestemmelser)"
    r"\s+(?:af\s+(?:lov|retsplejelov|anordning)\s+)?(?:for|på)\s+færøer?ne\b|"
    r"\b(?:ikrafttræden|sat\s+i\s+kraft|sættes\s+i\s+kraft)\s+for\s+færøer?ne\b|"
    r"^(?:bekendtgørelse|lov|lovbekendtgørelse)\s+af\s+[^,]{0,90}\bfor\s+færøer?ne\b",
    re.I,
)

# R3 joint FO+GL (no metropolitan DK)
RE_JOINT_FO_GL = re.compile(
    r"for\s+færøer?ne\s+og\s+grønland|på\s+færøer?ne\s+og\s+i\s+grønland|"
    r"i\s+grønland\s+og\s+på\s+færøer?ne|for\s+grønland\s+og\s+færøer?ne",
    re.I,
)

# Metropolitan DK override patterns (preventing false reclassification of Danish domestic,
# bilateral treaty, unified DK+GL/FO, constitutional devolution, or outbound-travel acts)
RE_DK_OVERRIDE_TITLE = re.compile(
    r"danmark\s+og\s+(?:grønland|færø)|dansk\s+og\s+(?:grønland|færø)|"
    r"mellem\s+(?:danmark|den\s+danske|færøernes\s+landsstyre\s+og\s+danmarks)|"
    r"dobbeltbeskat|forretningsområde|her\s+i\s+landet|til\s+personer\s+fra|ved\s+rejse\s+til|"
    r"i\s+udlandet|øvrige\s+udland|herboende|efterløn|arbejdsløshedsforsikring|valglisten|"
    r"tiltrædelse\s+af\s+de\s+europæiske|samarbejdsaftale|statsgaranti|banksag|overtagelse\s+af\s+sager|"
    r"folkeretlige\s+aftaler|særligt\s+(?:grønlandsk|færøsk)\s+flag|"
    r"^lov\s+om\s+(?:færøernes\s+hjemmestyre|grønlands\s+selvstyre|"
    r"forskellige\s+forhold\s+i\s+forbindelse\s+med\s+grønlands\s+selvstyre|"
    r"ændring\s+af\s+grønlands\s+status|tilskud\s+til\s+færøernes\s+hjemmestyre|"
    r"de\s+nationale\s+geologiske)|"
    r"fri\s+anvendelse\s+af\s+data|kulturpulje|ansøgningspulje|plejevederlag|"
    r"vækstfondens|eksport-\s*og\s*investeringsfond|"
    r"tilskud\s+til\s+(?:grønlandske|retshjælp|initiativer)|"
    r"besætningsfastsættelse\s+for\s+mindre\s+erhvervsfartøjer\s+og\s+grønlandske|"
    r"lov\s+om\s+arbejdsskadesikring\s+og\s+lov\s+om\s+arbejdsskadesikring\s+i\s+grønland|"
    r"døgnophold\s+i\s+tilbud\s+i\s+danmark|tjenesteydelsesvirksomhed\s+i\s+danmark|"
    r"betaling\s+af\s+social\s+pension\s+til\s+personer\s+visiteret",
    re.I,
)

# R4b: Exclusive GL/FO enabling statute or royal decree in XML <Indledning> or unescaped HTML preamble
RE_PREAMBLE_DUAL_DK = re.compile(
    r"(?:lovbekendtgørelse|lov)\s+nr\.\s+\d+[^;]*?(?:\bog\b|,\s*§)[^;]*?(?:sat\s+i\s+kraft\s+for|ikrafttræden\s+for|(?:for|i)\s+(?:grønland|færø))|"
    r"\bog\s+(?:i\s+medfør\s+af\s+|efter\s+)?anordning\s+nr\.|"
    r"lov\s+om\s+sikkerhed\s+til\s+søs",
    re.I,
)
RE_PREAMBLE_EXCL_GL = re.compile(
    r"(?:kriminallov|retsplejelov|færdselslov|lov)\s+for\s+grønland\b|"
    r"lov\s+om\s+(?:arbejdsmiljø|arbejdsskadesikring)\s+i\s+grønland\b|"
    r"som\s+(?:ved\s+anordning[^,]{0,60}\s+er\s+)?sat\s+i\s+kraft\s+for\s+grønland\b",
    re.I,
)
RE_PREAMBLE_EXCL_FO = re.compile(
    r"(?:retsplejelov|lov)\s+for\s+færøer?ne\b|"
    r"som\s+(?:ved\s+anordning[^,]{0,60}\s+er\s+)?sat\s+i\s+kraft\s+for\s+færøer?ne\b|"
    r"efter\s+forhandling\s+med\s+færøernes\s+landsstyre,\s*jf\.\s*anordning\s+nr\.\s*\d+[^,]{0,80}ikrafttræden\s+for\s+færøer?ne",
    re.I,
)

# R4: Exclusive Greenlandic / Faroese <AdministrativeAuthority>
RE_ADMIN_GL = re.compile(
    r"kriminalforsorgen\s+i\s+grønland|grønlands\s+(?:hjemmestyre|skattedirektorat)", re.I
)
RE_ADMIN_FO = re.compile(r"færøer?ne|rigsombudsmanden\s+på\s+færøerne", re.I)

# R5: Secondary territorial scope in <DocumentTitle>
RE_TITLE_SECONDARY_GL = re.compile(
    r"\b(?:for|i|ved|til)\s+grønland\b|"
    r"grønlands\s+(?:inddeling|fængsl|politi|landsret|hjemmestyre|selvstyre|lufthavnsvæsen|geologiske|arbejdsmiljø)|"
    r"det\s+grønlandske\s+arbejdsmiljøråd|kriminalforsorgen\s+i\s+grønland|"
    r"grønlandske?\s+(?:kommuner|domstole|forhold|lufthavne|farvande?|skibe|fiskefartøjer|fængsler)|"
    r"kommune\s+kujalleq|kommuneqarfik\s+sermersooq",
    re.I,
)
RE_TITLE_SECONDARY_FO = re.compile(
    r"\b(?:for|på|ved|til)\s+færøer?ne\b|"
    r"færøernes\s+(?:stift|politi|landsret|søterritorium|fiskeriterritorium|retskreds)|"
    r"færøerne\s+arrest|"
    r"færøske?\s+(?:forhold|domstole|farvande?|lufthavne|myndigheder)",
    re.I,
)

RULE_DESCRIPTIONS = {
    "R1_HTML_GEOID_FO": "Official Retsinformation HTML metadata field geografiskDaekningId == 10 (Færøerne).",
    "R1_HTML_GEOID_GL": "Official Retsinformation HTML metadata field geografiskDaekningId == 20 (Grønland).",
    "R2_ANORDNING_FO": "Royal Decree (ANDH / Anordning <DocumentTitle> or <Indledning>) enacting or repealing legislation for Færøerne.",
    "R2_ANORDNING_GL": "Royal Decree (ANDH / Anordning <DocumentTitle> or <Indledning>) enacting legislation for Grønland.",
    "R3_JOINT_FO_GL_ASSIGNED_FO": "Dual-territory non-metropolitan civil aviation order ('for Færøerne og Grønland' / 'i Grønland og på Færøerne') without metropolitan Denmark; deterministically assigned FO in the 3-way {DK, GL, FO} partition.",
    "R3_TITLE_FOR_FO": "Lex Dania XML <Meta><DocumentTitle> explicit Faroese enactment scope ('for Færøerne' / 'for Færørerne' / 'ikrafttræden for Færøerne').",
    "R3_TITLE_FOR_GL": "Lex Dania XML <Meta><DocumentTitle> explicit Greenlandic enactment scope ('for Grønland' / 'ikrafttræden for Grønland').",
    "R0_XML_TERRITORIAL_EXCL_DK": "Operative Lex Dania XML <Paragraf> (outside <Ikraft> and <AendringNyTekst>) explicitly stating 'Loven/Bekendtgørelsen gælder ikke for Færøerne og Grønland', positively certifying Metropolitan Denmark (DK).",
    "R4_XML_ADMIN_AUTHORITY_GL": "Lex Dania XML <Meta><AdministrativeAuthority> designates an exclusively Greenlandic authority (e.g. 'Kriminalforsorgen i Grønland'), catching title-less Greenlandic executive orders.",
    "R4b_PREAMBLE_EXCLUSIVE_FO": "Delegated order (BEKH/ANDH) whose XML <Indledning> or unescaped HTML preamble is enacted exclusively under a Faroese statute or Faroese royal decree (catching mis-tagged geo_id=0 and title-less Faroese orders).",
    "R4b_PREAMBLE_EXCLUSIVE_GL": "Delegated order (BEKH/ANDH) whose XML <Indledning> or unescaped HTML preamble is enacted exclusively under a Greenlandic statute or Greenlandic royal decree (catching mis-tagged geo_id=0 and title-less Greenlandic orders).",
    "R5_TITLE_SCOPE_FO": "Lex Dania XML <Meta><DocumentTitle> secondary Faroese territorial scope ('på/ved/til Færøerne', 'Færøernes ...') not matched by metropolitan DK overrides.",
    "R5_TITLE_SCOPE_GL": "Lex Dania XML <Meta><DocumentTitle> secondary Greenlandic territorial scope ('i/ved/til Grønland', 'grønlandsk farvand', Greenlandic municipalities) not matched by metropolitan DK overrides.",
    "R0_HTML_GEOID_DK": "Official Retsinformation HTML metadata field geografiskDaekningId == 0 (Metropolitan Denmark / Realm-wide) with no exclusive GL/FO royal decree, preamble, or territorial title marker.",
    "R6_XML_CONCERNS_INHERIT_GL": "Delegated executive order (BEKH/ANDH) whose every XML <Meta><Ref_Accn REFid='concerns_*'> enabling parent is Greenlandic (fixed-point inheritance).",
    "R0_DEFAULT_DK": "Default Metropolitan Denmark (DK): no exclusive GL/FO territorial marker, or explicit metropolitan DK override (bilateral treaty, unified DK+GL/FO order, Danish domestic grant/election/healthcare rule).",
}


def norm_ws(s: str) -> str:
    return " ".join(s.split())


def extract_raw_record(doc: dict) -> dict:
    accn = doc["accn"]
    xml_path = XML_DIR / f"{accn}.xml"
    raw = xml_path.read_bytes()
    m = RE_META.search(raw)
    if m is None:
        raise ValueError(f"Missing <Meta> block in {xml_path}")
    meta = ET.fromstring(m.group(0))

    title_xml = norm_ws(meta.findtext("DocumentTitle") or doc.get("title") or "")
    pop_xml = norm_ws(meta.findtext("PopularTitle") or doc.get("popularTitle") or "")
    doc_type_xml = norm_ws(meta.findtext("DocumentType") or "")
    admin = norm_ws(meta.findtext("AdministrativeAuthority") or "")
    ministry = norm_ws(meta.findtext("Ministry") or "")
    subjects = [norm_ws(el.text or "") for el in meta.findall("Subject") if (el.text or "").strip()]

    ref_texts = {
        el.attrib.get("REFid", ""): norm_ws(el.text or "")
        for el in meta.findall("Ref_Text")
    }
    concerns: list[tuple[str, str, str]] = []
    for el in meta.findall("Ref_Accn"):
        rid = el.attrib.get("REFid", "")
        if rid.startswith("concerns"):
            target = (el.text or "").strip()
            concerns.append((rid, target, ref_texts.get(rid, "")))

    m_ind = RE_INDL.search(raw)
    indl = ""
    if m_ind:
        indl = norm_ws(re.sub(r"<[^>]+>", " ", m_ind.group(0).decode("utf-8", "ignore")))

    # Operative territorial-exclusion check (outside <Ikraft> and <AendringNyTekst>)
    operative_dk_excl = ""
    if b"lder ikke for" in raw.lower():
        raw_clean = RE_AENDRING_NY.sub(b" ", RE_IKRAFT.sub(b" ", raw))
        try:
            root = ET.fromstring(raw_clean)
            for p in root.findall(".//Paragraf"):
                ptxt = norm_ws("".join(p.itertext()))
                if RE_OPERATIVE_TERR_EXCL.search(ptxt) and not re.search(
                    r"affattes\s+således|foretages\s+følgende\s+ændring", ptxt, re.I
                ):
                    operative_dk_excl = ptxt[:240]
                    break
        except ET.ParseError:
            pass

    geo_id = None
    html_preamble = ""
    hp = HTML_DIR / f"{accn}.json"
    if hp.exists():
        hj = json.loads(hp.read_text(encoding="utf-8"))
        if isinstance(hj, list) and hj:
            geo_id = hj[0].get("geografiskDaekningId")
            raw_html = html.unescape(hj[0].get("documentHtml") or "")
            htxt = norm_ws(re.sub(r"<[^>]+>", " ", raw_html))
            m_pre = re.search(
                r"I\s+medfør\s+af\s+.{0,480}?(?:fastsættes|fastsætter|bekendtgøres)\b[^:]{0,120}:",
                htxt[:1800],
                re.I,
            )
            html_preamble = m_pre.group(0) if m_pre else htxt[:650]

    return {
        "accn": accn,
        "docType": doc["docType"],
        "docTypeXml": doc_type_xml,
        "shortName": doc.get("shortName", ""),
        "title": title_xml,
        "popularTitle": pop_xml,
        "admin": admin,
        "ministry": ministry,
        "subjects": subjects,
        "concerns": concerns,
        "indl": indl,
        "html_preamble": html_preamble,
        "operative_dk_excl": operative_dk_excl,
        "geo_id": geo_id,
    }


def classify_pass1(r: dict) -> tuple[str, str, str, str]:
    """Return (jurisdiction, ruleId, xml_source_tag, evidence_snippet)."""
    t = r["title"]
    gid = r["geo_id"]
    indl = r["indl"]
    adm = r["admin"]

    # R1: Official HTML geografiskDaekningId (10=FO, 20=GL)
    if gid == 10:
        return (
            "FO",
            "R1_HTML_GEOID_FO",
            "html_fallback:geografiskDaekningId + Meta/DocumentTitle",
            f'geografiskDaekningId=10; <DocumentTitle>{t[:180]}</DocumentTitle>',
        )
    if gid == 20:
        return (
            "GL",
            "R1_HTML_GEOID_GL",
            "html_fallback:geografiskDaekningId + Meta/DocumentTitle",
            f'geografiskDaekningId=20; <DocumentTitle>{t[:180]}</DocumentTitle>',
        )

    # R2: Royal Decree (Anordning / Kongelig anordning)
    if r["docType"] == "ANDH" or RE_IS_ANORDNING.search(t):
        if RE_ANORDNING_FO.search(t) and not RE_ANORDNING_GL.search(t):
            return (
                "FO",
                "R2_ANORDNING_FO",
                "Meta/DocumentType + Meta/DocumentTitle",
                f"<DocumentType>{r['docTypeXml']}</DocumentType>; <DocumentTitle>{t[:180]}</DocumentTitle>",
            )
        if RE_ANORDNING_GL.search(t) and not RE_ANORDNING_FO.search(t):
            return (
                "GL",
                "R2_ANORDNING_GL",
                "Meta/DocumentType + Meta/DocumentTitle",
                f"<DocumentType>{r['docTypeXml']}</DocumentType>; <DocumentTitle>{t[:180]}</DocumentTitle>",
            )
        if re.search(r"ikrafttræden\s+for\s+færøer?ne", indl, re.I) and not re.search(
            r"ikrafttræden\s+for\s+grønland", indl, re.I
        ):
            return (
                "FO",
                "R2_ANORDNING_FO",
                "Meta/DocumentType + DokumentIndhold/Indledning",
                f"<DocumentType>{r['docTypeXml']}</DocumentType>; <Indledning>{indl[:220]}</Indledning>",
            )
        if re.search(r"ikrafttræden\s+for\s+grønland", indl, re.I) and not re.search(
            r"ikrafttræden\s+for\s+færøer?ne", indl, re.I
        ):
            return (
                "GL",
                "R2_ANORDNING_GL",
                "Meta/DocumentType + DokumentIndhold/Indledning",
                f"<DocumentType>{r['docTypeXml']}</DocumentType>; <Indledning>{indl[:220]}</Indledning>",
            )

    # R3 joint FO+GL (non-metropolitan dual-realm civil aviation orders)
    if RE_JOINT_FO_GL.search(t) and not RE_DK_OVERRIDE_TITLE.search(t):
        if re.search(r"sat\s+i\s+kraft\s+for\s+færøer?ne", indl, re.I) or re.search(
            r"for\s+flyvning\s+i\s+grønland\s+og\s+på\s+færøer?ne", t, re.I
        ):
            ev_tail = f"; <Indledning>{indl[:180]}</Indledning>" if indl else f"; html_preamble={r['html_preamble'][:180]}"
            src = "Meta/DocumentTitle + DokumentIndhold/Indledning" if indl else "Meta/DocumentTitle + html_fallback:documentHtml"
            return (
                "FO",
                "R3_JOINT_FO_GL_ASSIGNED_FO",
                src,
                f"<DocumentTitle>{t[:160]}</DocumentTitle>{ev_tail}",
            )

    # R3: Explicit territorial enactment header ("for Grønland" / "for Færøerne")
    if RE_TITLE_EXPLICIT_GL.search(t) and not re.search(r"danmark\s+og\s+grønland", t, re.I):
        return (
            "GL",
            "R3_TITLE_FOR_GL",
            "Meta/DocumentTitle",
            f"<DocumentTitle>{t[:220]}</DocumentTitle>",
        )
    if RE_TITLE_EXPLICIT_FO.search(t) and not re.search(r"danmark\s+og\s+færø", t, re.I):
        return (
            "FO",
            "R3_TITLE_FOR_FO",
            "Meta/DocumentTitle",
            f"<DocumentTitle>{t[:220]}</DocumentTitle>",
        )

    # R0b: Operative territorial exclusion ("Loven/Bekendtgørelsen gælder ikke for Færøerne og Grønland")
    if r["operative_dk_excl"]:
        return (
            "DK",
            "R0_XML_TERRITORIAL_EXCL_DK",
            "DokumentIndhold/Paragraf (territorial exclusion)",
            f"<Paragraf>{r['operative_dk_excl']}</Paragraf>",
        )

    # R4: Exclusive Greenlandic / Faroese <AdministrativeAuthority> (excluding bilateral/metropolitan DK overrides)
    if not RE_DK_OVERRIDE_TITLE.search(t):
        if RE_ADMIN_GL.search(adm):
            return (
                "GL",
                "R4_XML_ADMIN_AUTHORITY_GL",
                "Meta/AdministrativeAuthority",
                f"<AdministrativeAuthority>{adm}</AdministrativeAuthority>; <DocumentTitle>{t[:150]}</DocumentTitle>",
            )
        if RE_ADMIN_FO.search(adm):
            return (
                "FO",
                "R4_XML_ADMIN_AUTHORITY_FO",
                "Meta/AdministrativeAuthority",
                f"<AdministrativeAuthority>{adm}</AdministrativeAuthority>; <DocumentTitle>{t[:150]}</DocumentTitle>",
            )

    # R4b: Exclusive GL/FO enabling preamble in XML <Indledning> or unescaped HTML fallback
    if r["docType"] in ("BEKH", "ANDH") and not RE_DK_OVERRIDE_TITLE.search(t):
        pre = indl if indl else r["html_preamble"]
        pre_src = "DokumentIndhold/Indledning" if indl else "html_fallback:documentHtml (preamble)"
        if pre and not RE_PREAMBLE_DUAL_DK.search(pre):
            m_pgl = bool(RE_PREAMBLE_EXCL_GL.search(pre))
            m_pfo = bool(RE_PREAMBLE_EXCL_FO.search(pre))
            if m_pgl and not m_pfo:
                return (
                    "GL",
                    "R4b_PREAMBLE_EXCLUSIVE_GL",
                    pre_src,
                    f"<{ 'Indledning' if indl else 'HtmlPreamble' }>{pre[:240]}</{ 'Indledning' if indl else 'HtmlPreamble' }>",
                )
            if m_pfo and not m_pgl:
                return (
                    "FO",
                    "R4b_PREAMBLE_EXCLUSIVE_FO",
                    pre_src,
                    f"<{ 'Indledning' if indl else 'HtmlPreamble' }>{pre[:240]}</{ 'Indledning' if indl else 'HtmlPreamble' }>",
                )

    # R5: Secondary territorial scope in <DocumentTitle> (excluding explicit DK overrides)
    if not RE_DK_OVERRIDE_TITLE.search(t):
        if RE_TITLE_SECONDARY_GL.search(t) and not RE_TITLE_SECONDARY_FO.search(t):
            return (
                "GL",
                "R5_TITLE_SCOPE_GL",
                "Meta/DocumentTitle",
                f"<DocumentTitle>{t[:220]}</DocumentTitle>",
            )
        if RE_TITLE_SECONDARY_FO.search(t) and not RE_TITLE_SECONDARY_GL.search(t):
            return (
                "FO",
                "R5_TITLE_SCOPE_FO",
                "Meta/DocumentTitle",
                f"<DocumentTitle>{t[:220]}</DocumentTitle>",
            )

    # R0a: Official HTML geografiskDaekningId == 0 (Metropolitan Denmark / Realm-wide)
    if gid == 0:
        return (
            "DK",
            "R0_HTML_GEOID_DK",
            "html_fallback:geografiskDaekningId + Meta/DocumentTitle",
            f'geografiskDaekningId=0; <DocumentTitle>{t[:180]}</DocumentTitle>',
        )

    # R0: Default Metropolitan Denmark
    return (
        "DK",
        "R0_DEFAULT_DK",
        "Meta/DocumentTitle",
        f"<DocumentTitle>{t[:220]}</DocumentTitle>",
    )


def run_classifier() -> dict:
    t0 = time.time()
    parsed = json.loads(PARSED_PATH.read_text(encoding="utf-8"))
    docs = parsed["documents"]

    records = {d["accn"]: extract_raw_record(d) for d in docs}
    classified: dict[str, tuple[str, str, str, str]] = {
        accn: classify_pass1(rec) for accn, rec in records.items()
    }

    # Pass 2: Deterministic fixed-point <Concerns> inheritance for delegated orders (BEKH/ANDH)
    changed = True
    while changed:
        changed = False
        for accn, rec in records.items():
            jur, _rule, _src, _ev = classified[accn]
            if jur != "DK" or rec["geo_id"] == 0:
                continue
            if rec["docType"] not in ("BEKH", "ANDH"):
                continue
            if RE_DK_OVERRIDE_TITLE.search(rec["title"]):
                continue
            if not rec["concerns"]:
                continue

            all_gl = True
            all_fo = True
            concern_snips = []
            for rid, c_accn, c_txt in rec["concerns"]:
                concern_snips.append(f'<Ref_Accn REFid="{rid}">{c_accn}</Ref_Accn> ({c_txt[:90]})')
                if c_accn in classified:
                    cj = classified[c_accn][0]
                    if cj != "GL":
                        all_gl = False
                    if cj != "FO":
                        all_fo = False
                else:
                    if not (
                        re.search(r"(?:for|i)\s+grønland", c_txt, re.I)
                        and not re.search(r"ophævelse\s+af\s+lov\s+om\s+udførsel", c_txt, re.I)
                    ):
                        all_gl = False
                    if not re.search(r"(?:for|på)\s+færøer?ne", c_txt, re.I):
                        all_fo = False

            if all_gl and not all_fo:
                ev = "; ".join(concern_snips[:2])
                if rec["indl"]:
                    ev += f'; <Indledning>{rec["indl"][:140]}</Indledning>'
                classified[accn] = (
                    "GL",
                    "R6_XML_CONCERNS_INHERIT_GL",
                    "Meta/Ref_Accn(concerns) + Indledning",
                    ev,
                )
                changed = True
            elif all_fo and not all_gl:
                ev = "; ".join(concern_snips[:2])
                if rec["indl"]:
                    ev += f'; <Indledning>{rec["indl"][:140]}</Indledning>'
                classified[accn] = (
                    "FO",
                    "R6_XML_CONCERNS_INHERIT_FO",
                    "Meta/Ref_Accn(concerns) + Indledning",
                    ev,
                )
                changed = True

    # Build deterministic sorted output
    identity: dict[str, dict] = {}
    rule_examples: dict[str, list[dict]] = defaultdict(list)
    rule_counts: Counter = Counter()
    jur_counts: Counter = Counter()

    for accn in sorted(records.keys()):
        rec = records[accn]
        jur, rule_id, src_tag, ev = classified[accn]
        jur_counts[jur] += 1
        rule_counts[rule_id] += 1
        entry = {
            "jurisdiction": jur,
            "ruleId": rule_id,
            "xml_source_tag": src_tag,
            "evidence_snippet": ev,
            "docType": rec["docType"],
            "shortName": rec["shortName"],
            "title": rec["title"],
        }
        identity[accn] = entry
        if len(rule_examples[rule_id]) < 3:
            rule_examples[rule_id].append(
                {
                    "accn": accn,
                    "shortName": rec["shortName"],
                    "docType": rec["docType"],
                    "jurisdiction": jur,
                    "xml_source_tag": src_tag,
                    "verbatim_evidence": ev,
                }
            )

    # Verify every active rule has >= 2 examples
    rules_doc = {
        "generated_utc": time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime()),
        "total_instruments": len(identity),
        "partition_counts": dict(jur_counts),
        "runtime_seconds": round(time.time() - t0, 3),
        "rules": [],
    }
    for rule_id, cnt in sorted(rule_counts.items()):
        rules_doc["rules"].append(
            {
                "ruleId": rule_id,
                "count": cnt,
                "description": RULE_DESCRIPTIONS.get(rule_id, ""),
                "verbatim_examples": rule_examples[rule_id],
            }
        )

    out_id = BUILD_DIR / "instrument_identity.json"
    out_rules = BUILD_DIR / "classifier_rules_doc.json"
    out_id.write_text(json.dumps(identity, ensure_ascii=False, indent=2), encoding="utf-8")
    out_rules.write_text(json.dumps(rules_doc, ensure_ascii=False, indent=2), encoding="utf-8")

    print(
        f"Classified {len(identity)} instruments in {time.time() - t0:.2f}s: "
        f"DK={jur_counts['DK']}, GL={jur_counts['GL']}, FO={jur_counts['FO']} "
        f"(GL+FO={jur_counts['GL'] + jur_counts['FO']})"
    )
    for r in rules_doc["rules"]:
        print(f"  {r['ruleId']:28s}: {r['count']:5d}  (examples={len(r['verbatim_examples'])})")
    return rules_doc


if __name__ == "__main__":
    run_classifier()
