#!/usr/bin/env python3
"""
Step 3 (Track 1 — Phase C): Statutory Blast-Radius Engine over data/parsed_tier2.json.

Given any Danish statute + section (e.g. "Sundhedsloven § 157", "Retsplejeloven § 124",
"Færdselsloven § 68 a", "Selskabsloven § 211"), instantaneously outputs every citing
statute and executive order across all 10,142 in-force instruments, distinguishing:
  1. enabling_indledning  — <Indledning> enabling/hjemmel clauses (BEKH authority)
  2. penal_clause         — penal/sanction provisions (verified at <Stk.>-level XML granularity)
  3. operative_body       — all other operative statutory/regulatory references

Phase C audit fixes implemented:
  - Fix #9a: Target-statute <Ikraft> transitional savings-clause scanner ("forbliver i kraft" /
    "udstedt/fastsat i medfør af § X") exposing `target_ikraft_savings_clauses` and distinguishing
    BEKHs issued under the saved § (shielded) from unshielded operative/non-§-hjemmel dependents.
  - Fix #9b: Territorial jurisdiction tagging (`jurisdiction`: "DK" | "GL" | "FO") from citing
    title and raw XML <Indledning>, preventing Greenlandic/Faroese royal-decree orders from
    polluting metropolitan Danish repeal blast radii.
  - Fix #10a: <Stk.>-level granularity in `load_xml_para_penal_map()` keyed by `(norm_para, stk_num)`
    with whole-paragraph fallback only when `site` has no `stk.`, eliminating cross-stk. penal bleed.
  - Fix #10b: Widen `QUERY_SPLIT_RE`, `SITE_PARA_RE`, and `normalize_para` to `[a-zæøå]{1,2}`
    for multi-letter Danish section suffixes (e.g. `§ 12 aa`).

Usage:
  python3 blast_radius.py --query "Sundhedsloven § 157"
  python3 blast_radius.py --query "Selskabsloven § 211" --json
  python3 blast_radius.py --benchmark
"""
from __future__ import annotations

import argparse
import json
import re
import time
import xml.etree.ElementTree as ET
from collections import Counter, defaultdict
from datetime import datetime, timezone
from functools import lru_cache
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent))
import common

ROOT = common.REPO_ROOT
PARSED_PATH = common.PARSED_TIER2_PATH
XML_DIR = common.XML_CACHE_DIR
OUT_DIR = common.RESULTS_V2_DIR
BENCHMARK_OUT = OUT_DIR / "blast_radius_benchmark.json"

# Unambiguous Danish penal / sanction clause indicators
PENAL_RE = re.compile(
    r"\b("
    r"med\s+bøde(?:\s+eller\s+fængsel)?|"
    r"straffes(?:\s+med)?|"
    r"pålægges\s+strafansvar|"
    r"strafansvar\s+efter\s+reglerne|"
    r"fængsel\s+indtil|"
    r"konfiskation|"
    r"tvangsbøder|"
    r"bødestraf|"
    r"straf\s+efter\s+denne\s+lov|"
    r"overtrædelse\s+af[^.]{0,160}straffes"
    r")\b",
    re.IGNORECASE,
)

# Secondary penal-context check when verified against XML <Stk.> / <Paragraf> text
PENAL_PARA_RE = re.compile(
    r"\b(med\s+bøde|straffes\s+med|fængsel\s+indtil|pålægges\s+strafansvar|bøde\s+eller\s+fængsel|tvangsbøder)\b",
    re.IGNORECASE,
)

TRANSITIONAL_RE = re.compile(
    r"\b("
    r"forbliver\s+i\s+kraft|"
    r"overgangs(?:bestemmelse|ordning|regel|regler)|"
    r"hidtidige\s+regler|"
    r"finder\s+fortsat\s+anvendelse|"
    r"indtil\s+de\s+ophæves|"
    r"tidligere\s+gældende"
    r")\b",
    re.IGNORECASE,
)

