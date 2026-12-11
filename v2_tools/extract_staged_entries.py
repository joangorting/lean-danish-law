#!/usr/bin/env python3
"""
Step 1 (Track 1 — Phase C): Extract ALL staged entry-into-force & unconsolidated
notes across all 703 LBKH XML files in data/xml_cache/, covering BOTH official
Danish consolidation drafting formulas:
  1. Omission formula ("omitted_not_incorporated"):
     "ikke indarbejdet i denne lovbekendtgørelse" / "ikke er indarbejdet i lovbekendtgørelsen"
  2. Pre-incorporation formula ("pre_incorporated_delayed_entry"):
     "Den bekendtgjorte lovtekst vedrørende ... træder i kraft / har virkning ..."

Phase C audit fixes implemented:
  - Fix #3: Full extraction of "Den bekendtgjorte lovtekst vedrørende ..." across all 703 LBKHs,
    tagged with consolidation_mode ("omitted_not_incorporated" | "pre_incorporated_delayed_entry").
  - Fix #6: Handle official double-preposition typo ("af af") in act dates (A20260054429 note #1)
    and never treat an act's enactment date as an entry-into-force date.
  - Fix #7: Pass parent <Exitus> heading text into <Nota> parsing so subject_acts resolve to the
    parent amending act (never to a repealing act introduced by "er ophævet, jf.").
  - Fix #8: Fix ACT_WITH_SPEC_RE (zero stray trailing " i", recover all "(delvist)" & "af lov nr."
    provisions), parse multi-sentence <Nota> blocks sentence-by-sentence excluding "er indarbejdet"
    sentences (A20260087029), deduplicate act_ref per note, and deduplicate cross-location repeats
    between Indledning/Body_or_Ikraft and Nota_in_Body_or_Ikraft.

Outputs:
  sprint_v2/track1_timeline/staged_entry_catalog.json
"""
from __future__ import annotations

import json
import re
import xml.etree.ElementTree as ET
from collections import Counter
from datetime import datetime, timezone
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent))
import common

ROOT = common.REPO_ROOT
PARSED_PATH = common.PARSED_TIER2_PATH
XML_DIR = common.XML_CACHE_DIR
OUT_DIR = common.RESULTS_V2_DIR
OUT_JSON = OUT_DIR / "staged_entry_catalog.json"

SNAPSHOT_DATE = "2026-12-10"

DANISH_MONTHS = {
    "januar": 1,
    "februar": 2,
    "marts": 3,
    "april": 4,
    "maj": 5,
    "juni": 6,
    "juli": 7,
    "august": 8,
    "september": 9,
    "oktober": 10,
    "november": 11,
    "december": 12,
}

MONTH_PATTERN = "|".join(DANISH_MONTHS.keys())

DATE_RE = re.compile(
    rf"\b(\d{{1,2}})\.\s*({MONTH_PATTERN})\s+(\d{{4}})\b",
    re.IGNORECASE,
)

# Match amending acts/orders like "lov nr. 712 af 20. juni 2025" or "lov nr. 704 af af 8. juni 2018"
ACT_RE = re.compile(
    rf"(lov|anordning)\s+nr\.\s*(\d+)\s+(?:af\s+)+(\d{{1,2}})\.\s*({MONTH_PATTERN})\s+(\d{{4}})",
    re.IGNORECASE,
)

# Match optional section/item specification preceding "i/af lov/anordning nr. ..."
# Group 1 captures ONLY the provision spec (never trailing ", i" or " af").
# Handles "(delvist)", comma before "i", and occasional "af lov nr." drafting typos.
ACT_WITH_SPEC_RE = re.compile(
    rf"(?:(§§?\s*(?:[\d a-zA-ZæøåÆØÅ,\.\-–]|\(delvist\))+?)\s*,?\s+(?:i|af)\s+)?"
    rf"(lov|anordning)\s+nr\.\s*(\d+)\s+(?:af\s+)+(\d{{1,2}})\.\s*({MONTH_PATTERN})\s+(\d{{4}})",
    re.IGNORECASE,
)

# Separate commencement (ikrafttræden) vs effect (virkning) date clauses (Fable Audit D2)
COMMENCEMENT_DATE_CLAUSE_RE = re.compile(
    rf"(?:træder\s+i\s+kraft|trådte\s+i\s+kraft|sættes\s+i\s+kraft|er\s+sat\s+i\s+kraft)"
    rf"[^.;]*?(?:den\s+|fra\s+og\s+med\s+(?:den\s+)?)?"
    rf"(\d{{1,2}})\.\s*({MONTH_PATTERN})\s+(\d{{4}})",
    re.IGNORECASE,
)

EFFECT_DATE_CLAUSE_RE = re.compile(
    rf"(?:har\s+virkning|får\s+virkning|finder\s+anvendelse)"
    rf"[^.;]*?(?:den\s+|fra\s+og\s+med\s+(?:den\s+)?)?"
    rf"(\d{{1,2}})\.\s*({MONTH_PATTERN})\s+(\d{{4}})",
    re.IGNORECASE,
)

# Combined entry-into-force / effect date patterns governed by an explicit commencement or effect verb
ENTRY_DATE_CLAUSE_RE = re.compile(
    rf"(?:træder\s+i\s+kraft|trådte\s+i\s+kraft|sættes\s+i\s+kraft|har\s+virkning|får\s+virkning|finder\s+anvendelse|er\s+sat\s+i\s+kraft)"
    rf"[^.;]*?(?:den\s+|fra\s+og\s+med\s+(?:den\s+)?)?"
    rf"(\d{{1,2}})\.\s*({MONTH_PATTERN})\s+(\d{{4}})",
    re.IGNORECASE,
)

# Pre-incorporation affected-sections extractor
PRE_INC_SECTIONS_RE = re.compile(
    r"den\s+bekendtgjorte\s+lovtekst\s+vedrørende\s+(.+?)\s+"
    r"(?:træder\s+i\s+kraft|sættes\s+i\s+kraft|har\s+virkning|får\s+virkning|finder\s+anvendelse)",
    re.IGNORECASE,
)

SHORTNAME_DATE_RE = re.compile(r"af\s+(\d{2})/(\d{2})/(\d{4})")

OMISSION_TRIGGER_RE = re.compile(
    r"ikke\s+(?:er\s+)?indarbejdet\s+i\s+(?:denne\s+)?lovbekendtgørelse",
    re.IGNORECASE,
)
PRE_INC_TRIGGER_RE = re.compile(
    r"den\s+bekendtgjorte\s+lovtekst\s+vedrørende",
    re.IGNORECASE,
)

# Repeal clause detector (never pull subject_acts from clauses introduced by these)
REPEAL_CLAUSE_RE = re.compile(
    r"(?:efterfølgende\s+er\s+ophævet|er\s+ophævet\s+ved|blevet\s+ophævet|ophævet,\s*jf\.)",
    re.IGNORECASE,
)

LOCATION_PRIORITY = {
    "Indledning": 0,
    "Body_or_Ikraft": 1,
    "Nota_in_Indledning": 2,
    "Nota_in_Body_or_Ikraft": 3,
}


def to_iso_date(day: str, month_name: str, year: str) -> str:
    m = DANISH_MONTHS[month_name.lower()]
    return f"{int(year):04d}-{m:02d}-{int(day):02d}"


def parse_shortname_date(short_name: str) -> str | None:
    m = SHORTNAME_DATE_RE.search(short_name or "")
    if not m:
        return None
    d, mo, y = int(m.group(1)), int(m.group(2)), int(m.group(3))
    return f"{y:04d}-{mo:02d}-{d:02d}"


def text_without_notas(elem: ET.Element) -> str:
    """Extract text from an element while skipping nested <Nota> footnotes."""
    parts: list[str] = []

    def walk(node: ET.Element) -> None:
        if node.tag == "Nota":
            return
        if node.text:
            parts.append(node.text)
        for child in node:
            walk(child)
            if child.tail:
                parts.append(child.tail)

    walk(elem)
    return " ".join("".join(parts).split())


def split_danish_sentences(text: str) -> list[str]:
    """Split Danish statutory notes into sentences without breaking on abbreviations, dates, or parentheticals."""
    protected = text
    abbrevs = ("nr.", "stk.", "pkt.", "jf.", "m.v.", "mv.", "m.fl.", "pr.", "bl.a.", "ca.", "f.eks.", "dvs.", "kl.")
    for idx, ab in enumerate(abbrevs):
        protected = re.sub(rf"\b{re.escape(ab)}", f"__ABBR{idx}__", protected, flags=re.IGNORECASE)
    # Protect ordinal numbers like "1. august", "2. pkt.", "3. afsnit"
    protected = re.sub(r"(\d+)\.(?=\s)", r"\1__DOT__", protected)

    # Split only at ". <Uppercase>" outside parentheses (depth == 0)
    raw_sents: list[str] = []
    start = 0
    depth = 0
    n = len(protected)
    i = 0
    while i < n:
        ch = protected[i]
        if ch == "(":
            depth += 1
        elif ch == ")" and depth > 0:
            depth -= 1
        elif ch == "." and depth == 0 and i + 2 < n and protected[i + 1] == " ":
            # Check next non-space char is an uppercase Danish letter
            j = i + 1
            while j < n and protected[j] == " ":
                j += 1
            if j < n and protected[j] in "ABCDEFGHIJKLMNOPQRSTUVWXYZÆØÅ":
                raw_sents.append(protected[start : i + 1])
                start = j
                i = j
                continue
        i += 1
    if start < n:
        raw_sents.append(protected[start:])

    out = []
    for s in raw_sents:
        s = s.replace("__DOT__", ".")
        for idx, ab in enumerate(abbrevs):
            s = s.replace(f"__ABBR{idx}__", ab)
        s = " ".join(s.split()).strip()
        if s:
            out.append(s)
    return out