# Target-statute <Ikraft> savings clause detector ("Regler udstedt/fastsat i medfør af ... forbliver i kraft")
TARGET_IKRAFT_SAVINGS_RE = re.compile(
    r"(?:regler|bekendtgørelser|forskrifter)\s+(?:udstedt|fastsat)\s+i\s+medfør\s+af\s+(.+?)\s+forbliver\s+i\s+kraft",
    re.IGNORECASE,
)

# Territorial jurisdiction patterns in title / <Indledning>
GREENLAND_RE = re.compile(
    r"\b(?:for\s+grønland|sat\s+i\s+kraft\s+for\s+grønland|anordning\s+for\s+grønland)\b",
    re.IGNORECASE,
)
FAROE_RE = re.compile(
    r"\b(?:for\s+færøerne|sat\s+i\s+kraft\s+for\s+færøerne|anordning\s+for\s+færøerne)\b",
    re.IGNORECASE,
)

# Support 1- or 2-letter Danish section suffixes (e.g. "68 a", "12 aa")
SITE_PARA_RE = re.compile(r"§\s*([0-9]+(?:\s*[a-zæøå]{1,2})?)(?![a-zæøå])", re.IGNORECASE)
SITE_STK_RE = re.compile(r"\bstk\.\s*(\d+)", re.IGNORECASE)
QUERY_SPLIT_RE = re.compile(r"^(.*?)\s*§\s*([0-9]+(?:\s*[a-zæøå]{1,2})?|\*)\s*$", re.IGNORECASE)

# Extract section numbers from a Danish clause like "§§ 157 og 157 a" or "§ 156-158"
SEC_LIST_TOKEN_RE = re.compile(
    r"§§?\s*([0-9]+(?:\s*[a-zæøå]{1,2})?(?:\s*(?:,|og|-|–)\s*[0-9]+(?:\s*[a-zæøå]{1,2})?)*)",
    re.IGNORECASE,
)


def normalize_para(p: str) -> str:
    p = (p or "").strip()
    p = re.sub(r"^§§?\s*", "", p)
    p = re.sub(r"\s+", " ", p).lower()
    # Normalize "68a" -> "68 a", "12aa" -> "12 aa" to match parsed_tier2.json convention
    m = re.match(r"^(\d+)([a-zæøå]{1,2})$", p)
    if m:
        p = f"{m.group(1)} {m.group(2)}"
    return p


def clause_mentions_para(clause: str, target_pnorm: str) -> bool:
    """Return True if a Danish statutory clause (e.g. '§§ 157 og 157 a' or '§§ 210-212') mentions target_pnorm."""
    # Check explicit section tokens (including simple numeric ranges like 210-212)
    target_num_match = re.match(r"^(\d+)$", target_pnorm)
    target_num = int(target_num_match.group(1)) if target_num_match else None

    for m in SEC_LIST_TOKEN_RE.finditer(clause):
        chunk = m.group(1)
        # Split on "," and "og"
        for part in re.split(r",|\bog\b", chunk, flags=re.IGNORECASE):
            part = part.strip()
            if not part:
                continue
            # Check range like "210-212"
            mr = re.match(r"^(\d+)\s*[-–]\s*(\d+)$", part)
            if mr and target_num is not None:
                lo, hi = int(mr.group(1)), int(mr.group(2))
                if lo <= target_num <= hi:
                    return True
            if normalize_para(part) == target_pnorm:
                return True
    return False