def clean_spec(raw_spec: str | None) -> str | None:
    if not raw_spec:
        return None
    s = " ".join(raw_spec.split()).strip(" ,.;")
    # Remove any accidental leading "jf. " or trailing ", jf. ..." commencement clause
    s = re.sub(r"^jf\.\s*", "", s, flags=re.IGNORECASE).strip(" ,.;")
    # If spec starts with "§ X, ... , jf. § 12, stk. 5", keep the amending provisions before ", jf. §"
    if ", jf. §" in s:
        s = s.split(", jf. §", 1)[0].strip(" ,.;")
    return s or None


def extract_acts_with_specs(text: str, *, allow_spec: bool = True) -> list[dict]:
    """Extract deduplicated acts (by act_ref) from text, merging multiple provision specs cleanly."""
    acts_by_ref: dict[str, dict] = {}
    order: list[str] = []

    regex = ACT_WITH_SPEC_RE if allow_spec else ACT_RE
    for m in regex.finditer(text):
        if allow_spec:
            spec = clean_spec(m.group(1))
            kind = m.group(2).upper()
            act_no = int(m.group(3))
            act_date = to_iso_date(m.group(4), m.group(5), m.group(6))
            act_year = int(m.group(6))
        else:
            spec = None
            kind = m.group(1).upper()
            act_no = int(m.group(2))
            act_date = to_iso_date(m.group(3), m.group(4), m.group(5))
            act_year = int(m.group(5))

        kind_code = "LOV" if kind == "LOV" else "AND"
        act_ref = f"{kind_code} nr. {act_no}/{act_year}"
        if act_ref not in acts_by_ref:
            order.append(act_ref)
            acts_by_ref[act_ref] = {
                "act_kind": kind_code,
                "act_number": act_no,
                "act_year": act_year,
                "act_date": act_date,
                "act_ref": act_ref,
                "amending_provisions": spec,
            }
        else:
            # Merge distinct amending_provisions if not already present
            existing = acts_by_ref[act_ref]["amending_provisions"]
            if spec and (not existing):
                acts_by_ref[act_ref]["amending_provisions"] = spec
            elif spec and existing and spec not in existing:
                acts_by_ref[act_ref]["amending_provisions"] = f"{existing}; {spec}"
    return [acts_by_ref[r] for r in order]


def extract_typed_dates(
    search_texts: tuple[str, ...], known_act_dates: set[str], full_low: str
) -> tuple[list[str], list[str], list[str]]:
    """Extract staged dates distinguishing commencement (ikrafttræden) vs effect (virkning)."""
    commencement_dates: list[str] = []
    effect_dates: list[str] = []

    event_ref_dates: set[str] = set()
    for m in re.finditer(
        rf"(?:nyvalg|folketingsvalg)[^.;]*?efter\s+den\s+(\d{{1,2}})\.\s*({MONTH_PATTERN})\s+(\d{{4}})",
        full_low,
        re.IGNORECASE,
    ):
        event_ref_dates.add(to_iso_date(m.group(1), m.group(2), m.group(3)))

    for search_text in search_texts:
        if not search_text:
            continue
        cleaned = re.sub(
            rf"(?:lov|lovbekendtgørelse|anordning|bekendtgørelse)\s+nr\.\s*\d+\s+(?:af\s+)+\d{{1,2}}\.\s*(?:{MONTH_PATTERN})\s+\d{{4}}",
            " [ACT] ",
            search_text,
            flags=re.IGNORECASE,
        )
        for m in COMMENCEMENT_DATE_CLAUSE_RE.finditer(cleaned):
            iso = to_iso_date(m.group(1), m.group(2), m.group(3))
            if iso not in event_ref_dates and iso not in commencement_dates:
                commencement_dates.append(iso)
        for m in EFFECT_DATE_CLAUSE_RE.finditer(cleaned):
            iso = to_iso_date(m.group(1), m.group(2), m.group(3))
            if iso not in event_ref_dates and iso not in effect_dates:
                effect_dates.append(iso)
        if commencement_dates or effect_dates:
            break

    all_dates = sorted(set(commencement_dates) | set(effect_dates))
    if not all_dates:
        all_dates = extract_entry_dates(search_texts, known_act_dates, full_low)
        # Classify fallback dates by dominant keyword
        if all_dates:
            low0 = (search_texts[0] or "").lower()
            if "virkning" in low0 and "i kraft" not in low0:
                effect_dates = list(all_dates)
            else:
                commencement_dates = list(all_dates)
    commencement_dates.sort()
    effect_dates.sort()
    return all_dates, commencement_dates, effect_dates


def extract_entry_dates(search_texts: tuple[str, ...], known_act_dates: set[str], full_low: str) -> list[str]:
    """Extract explicit staged entry-into-force/effect calendar dates (never act enactment dates)."""
    entry_dates: list[str] = []

    # Exclude event-triggered reference dates like "efter første nyvalg til Folketinget efter den 1. marts 2016"
    event_ref_dates: set[str] = set()
    for m in re.finditer(
        rf"(?:nyvalg|folketingsvalg)[^.;]*?efter\s+den\s+(\d{{1,2}})\.\s*({MONTH_PATTERN})\s+(\d{{4}})",
        full_low,
        re.IGNORECASE,
    ):
        event_ref_dates.add(to_iso_date(m.group(1), m.group(2), m.group(3)))

    for search_text in search_texts:
        if not search_text:
            continue
        # Strip act citations (including "af af" typos) before matching entry date clauses
        cleaned = re.sub(
            rf"(?:lov|lovbekendtgørelse|anordning|bekendtgørelse)\s+nr\.\s*\d+\s+(?:af\s+)+\d{{1,2}}\.\s*(?:{MONTH_PATTERN})\s+\d{{4}}",
            " [ACT] ",
            search_text,
            flags=re.IGNORECASE,
        )
        for m in ENTRY_DATE_CLAUSE_RE.finditer(cleaned):
            iso = to_iso_date(m.group(1), m.group(2), m.group(3))
            if iso not in event_ref_dates and iso not in entry_dates:
                entry_dates.append(iso)
        if entry_dates:
            break

    # Secondary fallback on the first search_text (tail) only if no verb clause matched:
    # strip ALL act/order enactment dates (handling "af af") and reject known act enactment dates.
    if not entry_dates and search_texts and search_texts[0]:
        cleaned_tail = re.sub(
            rf"(?:lov|lovbekendtgørelse|anordning|bekendtgørelse)\s+nr\.\s*\d+\s+(?:af\s+)+\d{{1,2}}\.\s*(?:{MONTH_PATTERN})\s+\d{{4}}",
            " ",
            search_texts[0],
            flags=re.IGNORECASE,
        )
        # Also ignore dates preceded by "indtil den" / "ophævet den" / "bekendtgørelse af"
        for m in DATE_RE.finditer(cleaned_tail):
            iso = to_iso_date(m.group(1), m.group(2), m.group(3))
            if iso in known_act_dates or iso in event_ref_dates:
                continue
            # Require at least one commencement/effect keyword in the same clause
            if any(
                kw in cleaned_tail.lower()
                for kw in ("træder i kraft", "sættes i kraft", "virkning", "pr.", "fra den", "ikrafttræden")
            ):
                if iso not in entry_dates:
                    entry_dates.append(iso)

    entry_dates.sort()
    return entry_dates


def classify_reasons(tail_low: str, full_low: str, entry_dates: list[str], mode: str) -> tuple[str, list[str]]:
    reasons: list[str] = []
    if entry_dates:
        reasons.append("fixed_staged_date")
    if (
        "fastsættes af" in full_low
        or "fastsætter tidspunktet" in full_low
        or "fastsætter" in full_low and "tidspunkt" in full_low
        or "nærmere bestemmelse" in full_low
        or "sættes i kraft af" in full_low
        or "sat i kraft af" in full_low
    ):
        reasons.append("ministerial_commencement")
    if REPEAL_CLAUSE_RE.search(full_low):
        reasons.append("repealed_before_entry")
    if "nyaffattet" in tail_low or "allerede" in tail_low or "ikke længere" in tail_low or "udgået" in tail_low:
        reasons.append("superseded_or_rewritten")
    if (
        "skatteår" in full_low
        or "indkomstår" in full_low
        or "ejendomsvurdering" in full_low
        or "regnskabsår" in full_low
    ):
        reasons.append("conditional_tax_year_effect")
    if "nyvalg til folketinget" in full_low:
        reasons.append("event_triggered_commencement")
    if not reasons:
        reasons.append("other")

    primary_reason = reasons[0]
    if "fixed_staged_date" in reasons and "ministerial_commencement" in reasons:
        primary_reason = "mixed_date_and_ministerial"
    return primary_reason, reasons