@lru_cache(maxsize=2048)
def load_xml_doc_analysis(accn: str) -> tuple[dict[tuple[str, int], tuple[bool, bool]], str]:
    """
    Parse local XML (read-only) for `accn` once and return:
      1. stk_map: {(norm_para, stk_num): (is_penal, is_transitional)}
         where stk_num >= 1 is each individual <Stk.> and stk_num == 0 is the paragraph fallback.
      2. indledning_text: normalized text of <Indledning> (used for territorial jurisdiction detection).
    """
    p = XML_DIR / f"{accn}.xml"
    if not p.exists():
        return {}, ""
    try:
        root = ET.fromstring(p.read_text(encoding="utf-8", errors="replace"))
    except Exception:
        return {}, ""

    ind = root.find(".//Indledning")
    ind_txt = " ".join("".join(ind.itertext()).split()) if ind is not None else ""

    stk_map: dict[tuple[str, int], tuple[bool, bool]] = {}
    for par in root.findall(".//Paragraf"):
        ex = par.find("Explicatus")
        if ex is None:
            continue
        raw_no = "".join(ex.itertext()).replace("§", "").replace(".", "").strip()
        pnorm = normalize_para(raw_no)
        full_txt = " ".join("".join(par.itertext()).split())
        stk_map[(pnorm, 0)] = (bool(PENAL_PARA_RE.search(full_txt)), bool(TRANSITIONAL_RE.search(full_txt)))

        for idx, stk in enumerate(par.findall(".//Stk"), start=1):
            stk_txt = " ".join("".join(stk.itertext()).split())
            # Also inspect explicit "Stk. N." label if present
            ex_stk = stk.find("Explicatus")
            stk_num = idx
            if ex_stk is not None:
                m_sn = re.search(r"(\d+)", "".join(ex_stk.itertext()))
                if m_sn:
                    stk_num = int(m_sn.group(1))
            stk_map[(pnorm, stk_num)] = (
                bool(PENAL_PARA_RE.search(stk_txt)),
                bool(TRANSITIONAL_RE.search(stk_txt)),
            )

    return stk_map, ind_txt


@lru_cache(maxsize=512)
def scan_target_ikraft_savings(accn: str, target_pnorm: str) -> tuple[dict, ...]:
    """
    Scan the target statute's own <Ikraft> section for transitional savings clauses
    ("Regler udstedt/fastsat i medfør af § X ... forbliver i kraft") referencing `target_pnorm`.
    """
    if target_pnorm == "*":
        return ()
    p = XML_DIR / f"{accn}.xml"
    if not p.exists():
        return ()
    try:
        root = ET.fromstring(p.read_text(encoding="utf-8", errors="replace"))
    except Exception:
        return ()

    clauses: list[dict] = []
    seen: set[str] = set()
    for ex in root.findall(".//Ikraft//Exitus"):
        txt = " ".join("".join(ex.itertext()).split())
        if "forbliver i kraft" not in txt.lower():
            continue
        m = TARGET_IKRAFT_SAVINGS_RE.search(txt)
        if not m:
            continue
        saved_authority_clause = m.group(1)
        if clause_mentions_para(saved_authority_clause, target_pnorm):
            if txt not in seen:
                seen.add(txt)
                clauses.append(
                    {
                        "source": "target_ikraft",
                        "saved_authority_clause": saved_authority_clause[:220],
                        "verbatim_excerpt": txt[:450],
                    }
                )
    return tuple(clauses)


def detect_jurisdiction(title: str, indledning_text: str) -> str:
    """Detect Danish metropolitan ('DK') vs Greenland ('GL') vs Faroe Islands ('FO') instrument."""
    combined = f"{title} {indledning_text}"
    if GREENLAND_RE.search(combined):
        return "GL"
    if FAROE_RE.search(combined):
        return "FO"
    return "DK"