def parse_omission_sentence(
    sent_text: str,
    location: str,
    lbk_date: str | None,
    parent_text: str | None,
    full_verbatim: str,
) -> dict:
    """Parse one unconsolidated omission sentence ('ikke [er] indarbejdet')."""
    m_split = OMISSION_TRIGGER_RE.search(sent_text)
    head = sent_text[: m_split.start()].strip() if m_split else sent_text
    tail = sent_text[m_split.end() :].strip() if m_split else ""

    # 1. Extract subject_acts from head (before "ikke indarbejdet")
    subject_acts = extract_acts_with_specs(head, allow_spec=True)

    # 2. Extract reference acts in tail
    tail_acts = extract_acts_with_specs(tail, allow_spec=False)
    for a in tail_acts:
        a.pop("amending_provisions", None)

    # 3. If no subject_act in head (common in <Nota> footnotes), resolve from parent <Exitus> heading FIRST!
    if not subject_acts and parent_text:
        parent_acts = extract_acts_with_specs(parent_text, allow_spec=False)
        if parent_acts:
            # Take the leading parent act (the <Ikraft> heading act being annotated)
            pa = dict(parent_acts[0])
            pa["amending_provisions"] = None
            pa["inferred_from_parent_heading"] = True
            subject_acts = [pa]

    # 4. Last-resort fallback: tail acts ONLY if NOT in a repeal clause ("er ophævet, jf. ...")
    if not subject_acts and tail_acts and not REPEAL_CLAUSE_RE.search(tail):
        subject_acts = [dict(a, amending_provisions=None, inferred_from_tail=True) for a in tail_acts]

    known_act_dates = {a["act_date"] for a in subject_acts + tail_acts}
    full_low = sent_text.lower()
    tail_low = tail.lower()

    entry_dates, commencement_dates, effect_dates = extract_typed_dates((tail, sent_text), known_act_dates, full_low)
    primary_reason, reasons = classify_reasons(tail_low, full_low, entry_dates, "omitted_not_incorporated")

    return {
        "consolidation_mode": "omitted_not_incorporated",
        "location": location,
        "primary_reason": primary_reason,
        "reasons": reasons,
        "subject_acts": subject_acts,
        "reference_acts_in_tail": tail_acts,
        "affected_sections": None,
        "entry_dates": entry_dates,
        "commencement_dates": commencement_dates,
        "effect_dates": effect_dates,
        "future_vs_lbk_date": [d for d in entry_dates if lbk_date and d > lbk_date],
        "future_vs_snapshot_2026_12_10": [d for d in entry_dates if d > SNAPSHOT_DATE],
        "future_commencement_vs_snapshot_2026_12_10": [d for d in commencement_dates if d > SNAPSHOT_DATE],
        "future_effect_vs_snapshot_2026_12_10": [d for d in effect_dates if d > SNAPSHOT_DATE],
        "staged_2026_plus": [d for d in entry_dates if d >= "2026-01-01"],
        "verbatim_note": sent_text if sent_text != full_verbatim else full_verbatim,
    }


def parse_pre_incorporated_sentence(
    sent_text: str,
    location: str,
    lbk_date: str | None,
    parent_text: str | None,
) -> dict:
    """Parse one pre-incorporated delayed-entry sentence ('Den bekendtgjorte lovtekst vedrørende ...')."""
    m_sec = PRE_INC_SECTIONS_RE.search(sent_text)
    affected_sections = " ".join(m_sec.group(1).split()).strip(" ,;") if m_sec else None

    # In pre-incorporated notes, the amending/commencement act is cited via "jf. § Y, stk. Z, i lov nr. X af ..."
    subject_acts = extract_acts_with_specs(sent_text, allow_spec=True)
    if not subject_acts and parent_text:
        parent_acts = extract_acts_with_specs(parent_text, allow_spec=False)
        if parent_acts:
            pa = dict(parent_acts[0])
            pa["amending_provisions"] = None
            pa["inferred_from_parent_heading"] = True
            subject_acts = [pa]

    known_act_dates = {a["act_date"] for a in subject_acts}
    full_low = sent_text.lower()

    # Search the clause before ", jf." first so commencement act references don't interfere
    pre_jf = sent_text.split(", jf.", 1)[0]
    entry_dates, commencement_dates, effect_dates = extract_typed_dates((pre_jf, sent_text), known_act_dates, full_low)
    primary_reason, reasons = classify_reasons(full_low, full_low, entry_dates, "pre_incorporated_delayed_entry")

    return {
        "consolidation_mode": "pre_incorporated_delayed_entry",
        "location": location,
        "primary_reason": primary_reason,
        "reasons": reasons,
        "subject_acts": subject_acts,
        "reference_acts_in_tail": [],
        "affected_sections": affected_sections,
        "entry_dates": entry_dates,
        "commencement_dates": commencement_dates,
        "effect_dates": effect_dates,
        "future_vs_lbk_date": [d for d in entry_dates if lbk_date and d > lbk_date],
        "future_vs_snapshot_2026_12_10": [d for d in entry_dates if d > SNAPSHOT_DATE],
        "future_commencement_vs_snapshot_2026_12_10": [d for d in commencement_dates if d > SNAPSHOT_DATE],
        "future_effect_vs_snapshot_2026_12_10": [d for d in effect_dates if d > SNAPSHOT_DATE],
        "staged_2026_plus": [d for d in entry_dates if d >= "2026-01-01"],
        "verbatim_note": sent_text,
    }


def extract_notes_from_xml(xml_path: Path, lbk_date: str | None) -> tuple[list[dict], int]:
    """
    Extract canonical deduplicated staged-entry notes from one LBKH XML file.
    Returns (canonical_notes, raw_notes_before_dedup).
    """
    raw = xml_path.read_text(encoding="utf-8", errors="replace")
    low = raw.lower()
    has_omit = "ikke indarbejdet i denne lovbekendtgørelse" in low or "ikke er indarbejdet i lovbekendtgørelsen" in low
    has_pre = "den bekendtgjorte lovtekst vedrørende" in low
    if not has_omit and not has_pre:
        return [], 0

    root = ET.fromstring(raw)
    raw_notes: list[dict] = []
    seen_texts: set[tuple[str, str]] = set()

    def process_block(text: str, location: str, parent_text: str | None) -> None:
        norm = " ".join(text.split())
        # Split multi-sentence blocks so e.g. A20260087029 Nota 15 excludes "er indarbejdet" sentences
        sents = split_danish_sentences(norm)
        i = 0
        while i < len(sents):
            s = sents[i]
            if OMISSION_TRIGGER_RE.search(s):
                # Exclude historical errata notes ("var ved en fejl ikke indarbejdet korrekt i lovbekendtgørelse nr. ...")
                if "var ved en fejl ikke indarbejdet" in s.lower():
                    i += 1
                    continue
                # Keep an immediately following continuation sentence explaining commencement
                if i + 1 < len(sents):
                    nxt = sents[i + 1]
                    nxt_low = nxt.lower()
                    if (
                        not OMISSION_TRIGGER_RE.search(nxt)
                        and not PRE_INC_TRIGGER_RE.search(nxt)
                        and "er indarbejdet" not in nxt_low
                        and (
                            nxt_low.startswith("tidspunktet for ikrafttræd")
                            or nxt_low.startswith("ændringen træder i kraft")
                            or nxt_low.startswith("ændringerne træder i kraft")
                        )
                    ):
                        s = f"{s} {nxt}"
                        i += 1
                k = ("omitted_not_incorporated", s)
                if k not in seen_texts:
                    seen_texts.add(k)
                    raw_notes.append(parse_omission_sentence(s, location, lbk_date, parent_text, norm))
            elif PRE_INC_TRIGGER_RE.search(s):
                k = ("pre_incorporated_delayed_entry", s)
                if k not in seen_texts:
                    seen_texts.add(k)
                    raw_notes.append(parse_pre_incorporated_sentence(s, location, lbk_date, parent_text))
            i += 1

    # Walk XML tree tracking <Indledning>, <Nota>, and enclosing <Exitus> text (for <Nota> parent context)
    def walk(node: ET.Element, in_indledning: bool, in_nota: bool, current_exitus_text: str | None) -> None:
        if node.tag == "Nota":
            t = " ".join("".join(node.itertext()).split())
            if OMISSION_TRIGGER_RE.search(t) or PRE_INC_TRIGGER_RE.search(t):
                loc = "Nota_in_Indledning" if in_indledning else "Nota_in_Body_or_Ikraft"
                process_block(t, loc, current_exitus_text)
            return

        now_ind = in_indledning or (node.tag == "Indledning")
        next_exitus_text = current_exitus_text
        if node.tag == "Exitus" and not in_nota:
            t = text_without_notas(node)
            next_exitus_text = t
            if OMISSION_TRIGGER_RE.search(t) or PRE_INC_TRIGGER_RE.search(t):
                loc = "Indledning" if now_ind else "Body_or_Ikraft"
                process_block(t, loc, None)

        for child in node:
            walk(child, now_ind, in_nota, next_exitus_text)

    walk(root, False, False, None)

    raw_count = len(raw_notes)

    # Deduplicate cross-location repeats:
    # Keep ALL distinct notes within Indledning / Body_or_Ikraft, and suppress Nota duplicates
    # whose (consolidation_mode, sorted_act_refs, primary_reason, tuple(entry_dates)) is already
    # represented by a higher-priority Indledning or Body_or_Ikraft note (or an earlier Nota with
    # identical key).
    raw_notes.sort(key=lambda n: LOCATION_PRIORITY.get(n["location"], 99))
    canonical: list[dict] = []
    seen_primary_keys: set[tuple] = set()
    suppressed = 0

    for n in raw_notes:
        acts_key = tuple(sorted({a["act_ref"] for a in n["subject_acts"]}))
        dedup_key = (
            n["consolidation_mode"],
            acts_key,
            n["primary_reason"],
            tuple(n["entry_dates"]),
        )
        is_nota = n["location"].startswith("Nota_")
        if is_nota and acts_key and dedup_key in seen_primary_keys:
            suppressed += 1
            continue
        canonical.append(n)
        if acts_key:
            seen_primary_keys.add(dedup_key)

    return canonical, raw_count