class BlastRadiusEngine:
    def __init__(self, parsed_path: Path = PARSED_PATH) -> None:
        t0 = time.perf_counter()
        raw = json.loads(parsed_path.read_text(encoding="utf-8"))
        self.summary = raw.get("summary", {})
        self.docs_by_accn: dict[str, dict] = {}
        # Reverse index: (targetAccn, norm_targetPara) -> list of (sourceAccn, ref_dict)
        self.ext_by_para: dict[tuple[str, str], list[tuple[str, dict]]] = defaultdict(list)
        # Whole-statute external index: targetAccn -> list of (sourceAccn, ref_dict)
        self.ext_by_accn: dict[str, list[tuple[str, dict]]] = defaultdict(list)
        # Internal refs index: (accn, norm_targetPara) -> list of ref_dict
        self.int_by_para: dict[tuple[str, str], list[dict]] = defaultdict(list)
        # Layer 1 Meta refs index: targetAccn -> list of (sourceAccn, meta_ref_dict)
        self.meta_by_accn: dict[str, list[tuple[str, dict]]] = defaultdict(list)

        for d in raw["documents"]:
            accn = d["accn"]
            self.docs_by_accn[accn] = {
                "accn": accn,
                "eli": d.get("eli", ""),
                "docType": d.get("docType", ""),
                "shortName": d.get("shortName", ""),
                "title": d.get("title", ""),
                "popularTitle": d.get("popularTitle", "") or "",
                "ressort": d.get("ressort", "") or "",
                "paras": d.get("paras", {}),
            }
            for r in d.get("extRefs", []):
                taccn = r.get("targetAccn", "")
                tpara = normalize_para(r.get("targetPara", ""))
                self.ext_by_accn[taccn].append((accn, r))
                if tpara:
                    self.ext_by_para[(taccn, tpara)].append((accn, r))
            for r in d.get("intRefs", []):
                tpara = normalize_para(r.get("targetPara", ""))
                if tpara:
                    self.int_by_para[(accn, tpara)].append(r)
            for m in d.get("metaRefs", []):
                taccn = m.get("targetAccn", "")
                if taccn:
                    self.meta_by_accn[taccn].append((accn, m))

        self.load_seconds = round(time.perf_counter() - t0, 3)

    def resolve_statute(self, name_or_id: str) -> dict:
        q = (name_or_id or "").strip()
        if q in self.docs_by_accn:
            return self.docs_by_accn[q]
        ql = q.lower()
        for d in self.docs_by_accn.values():
            if d["eli"].lower() == ql or d["shortName"].lower() == ql:
                return d
        exact_pop = [d for d in self.docs_by_accn.values() if d["popularTitle"].lower() == ql]
        if exact_pop:
            exact_pop.sort(key=lambda x: (0 if x["docType"] == "LBKH" else 1 if x["docType"] == "LOVH" else 2, x["accn"]))
            return exact_pop[0]
        exact_title = [
            d for d in self.docs_by_accn.values()
            if d["docType"] in ("LBKH", "LOVH")
            and (
                d["title"].lower() == ql
                or d["title"].lower() == f"bekendtgørelse af {ql}"
                or d["title"].lower().endswith(f"({ql})")
            )
        ]
        if exact_title:
            exact_title.sort(key=lambda x: (0 if x["docType"] == "LBKH" else 1, x["accn"]))
            return exact_title[0]
        subs = [
            d for d in self.docs_by_accn.values()
            if d["docType"] in ("LBKH", "LOVH")
            and (ql in d["popularTitle"].lower() or ql in d["title"].lower())
        ]
        if subs:
            subs.sort(key=lambda x: (0 if x["docType"] == "LBKH" else 1, len(x["title"]), x["accn"]))
            return subs[0]
        raise ValueError(f"Could not resolve statute: {name_or_id!r}")

    def classify_ref(self, source_accn: str, ref: dict, verify_xml: bool = True) -> tuple[str, bool, str, str]:
        """
        Return (category, has_citing_transitional_hint, classification_basis, jurisdiction)
        where category in {'enabling_indledning', 'penal_clause', 'operative_body'}
        and jurisdiction in {'DK', 'GL', 'FO'}.
        """
        site = ref.get("site", "")
        snippet = ref.get("snippet", "")
        src_doc = self.docs_by_accn[source_accn]

        stk_map: dict[tuple[str, int], tuple[bool, bool]] = {}
        ind_txt = ""
        if verify_xml:
            stk_map, ind_txt = load_xml_doc_analysis(source_accn)
        jurisdiction = detect_jurisdiction(src_doc["title"], ind_txt)

        if site == "Indledning" or site.startswith("Indledning"):
            return "enabling_indledning", bool(TRANSITIONAL_RE.search(snippet)), "site_indledning", jurisdiction

        snip_penal = bool(PENAL_RE.search(snippet))
        snip_trans = bool(TRANSITIONAL_RE.search(snippet))

        if verify_xml:
            m_para = SITE_PARA_RE.search(site)
            if m_para:
                spara = normalize_para(m_para.group(1))
                m_stk = SITE_STK_RE.search(site)
                stk_num = int(m_stk.group(1)) if m_stk else 0
                if stk_num > 0 and (spara, stk_num) in stk_map:
                    xml_penal, xml_trans = stk_map[(spara, stk_num)]
                    if xml_penal:
                        return "penal_clause", (snip_trans or xml_trans), "xml_stk_penal", jurisdiction
                    if snip_penal:
                        return "penal_clause", (snip_trans or xml_trans), "snippet_penal", jurisdiction
                    return "operative_body", (snip_trans or xml_trans), "xml_verified_operative_stk", jurisdiction
                if (spara, 0) in stk_map:
                    xml_penal, xml_trans = stk_map[(spara, 0)]
                    if xml_penal:
                        return "penal_clause", (snip_trans or xml_trans), "xml_full_paragraph_penal", jurisdiction
                    if snip_penal:
                        return "penal_clause", (snip_trans or xml_trans), "snippet_penal", jurisdiction
                    return "operative_body", (snip_trans or xml_trans), "xml_verified_operative", jurisdiction

        if snip_penal:
            return "penal_clause", snip_trans, "snippet_penal", jurisdiction
        return "operative_body", snip_trans, "snippet_operative", jurisdiction

    def query(self, statute_query: str, para: str | None = None, verify_xml: bool = True) -> dict:
        t0 = time.perf_counter()
        if para is None:
            m = QUERY_SPLIT_RE.match(statute_query.strip())
            if m:
                statute_query = m.group(1).strip()
                para = m.group(2).strip()
            else:
                para = "*"

        doc = self.resolve_statute(statute_query)
        accn = doc["accn"]
        pnorm = "*" if para in ("*", "", None) else normalize_para(para)

        para_meta = None if pnorm == "*" else doc["paras"].get(pnorm)
        ext_hits = self.ext_by_accn.get(accn, []) if pnorm == "*" else self.ext_by_para.get((accn, pnorm), [])
        int_hits = [] if pnorm == "*" else self.int_by_para.get((accn, pnorm), [])

        # Fix #9a: Scan target statute's own <Ikraft> for transitional savings clauses covering `pnorm`
        target_savings = list(scan_target_ikraft_savings(accn, pnorm)) if verify_xml else []
        has_target_savings = bool(target_savings)

        categories: dict[str, list[dict]] = {
            "enabling_indledning": [],
            "penal_clause": [],
            "operative_body": [],
        }
        citing_instruments_by_cat: dict[str, set[str]] = {k: set() for k in categories}
        citing_instruments_all: set[str] = set()
        citing_by_doctype: Counter[str] = Counter()
        citing_by_jurisdiction: Counter[str] = Counter()
        inst_jurisdiction: dict[str, str] = {}
        citing_transitional_hint_instruments: set[str] = set()

        # First pass: classify every external hit
        classified_edges: list[tuple[str, dict, str, bool, str, str]] = []
        enabling_bekhs: set[str] = set()
        for src_accn, r in ext_hits:
            cat, is_trans, basis, jur = self.classify_ref(src_accn, r, verify_xml=verify_xml)
            classified_edges.append((src_accn, r, cat, is_trans, basis, jur))
            citing_instruments_all.add(src_accn)
            citing_instruments_by_cat[cat].add(src_accn)
            inst_jurisdiction[src_accn] = jur
            if is_trans:
                citing_transitional_hint_instruments.add(src_accn)
            if cat == "enabling_indledning" and self.docs_by_accn[src_accn]["docType"] == "BEKH":
                enabling_bekhs.add(src_accn)

        # BEKHs issued *i medfør af* the queried § are shielded ONLY when target <Ikraft> has an
        # explicit savings clause covering the queried section.
        # Citing-side transitional keyword hints (`citing_transitional_hint_instruments`) are
        # preserved strictly as manual review flags — NEVER silently excluding operative dependents.
        shielded_by_target_savings_instruments = enabling_bekhs if has_target_savings else set()
        all_shielded_instruments = shielded_by_target_savings_instruments

        for src_accn, r, cat, is_trans, basis, jur in classified_edges:
            src_doc = self.docs_by_accn[src_accn]
            shielded_target = src_accn in shielded_by_target_savings_instruments
            categories[cat].append(
                {
                    "source_accn": src_accn,
                    "source_eli": src_doc["eli"],
                    "source_docType": src_doc["docType"],
                    "source_shortName": src_doc["shortName"],
                    "source_title": src_doc["popularTitle"] or src_doc["title"],
                    "jurisdiction": jur,
                    "site": r.get("site", ""),
                    "target_para": r.get("targetPara", ""),
                    "target_stk": r.get("targetStk", 0),
                    "is_range": r.get("isRange", False),
                    "classification_basis": basis,
                    "transitional_hint": is_trans,
                    "shielded_by_target_ikraft_savings": shielded_target,
                    "snippet": r.get("snippet", ""),
                }
            )

        for sa in citing_instruments_all:
            citing_by_doctype[self.docs_by_accn[sa]["docType"]] += 1
            citing_by_jurisdiction[inst_jurisdiction[sa]] += 1

        metropolitan_dk_instruments = sorted(sa for sa in citing_instruments_all if inst_jurisdiction[sa] == "DK")
        metropolitan_unshielded = sorted(
            sa for sa in metropolitan_dk_instruments if sa not in all_shielded_instruments
        )
        non_metropolitan_instruments = sorted(
            (
                {"accn": sa, "jurisdiction": inst_jurisdiction[sa], "shortName": self.docs_by_accn[sa]["shortName"]}
                for sa in citing_instruments_all
                if inst_jurisdiction[sa] != "DK"
            ),
            key=lambda x: x["accn"],
        )

        # Classify internal citations within the target statute itself
        int_classified = {"penal_clause": [], "operative_body": []}
        for r in int_hits:
            cat, is_trans, basis, _jur = self.classify_ref(accn, r, verify_xml=verify_xml)
            bucket = "penal_clause" if cat == "penal_clause" else "operative_body"
            int_classified[bucket].append(
                {
                    "site": r.get("site", ""),
                    "target_stk": r.get("targetStk", 0),
                    "is_range": r.get("isRange", False),
                    "classification_basis": basis,
                    "transitional_hint": is_trans,
                    "snippet": r.get("snippet", ""),
                }
            )

        # Layer 1 Meta refs to the statute as a whole
        meta_dependents = self.meta_by_accn.get(accn, [])
        meta_distinct_docs = sorted({sa for sa, _ in meta_dependents})

        elapsed_ms = round((time.perf_counter() - t0) * 1000, 2)

        return {
            "query": f"{doc['popularTitle'] or doc['title']} § {pnorm}" if pnorm != "*" else (doc["popularTitle"] or doc["title"]),
            "query_time_ms": elapsed_ms,
            "target": {
                "accn": accn,
                "eli": doc["eli"],
                "docType": doc["docType"],
                "shortName": doc["shortName"],
                "title": doc["title"],
                "popularTitle": doc["popularTitle"],
                "ressort": doc["ressort"],
                "section": pnorm,
                "section_metadata": para_meta,
                "target_ikraft_savings_clauses": target_savings,
            },
            "external_blast_radius": {
                "distinct_citing_instruments": len(citing_instruments_all),
                "distinct_citing_by_docType": dict(citing_by_doctype.most_common()),
                "distinct_citing_by_jurisdiction": dict(citing_by_jurisdiction.most_common()),
                "total_external_citations": len(ext_hits),
                "by_category_citations": {k: len(v) for k, v in categories.items()},
                "by_category_distinct_instruments": {k: len(v) for k, v in citing_instruments_by_cat.items()},
                "distinct_instruments_with_citing_transitional_hint": len(citing_transitional_hint_instruments),
                "transitional_hint_review_flags_accns": sorted(citing_transitional_hint_instruments),
                "distinct_instruments_shielded_by_target_ikraft_savings": len(shielded_by_target_savings_instruments),
                "shielded_by_target_ikraft_savings_accns": sorted(shielded_by_target_savings_instruments),
                "metropolitan_dk_distinct_instruments": len(metropolitan_dk_instruments),
                "metropolitan_dk_unshielded_distinct_instruments": len(metropolitan_unshielded),
                "metropolitan_dk_unshielded_accns": metropolitan_unshielded,
                "non_metropolitan_territorial_instruments": non_metropolitan_instruments,
                "enabling_indledning": categories["enabling_indledning"],
                "penal_clause": categories["penal_clause"],
                "operative_body": categories["operative_body"],
            },
            "internal_blast_radius": {
                "total_internal_citations": len(int_hits),
                "penal_clause_count": len(int_classified["penal_clause"]),
                "operative_body_count": len(int_classified["operative_body"]),
                "penal_clause": int_classified["penal_clause"],
                "operative_body": int_classified["operative_body"],
            },
            "statute_level_meta_dependents": {
                "total_meta_links": len(meta_dependents),
                "distinct_instruments": len(meta_distinct_docs),
            },
        }

    def top_sections_by_blast_radius(self, top_n: int = 15) -> list[dict]:
        ranked = []
        for (taccn, tpara), hits in self.ext_by_para.items():
            if taccn not in self.docs_by_accn:
                continue
            distinct_inst = {sa for sa, _ in hits}
            ind_inst = {sa for sa, r in hits if r.get("site", "").startswith("Indledning")}
            ranked.append((len(distinct_inst), len(hits), len(ind_inst), taccn, tpara))
        ranked.sort(reverse=True)
        out = []
        for n_inst, n_hits, n_ind, taccn, tpara in ranked[:top_n]:
            d = self.docs_by_accn[taccn]
            out.append(
                {
                    "accn": taccn,
                    "shortName": d["shortName"],
                    "statute": d["popularTitle"] or d["title"],
                    "section": f"§ {tpara}",
                    "distinct_citing_instruments": n_inst,
                    "distinct_enabling_indledning_instruments": n_ind,
                    "total_external_citations": n_hits,
                }
            )
        return out