def main() -> None:
    parsed = json.loads(PARSED_PATH.read_text(encoding="utf-8"))
    lbkh_docs = [d for d in parsed["documents"] if d["docType"] == "LBKH"]

    records = []
    reason_counts: Counter[str] = Counter()
    mode_counts: Counter[str] = Counter()
    year_counts: Counter[str] = Counter()
    date_counts: Counter[str] = Counter()
    amending_act_counts: Counter[str] = Counter()
    location_counts: Counter[str] = Counter()

    mode_doc_sets: dict[str, set[str]] = {
        "omitted_not_incorporated": set(),
        "pre_incorporated_delayed_entry": set(),
    }
    mode_future_doc_sets: dict[str, set[str]] = {
        "omitted_not_incorporated": set(),
        "pre_incorporated_delayed_entry": set(),
    }
    pre_inc_in_indledning_docs: set[str] = set()

    total_notes = 0
    total_raw_notes_before_dedup = 0
    docs_with_future_vs_snapshot = 0
    docs_with_2026_plus = 0
    docs_with_ministerial = 0
    docs_with_repealed = 0
    unparsed_subject_acts = 0

    for doc in sorted(lbkh_docs, key=lambda x: x["accn"]):
        accn = doc["accn"]
        xml_path = XML_DIR / f"{accn}.xml"
        if not xml_path.exists():
            continue
        lbk_date = parse_shortname_date(doc.get("shortName", ""))
        notes, raw_cnt = extract_notes_from_xml(xml_path, lbk_date)
        total_raw_notes_before_dedup += raw_cnt
        if not notes:
            continue

        doc_future_snap = False
        doc_2026_plus = False
        doc_min = False
        doc_rep = False

        for n in notes:
            total_notes += 1
            mode = n["consolidation_mode"]
            mode_counts[mode] += 1
            mode_doc_sets[mode].add(accn)
            if mode == "pre_incorporated_delayed_entry" and n["location"] in ("Indledning", "Nota_in_Indledning"):
                pre_inc_in_indledning_docs.add(accn)
            reason_counts[n["primary_reason"]] += 1
            location_counts[n["location"]] += 1
            if not n["subject_acts"]:
                unparsed_subject_acts += 1
            for a in n["subject_acts"]:
                amending_act_counts[a["act_ref"]] += 1
            for d in n["entry_dates"]:
                date_counts[d] += 1
                year_counts[d[:4]] += 1
            if n["future_vs_snapshot_2026_12_10"]:
                doc_future_snap = True
                mode_future_doc_sets[mode].add(accn)
            if n["staged_2026_plus"]:
                doc_2026_plus = True
            if "ministerial_commencement" in n["reasons"]:
                doc_min = True
            if "repealed_before_entry" in n["reasons"]:
                doc_rep = True

        if doc_future_snap:
            docs_with_future_vs_snapshot += 1
        if doc_2026_plus:
            docs_with_2026_plus += 1
        if doc_min:
            docs_with_ministerial += 1
        if doc_rep:
            docs_with_repealed += 1

        records.append(
            {
                "accn": accn,
                "eli": doc.get("eli", ""),
                "shortName": doc.get("shortName", ""),
                "lbk_date": lbk_date,
                "title": doc.get("title", ""),
                "popularTitle": doc.get("popularTitle", ""),
                "ressort": doc.get("ressort", ""),
                "note_count": len(notes),
                "raw_note_count_before_dedup": raw_cnt,
                "notes": notes,
            }
        )

    # Build reverse index by future year (2026+)
    by_future_year: dict[str, list[dict]] = {}
    for rec in records:
        for n in rec["notes"]:
            for d in n["staged_2026_plus"]:
                yr = d[:4]
                by_future_year.setdefault(yr, []).append(
                    {
                        "date": d,
                        "accn": rec["accn"],
                        "shortName": rec["shortName"],
                        "popularTitle": rec["popularTitle"] or rec["title"],
                        "consolidation_mode": n["consolidation_mode"],
                        "acts": [a["act_ref"] for a in n["subject_acts"]],
                        "provisions": [a["amending_provisions"] for a in n["subject_acts"]],
                        "affected_sections": n["affected_sections"],
                    }
                )
    for yr in by_future_year:
        by_future_year[yr].sort(key=lambda x: (x["date"], x["accn"]))

    # Special ESAP LOV 712/2025 summary
    esap_entries = []
    for rec in records:
        for n in rec["notes"]:
            if any(a["act_number"] == 712 and a["act_year"] == 2025 for a in n["subject_acts"]):
                esap_entries.append(
                    {
                        "accn": rec["accn"],
                        "shortName": rec["shortName"],
                        "title": rec["popularTitle"] or rec["title"],
                        "consolidation_mode": n["consolidation_mode"],
                        "entry_dates": n["entry_dates"],
                        "primary_reason": n["primary_reason"],
                        "provisions": [
                            a["amending_provisions"]
                            for a in n["subject_acts"]
                            if a["act_number"] == 712 and a["act_year"] == 2025
                        ],
                    }
                )

    out = {
        "generated_utc": datetime.now(timezone.utc).isoformat(),
        "snapshot_reference_date": SNAPSHOT_DATE,
        "corpus_lbkh_scanned": len(lbkh_docs),
        "lbkh_with_staged_or_unconsolidated_notes": len(records),
        "lbkh_by_consolidation_mode": {
            "omitted_not_incorporated": len(mode_doc_sets["omitted_not_incorporated"]),
            "pre_incorporated_delayed_entry": len(mode_doc_sets["pre_incorporated_delayed_entry"]),
            "pre_incorporated_in_indledning": len(pre_inc_in_indledning_docs),
            "both_modes": len(
                mode_doc_sets["omitted_not_incorporated"] & mode_doc_sets["pre_incorporated_delayed_entry"]
            ),
            "combined_distinct_lbkh": len(records),
        },
        "total_notes": total_notes,
        "total_raw_notes_before_cross_location_dedup": total_raw_notes_before_dedup,
        "cross_location_duplicates_suppressed": total_raw_notes_before_dedup - total_notes,
        "unparsed_subject_acts": unparsed_subject_acts,
        "summary": {
            "docs_with_future_dates_after_2026_12_10": docs_with_future_vs_snapshot,
            "docs_with_future_dates_after_2026_12_10_by_mode": {
                "omitted_not_incorporated": len(mode_future_doc_sets["omitted_not_incorporated"]),
                "pre_incorporated_delayed_entry": len(mode_future_doc_sets["pre_incorporated_delayed_entry"]),
                "both_modes": len(
                    mode_future_doc_sets["omitted_not_incorporated"]
                    & mode_future_doc_sets["pre_incorporated_delayed_entry"]
                ),
            },
            "docs_with_staged_dates_2026_plus": docs_with_2026_plus,
            "docs_with_ministerial_commencement": docs_with_ministerial,
            "docs_with_repealed_before_entry": docs_with_repealed,
            "notes_by_consolidation_mode": dict(mode_counts.most_common()),
            "notes_by_primary_reason": dict(reason_counts.most_common()),
            "notes_by_location": dict(location_counts.most_common()),
            "entry_dates_by_year": dict(sorted(year_counts.items())),
            "top_amending_acts": amending_act_counts.most_common(20),
            "future_dates_after_2026_12_10": sorted(
                [(d, c) for d, c in date_counts.items() if d > SNAPSHOT_DATE]
            ),
            "esap_lov_712_2025_staged_notes": len(esap_entries),
        },
        "esap_lov_712_2025_breakdown": esap_entries,
        "staged_2026_plus_by_year": dict(sorted(by_future_year.items())),
        "documents": records,
    }

    OUT_JSON.write_text(json.dumps(out, ensure_ascii=False, indent=2), encoding="utf-8")
    print(f"Scanned {len(lbkh_docs)} LBKH XML files.")
    print(f"Matched {len(records)} distinct LBKH documents ({out['lbkh_by_consolidation_mode']}).")
    print(
        f"Canonical notes: {total_notes} "
        f"(raw before cross-location dedup: {total_raw_notes_before_dedup}, "
        f"suppressed: {total_raw_notes_before_dedup - total_notes})."
    )
    print(f"Unparsed subject_acts: {unparsed_subject_acts}")
    print("Modes:", dict(mode_counts.most_common()))
    print("Primary reasons:", dict(reason_counts.most_common()))
    print("Locations:", dict(location_counts.most_common()))
    print("Entry years:", dict(sorted(year_counts.items())))
    print("Future docs (> 2026-12-10):", docs_with_future_vs_snapshot, out["summary"]["docs_with_future_dates_after_2026_12_10_by_mode"])
    print("Future dates (> 2026-12-10):", out["summary"]["future_dates_after_2026_12_10"])
    print("Top 10 amending acts:", amending_act_counts.most_common(10))
    print(f"Saved -> {OUT_JSON} ({OUT_JSON.stat().st_size / 1024:.1f} KB)")


if __name__ == "__main__":
    main()