def print_human_report(res: dict) -> None:
    t = res["target"]
    eb = res["external_blast_radius"]
    ib = res["internal_blast_radius"]
    print(f"=== BLAST RADIUS: {res['query']} ({t['shortName']}, {t['accn']}) ===")
    print(f"Section metadata : {t['section_metadata']}")
    print(f"Query time       : {res['query_time_ms']} ms")
    print(f"Target <Ikraft> savings clauses : {len(t['target_ikraft_savings_clauses'])}")
    for sc in t["target_ikraft_savings_clauses"]:
        print(f"  [Ikraft savings] {sc['verbatim_excerpt'][:220]}")
    print(
        f"External impact  : {eb['distinct_citing_instruments']} distinct instruments "
        f"({eb['distinct_citing_by_docType']}; jurisdiction={eb['distinct_citing_by_jurisdiction']}), "
        f"{eb['total_external_citations']} total citations"
    )
    print(f"  - Enabling (<Indledning>) : {eb['by_category_distinct_instruments']['enabling_indledning']} instruments ({eb['by_category_citations']['enabling_indledning']} refs)")
    print(f"  - Penal clauses           : {eb['by_category_distinct_instruments']['penal_clause']} instruments ({eb['by_category_citations']['penal_clause']} refs)")
    print(f"  - Operative body          : {eb['by_category_distinct_instruments']['operative_body']} instruments ({eb['by_category_citations']['operative_body']} refs)")
    print(
        f"  - Shielded by target <Ikraft> : {eb['distinct_instruments_shielded_by_target_ikraft_savings']} "
        f"({eb['shielded_by_target_ikraft_savings_accns']})"
    )
    print(
        f"  - Metropolitan (DK) unshielded: {eb['metropolitan_dk_unshielded_distinct_instruments']} "
        f"({eb['metropolitan_dk_unshielded_accns']})"
    )
    if eb["non_metropolitan_territorial_instruments"]:
        print(f"  - Non-metropolitan (GL/FO)    : {eb['non_metropolitan_territorial_instruments']}")
    print(
        f"Internal impact  : {ib['total_internal_citations']} citations inside {t['popularTitle'] or t['shortName']} "
        f"(penal: {ib['penal_clause_count']}, operative: {ib['operative_body_count']})"
    )
    for cat in ("enabling_indledning", "penal_clause", "operative_body"):
        items = eb[cat]
        if items:
            print(f"  Sample {cat} (showing up to 3 of {len(items)}):")
            for it in items[:3]:
                print(
                    f"    * [{it['source_docType']}/{it['jurisdiction']}] {it['source_shortName']} ({it['source_accn']}) "
                    f"{it['site']} -> § {it['target_para']}"
                    + (f", stk. {it['target_stk']}" if it["target_stk"] else "")
                    + f" [{it['classification_basis']}]"
                    + (" [TARGET_IKRAFT_SHIELDED]" if it["shielded_by_target_ikraft_savings"] else "")
                )
    print()


def main() -> None:
    ap = argparse.ArgumentParser(description="Blast-Radius Engine for Danish Legislation (10,142 instruments)")
    ap.add_argument("--query", help='Query string, e.g. "Sundhedsloven § 157"')
    ap.add_argument("--json", action="store_true", help="Output JSON instead of text summary")
    ap.add_argument("--no-xml-verify", action="store_true", help="Skip XML <Stk.>/<Ikraft>/<Indledning> checks")
    ap.add_argument("--benchmark", action="store_true", help="Run the 4 standard + 2 validation benchmark queries + global top-15")
    args = ap.parse_args()

    engine = BlastRadiusEngine()

    if args.benchmark:
        queries = [
            "Sundhedsloven § 157",
            "Retsplejeloven § 124",
            "Færdselsloven § 68 a",
            "Selskabsloven § 211",
            "Straffeloven § 289",
            "Miljøbeskyttelsesloven § 110",
        ]
        results = {}
        for q in queries:
            res = engine.query(q, verify_xml=not args.no_xml_verify)
            results[q] = res
            print_human_report(res)

        top15 = engine.top_sections_by_blast_radius(15)
        print("=== TOP 15 HIGHEST BLAST-RADIUS SECTIONS ACROSS ALL 10,142 INSTRUMENTS ===")
        for i, row in enumerate(top15, 1):
            print(
                f"  {i:2d}. {row['statute']} {row['section']} ({row['shortName']}): "
                f"{row['distinct_citing_instruments']} instruments "
                f"({row['distinct_enabling_indledning_instruments']} <Indledning>, {row['total_external_citations']} refs)"
            )

        out = {
            "generated_utc": datetime.now(timezone.utc).isoformat(),
            "corpus_documents": len(engine.docs_by_accn),
            "index_load_seconds": engine.load_seconds,
            "benchmarks": results,
            "top_15_highest_blast_radius_sections": top15,
        }
        BENCHMARK_OUT.write_text(json.dumps(out, ensure_ascii=False, indent=2), encoding="utf-8")
        print(f"\nSaved benchmark -> {BENCHMARK_OUT} ({BENCHMARK_OUT.stat().st_size / 1024:.1f} KB)")
        return

    if args.query:
        res = engine.query(args.query, verify_xml=not args.no_xml_verify)
        if args.json:
            print(json.dumps(res, ensure_ascii=False, indent=2))
        else:
            print_human_report(res)
    else:
        ap.print_help()


if __name__ == "__main__":
    main()
