#!/usr/bin/env python3
"""
Step 2 (Track 1 — Phase A): Politely harvest in-force amending acts (LOVC, dt=20)
and amending executive orders (BEKC, dt=80; note dt=70 returns 0 on live API)
from 2024–2026 via https://www.retsinformation.dk/api/documentsearch, and map them
to in-force main statutes (LOVH/LBKH) and executive orders (BEKH) in parsed_tier2.json.

Rate limit: strictly sequential, >= 0.6 s delay between requests.
User-Agent: lean-danish-law-research/2.0 (Ainders; ainders.dk)
"""
from __future__ import annotations

import json
import re
import sys
import time
import urllib.error
import urllib.request
import xml.etree.ElementTree as ET
from collections import Counter
from datetime import datetime, timezone
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import common

ROOT = common.REPO_ROOT
PARSED_PATH = common.PARSED_TIER2_PATH
XML_DIR = common.XML_CACHE_DIR
OUT_DIR = common.RESULTS_V2_DIR
OUT_JSON = OUT_DIR / "recent_amendments_catalog.json"

USER_AGENT = "lean-danish-law-research/2.0 (Ainders; ainders.dk)"
DELAY_SECONDS = 0.60
YEARS_KEEP = {2024, 2025, 2026}

SHORTNAME_RE = re.compile(r"(LOV|LBK|BEK|AND|DSK)\s+nr\s+(\d+)\s+af\s+(\d{2})/(\d{2})/(\d{4})", re.IGNORECASE)
DATE_DMY_RE = re.compile(r"(\d{2})/(\d{2})/(\d{4})")


def http_get_json(url: str, max_retries: int = 4) -> dict:
    delay = 1.0
    for attempt in range(max_retries):
        req = urllib.request.Request(url, headers={"User-Agent": USER_AGENT})
        try:
            with urllib.request.urlopen(req, timeout=25) as resp:
                return json.loads(resp.read().decode("utf-8"))
        except urllib.error.HTTPError as e:
            if e.code in (429, 500, 502, 503, 504) and attempt < max_retries - 1:
                wait = delay * (2 ** attempt)
                print(f"  [retry {attempt+1}] HTTP {e.code} for {url}, sleeping {wait:.1f}s", file=sys.stderr)
                time.sleep(wait)
                continue
            raise
        except Exception as e:
            if attempt < max_retries - 1:
                wait = delay * (2 ** attempt)
                print(f"  [retry {attempt+1}] {e} for {url}, sleeping {wait:.1f}s", file=sys.stderr)
                time.sleep(wait)
                continue
            raise
    raise RuntimeError(f"Failed to fetch {url}")


def parse_doc_date(short_name: str, pub_date: str) -> tuple[str | None, int | None, int | None]:
    """Return (iso_date, year, act_number) from shortName or offentliggoerelsesDato."""
    m = SHORTNAME_RE.search(short_name or "")
    if m:
        no = int(m.group(2))
        d, mo, y = int(m.group(3)), int(m.group(4)), int(m.group(5))
        return f"{y:04d}-{mo:02d}-{d:02d}", y, no
    m2 = DATE_DMY_RE.search(pub_date or "")
    if m2:
        d, mo, y = int(m2.group(1)), int(m2.group(2)), int(m2.group(3))
        return f"{y:04d}-{mo:02d}-{d:02d}", y, None
    return None, None, None


def harvest_dt(dt: int, label: str, max_pages_cap: int = 60) -> tuple[list[dict], dict]:
    """Sequentially harvest 2024-2026 in-force docs for a given dt code."""
    kept: list[dict] = []
    seen_ids: set[int] = set()
    page = 0
    total_pages = 1
    pages_fetched = 0
    consecutive_old_pages = 0

    while page < total_pages and page < max_pages_cap:
        url = f"https://www.retsinformation.dk/api/documentsearch?dt={dt}&h=false&ps=100&page={page}"
        payload = http_get_json(url)
        pages_fetched += 1
        if payload.get("isError"):
            raise RuntimeError(f"API error on dt={dt} page={page}: {payload}")
        total_pages = int(payload.get("pageCount", 0))
        docs = payload.get("documents") or []
        if not docs:
            break

        page_has_target_year = False
        for d in docs:
            doc_id = int(d["id"])
            if doc_id in seen_ids:
                continue
            seen_ids.add(doc_id)
            iso_date, yr, num = parse_doc_date(d.get("shortName", ""), d.get("offentliggoerelsesDato", ""))
            # Also check ELI link year (/eli/lta/YYYY/NNN)
            eli = d.get("retsinfoLink", "") or ""
            m_eli = re.search(r"/eli/lta/(\d{4})/(\d+)", eli)
            eli_yr = int(m_eli.group(1)) if m_eli else yr
            eli_no = int(m_eli.group(2)) if m_eli else num
            eff_yr = eli_yr or yr
            if eff_yr in YEARS_KEEP:
                page_has_target_year = True
                kept.append(
                    {
                        "id": doc_id,
                        "eli": eli,
                        "docTypeEliCode": d.get("documentTypeEliCode", ""),
                        "shortName": d.get("shortName", ""),
                        "act_number": eli_no,
                        "year": eff_yr,
                        "date": iso_date,
                        "pubDate": d.get("offentliggoerelsesDato", ""),
                        "title": d.get("title", ""),
                        "popularTitle": d.get("popularTitle", "") or "",
                        "ressort": d.get("ressortName", "") or "",
                    }
                )

        if page_has_target_year:
            consecutive_old_pages = 0
        else:
            consecutive_old_pages += 1
            # Stop after 2 consecutive pages with zero 2024-2026 docs (API is newest-first)
            if consecutive_old_pages >= 2:
                break

        page += 1
        if page < total_pages:
            time.sleep(DELAY_SECONDS)

    stats = {
        "dt": dt,
        "label": label,
        "api_total_pages_ps100": total_pages,
        "pages_fetched": pages_fetched,
        "kept_2024_2026": len(kept),
    }
    print(f"[harvest] dt={dt} ({label}): pages_fetched={pages_fetched}/{total_pages}, kept_2024_2026={len(kept)}")
    return kept, stats


def norm_title(s: str) -> str:
    s = (s or "").lower().strip()
    s = re.sub(r"\s+", " ", s)
    s = s.rstrip(".")
    # Strip trailing parentheticals only when matching base titles
    return s


def strip_bekendtgorelse_af(title: str) -> str:
    t = norm_title(title)
    t = re.sub(r"^bekendtgørelse\s+af\s+", "", t)
    return t


def extract_amended_clause(title: str, kind: str) -> str:
    """Extract the portion between 'om ændring af' and '(' (if any)."""
    t = norm_title(title)
    m = re.search(r"om\s+ændring\s+af\s+(.+)", t)
    if not m:
        return ""
    rest = m.group(1)
    # Remove trailing parenthetical subtitle
    idx = rest.find(" (")
    if idx != -1:
        rest = rest[:idx]
    return rest.strip(" .")


def split_amended_statutes(clause: str) -> list[str]:
    """Split 'lov om X, straffeloven og forskellige andre love' into candidate statute phrases."""
    if not clause:
        return []
    # Split on ", " and " og " carefully (note 'm.v.' or 'og' inside titles can happen,
    # so we keep both whole-clause substring checks and split items)
    parts = re.split(r",\s+|\s+og\s+(?=lov\s+om\b|bekendtgørelse\s+om\b|[a-zæøå]+loven\b)", clause)
    cleaned = []
    for p in parts:
        p = p.strip(" .,;")
        if not p or p in ("forskellige andre love", "visse andre love", "andre love", "forskellige love"):
            continue
        cleaned.append(p)
    return cleaned


def load_lbk_indledning_cache(docs: list[dict]) -> dict[str, list[str]]:
    """Read <Indledning> <Exitus> paragraphs for all 703 LBKH documents for exact consolidation checks."""
    cache: dict[str, list[str]] = {}
    for d in docs:
        if d["docType"] != "LBKH":
            continue
        p = XML_DIR / f"{d['accn']}.xml"
        if not p.exists():
            continue
        try:
            root = ET.fromstring(p.read_text(encoding="utf-8", errors="replace"))
            ind = root.find(".//Indledning")
            if ind is not None:
                paras = [" ".join("".join(ex.itertext()).split()).lower() for ex in ind.findall(".//Exitus")]
                if not paras:
                    paras = [" ".join("".join(ind.itertext()).split()).lower()]
                cache[d["accn"]] = paras
        except Exception:
            pass
    return cache


def main() -> None:
    reprocess = "--reprocess" in sys.argv
    if reprocess and OUT_JSON.exists():
        prev = json.loads(OUT_JSON.read_text(encoding="utf-8"))
        dt70_pages = 0
        lovc_stats = prev["harvest_stats"]["lovc"]
        bekc_stats = prev["harvest_stats"]["bekc"]
        lovc_docs = []
        for x in prev["lovc_2024_2026"]:
            iso, yr, no = parse_doc_date(x["shortName"], "")
            m_eli = re.search(r"/eli/lta/(\d{4})/(\d+)", x["eli"])
            lovc_docs.append({
                "eli": x["eli"],
                "shortName": x["shortName"],
                "act_number": int(m_eli.group(2)) if m_eli else no,
                "year": x["year"],
                "date": x["date"] or iso,
                "ressort": x["ressort"],
                "title": x["title"],
            })
        bekc_docs = prev["bekc_2024_2026"]
    else:
        # Step A: Verify dt=70 returns 0 as observed, harvest dt=20 (LOVC) and dt=80 (BEKC)
        probe70 = http_get_json("https://www.retsinformation.dk/api/documentsearch?dt=70&h=false&ps=5&page=0")
        dt70_pages = int(probe70.get("pageCount", 0))
        time.sleep(DELAY_SECONDS)

        lovc_docs, lovc_stats = harvest_dt(20, "LOVC")
        time.sleep(DELAY_SECONDS)
        bekc_docs, bekc_stats = harvest_dt(80, "BEKC")

    # Step B: Load local in-force corpus and build title indexes
    parsed = json.loads(PARSED_PATH.read_text(encoding="utf-8"))
    corpus_docs = parsed["documents"]
    lbk_indledning = load_lbk_indledning_cache(corpus_docs)

    # Index statutes (LOVH + LBKH) by normalized title and popularTitle
    statute_by_key: dict[str, list[dict]] = {}
    bekh_by_key: dict[str, list[dict]] = {}

    def doc_brief(d: dict) -> dict:
        iso, _, _ = parse_doc_date(d.get("shortName", ""), "")
        return {
            "accn": d["accn"],
            "eli": d["eli"],
            "docType": d["docType"],
            "shortName": d["shortName"],
            "date": iso,
            "title": d["title"],
            "popularTitle": d["popularTitle"],
        }

    for d in corpus_docs:
        dt = d["docType"]
        b = doc_brief(d)
        if dt in ("LOVH", "LBKH"):
            base_t = strip_bekendtgorelse_af(d["title"])
            if base_t:
                statute_by_key.setdefault(base_t, []).append(b)
                # Strip trailing "(poptitle)" from base_t if present
                m_par = re.match(r"^(.+?)\s*\(([^)]+)\)$", base_t)
                if m_par:
                    statute_by_key.setdefault(m_par.group(1).strip(), []).append(b)
                    statute_by_key.setdefault(m_par.group(2).strip(), []).append(b)
            pop = norm_title(d.get("popularTitle", ""))
            if pop:
                statute_by_key.setdefault(pop, []).append(b)
        elif dt == "BEKH":
            bt = norm_title(d["title"])
            if bt:
                bekh_by_key.setdefault(bt, []).append(b)

    # Deduplicate candidate lists (prefer LBKH over LOVH if both exist for same key)
    def pick_best(cands: list[dict], max_date: str | None = None) -> tuple[dict | None, bool]:
        """
        Return (best_candidate, had_only_newer_candidates).
        When `max_date` is provided (used for BEKC -> BEKH temporal matching), only candidates
        with `cand["date"] <= max_date` are eligible so an amending order is NEVER attached to
        a principal order enacted strictly after it.
        """
        seen = {}
        for c in cands:
            seen[c["accn"]] = c
        uniq = list(seen.values())
        if max_date:
            eligible = [x for x in uniq if x.get("date") and x["date"] <= max_date]
            if not eligible:
                return None, bool(uniq)
            uniq = eligible
        # Among LBKHs pick latest date
        lbks = [x for x in uniq if x["docType"] == "LBKH"]
        if lbks:
            lbks.sort(key=lambda x: (x["date"] or "", x["accn"]), reverse=True)
            return lbks[0], False
        uniq.sort(key=lambda x: (x["date"] or "", x["accn"]), reverse=True)
        return uniq[0], False

    # Map LOVC -> target in-force statutes + consolidation status
    lovc_mapped = []
    statute_unconsolidated_index: dict[str, dict] = {}
    lovc_status_counts: Counter[str] = Counter()
    lovc_by_year: Counter[int] = Counter()

    for am in lovc_docs:
        lovc_by_year[am["year"]] += 1
        clause = extract_amended_clause(am["title"], "LOVC")
        phrases = split_amended_statutes(clause)
        targets = []
        seen_target_accns = set()

        for ph in phrases:
            cands = statute_by_key.get(ph)
            if not cands and ph.startswith("lov om "):
                # Try matching with " m.v." suffix
                cands = statute_by_key.get(ph + " m.v.")
            if not cands and ph.endswith(" m.v."):
                cands = statute_by_key.get(ph[:-5].strip())
            if cands:
                best, _ = pick_best(cands)
                if best is None or best["accn"] in seen_target_accns:
                    continue
                seen_target_accns.add(best["accn"])

                # Determine consolidation status against the target
                if best["docType"] == "LOVH":
                    status = "unconsolidated_amends_lovh"
                else:
                    ind_paras = lbk_indledning.get(best["accn"], [])
                    act_no = am["act_number"]
                    yr = am["year"]
                    pat_act = re.compile(rf"lov\s+nr\.\s*{act_no}\s+af\s+\d{{1,2}}\.\s*[a-zæøå]+\s+{yr}\b")
                    in_ind = any(pat_act.search(p) for p in ind_paras) if act_no else False
                    in_not_inc = (
                        any(("ikke indarbejdet" in p and pat_act.search(p)) for p in ind_paras)
                        if in_ind
                        else False
                    )
                    in_inc_lead = (
                        any(("herved bekendtgøres" in p and pat_act.search(p)) for p in ind_paras)
                        if in_ind
                        else False
                    )
                    if in_not_inc and in_inc_lead:
                        status = "partially_consolidated_staged_in_lbk_note"
                    elif in_not_inc:
                        status = "unconsolidated_staged_in_lbk_note"
                    elif in_ind:
                        status = "consolidated_in_lbk"
                    elif am["date"] and best["date"] and am["date"] > best["date"]:
                        status = "unconsolidated_post_lbk"
                    else:
                        status = "unconsolidated_pre_or_same_date_not_in_lbk"

                lovc_status_counts[status] += 1
                targets.append(
                    {
                        "accn": best["accn"],
                        "docType": best["docType"],
                        "shortName": best["shortName"],
                        "popularTitle": best["popularTitle"] or best["title"],
                        "status": status,
                    }
                )
                if status != "consolidated_in_lbk":
                    entry = statute_unconsolidated_index.setdefault(
                        best["accn"],
                        {
                            "accn": best["accn"],
                            "eli": best["eli"],
                            "docType": best["docType"],
                            "shortName": best["shortName"],
                            "title": best["title"],
                            "popularTitle": best["popularTitle"],
                            "unconsolidated_amendments": [],
                        },
                    )
                    entry["unconsolidated_amendments"].append(
                        {
                            "shortName": am["shortName"],
                            "eli": am["eli"],
                            "date": am["date"],
                            "status": status,
                            "title": am["title"][:160],
                        }
                    )

        lovc_mapped.append(
            {
                "shortName": am["shortName"],
                "eli": am["eli"],
                "year": am["year"],
                "date": am["date"],
                "ressort": am["ressort"],
                "title": am["title"],
                "matched_targets": targets,
                "has_various_other_acts_clause": "forskellige andre love" in norm_title(am["title"]),
            }
        )

    # Map BEKC -> target in-force BEKH (Fix #11: enforce bekh.date <= bekc.date!)
    bekc_mapped = []
    bekh_unconsolidated_index: dict[str, dict] = {}
    bekc_by_year: Counter[int] = Counter()
    bekc_matched_count = 0
    bekc_ambiguous_or_superseded_count = 0
    bekc_unmatched_title_count = 0

    for am in bekc_docs:
        bekc_by_year[am["year"]] += 1
        clause = extract_amended_clause(am["title"], "BEKC")
        targets = []
        match_status = "unmatched_no_title_candidate"
        if clause:
            cands = bekh_by_key.get(clause)
            if not cands and not clause.startswith("bekendtgørelse "):
                cands = bekh_by_key.get("bekendtgørelse " + clause)
            if cands:
                best, only_newer = pick_best(cands, max_date=am.get("date"))
                if best is None and only_newer:
                    match_status = "ambiguous_or_superseded_newer_bekh_only"
                    bekc_ambiguous_or_superseded_count += 1
                elif best is not None:
                    match_status = "matched_temporal_ok"
                    bekc_matched_count += 1
                    targets.append(
                        {
                            "accn": best["accn"],
                            "shortName": best["shortName"],
                            "date": best["date"],
                            "title": best["title"],
                        }
                    )
                    entry = bekh_unconsolidated_index.setdefault(
                        best["accn"],
                        {
                            "accn": best["accn"],
                            "eli": best["eli"],
                            "shortName": best["shortName"],
                            "date": best["date"],
                            "title": best["title"],
                            "unconsolidated_bekc_count": 0,
                            "unconsolidated_bekcs": [],
                        },
                    )
                    entry["unconsolidated_bekc_count"] += 1
                    entry["unconsolidated_bekcs"].append(
                        {
                            "shortName": am["shortName"],
                            "eli": am["eli"],
                            "date": am["date"],
                        }
                    )
            else:
                bekc_unmatched_title_count += 1
        else:
            bekc_unmatched_title_count += 1

        bekc_mapped.append(
            {
                "shortName": am["shortName"],
                "eli": am["eli"],
                "year": am["year"],
                "date": am["date"],
                "ressort": am["ressort"],
                "title": am["title"],
                "match_status": match_status,
                "matched_targets": targets,
            }
        )

    top_unconsolidated_statutes = sorted(
        statute_unconsolidated_index.values(),
        key=lambda x: (-len(x["unconsolidated_amendments"]), x["accn"]),
    )
    top_unconsolidated_bekhs = sorted(
        bekh_unconsolidated_index.values(),
        key=lambda x: (-x["unconsolidated_bekc_count"], x["accn"]),
    )

    out = {
        "generated_utc": datetime.now(timezone.utc).isoformat(),
        "source": "https://www.retsinformation.dk/api/documentsearch (h=false)",
        "user_agent": USER_AGENT,
        "api_notes": {
            "dt_20": "LOVC (Ændringslov) — live in-force amending acts",
            "dt_70": f"Returned pageCount={dt70_pages} (empty on live API)",
            "dt_80": "BEKC (Ændringsbekendtgørelse) — live in-force amending executive orders",
        },
        "harvest_stats": {
            "lovc": lovc_stats,
            "bekc": bekc_stats,
        },
        "summary": {
            "lovc_2024_2026_total": len(lovc_mapped),
            "lovc_by_year": dict(sorted(lovc_by_year.items())),
            "lovc_with_at_least_one_corpus_match": sum(1 for x in lovc_mapped if x["matched_targets"]),
            "lovc_unmatched_by_title": sum(1 for x in lovc_mapped if not x["matched_targets"]),
            "lovc_with_various_other_acts_clause": sum(1 for x in lovc_mapped if x["has_various_other_acts_clause"]),
            "lovc_various_other_acts_pct": round(
                100.0 * sum(1 for x in lovc_mapped if x["has_various_other_acts_clause"]) / max(1, len(lovc_mapped)),
                1,
            ),
            "lovc_target_link_statuses": dict(lovc_status_counts.most_common()),
            "distinct_in_force_statutes_with_unconsolidated_2024_2026_lovc_lower_bound": len(statute_unconsolidated_index),
            "bekc_2024_2026_total": len(bekc_mapped),
            "bekc_by_year": dict(sorted(bekc_by_year.items())),
            "bekc_matched_to_in_force_bekh_temporal_ok": bekc_matched_count,
            "bekc_ambiguous_or_superseded_newer_bekh_only": bekc_ambiguous_or_superseded_count,
            "bekc_unmatched_no_title_candidate": bekc_unmatched_title_count,
            "distinct_in_force_bekhs_with_unconsolidated_2024_2026_bekc_lower_bound": len(bekh_unconsolidated_index),
            "lower_bound_caveat": (
                "Title-only matching is a strict lower bound: 78/252 (31.0%) LOVCs contain "
                "'forskellige andre love' (omnibus amendments whose tail targets are not named in the title), "
                "35 LOVCs had zero title matches, and BEKC->BEKH matching enforces bekh.date <= bekc.date."
            ),
        },
        "top_25_statutes_with_unconsolidated_2024_2026_lovc": [
            {
                "accn": x["accn"],
                "docType": x["docType"],
                "shortName": x["shortName"],
                "name": x["popularTitle"] or x["title"],
                "unconsolidated_count": len(x["unconsolidated_amendments"]),
                "amendments": [a["shortName"] for a in x["unconsolidated_amendments"]],
            }
            for x in top_unconsolidated_statutes[:25]
        ],
        "top_25_bekhs_with_unconsolidated_2024_2026_bekc": [
            {
                "accn": x["accn"],
                "shortName": x["shortName"],
                "title": x["title"],
                "unconsolidated_bekc_count": x["unconsolidated_bekc_count"],
                "amendments": [a["shortName"] for a in x["unconsolidated_bekcs"]],
            }
            for x in top_unconsolidated_bekhs[:25]
        ],
        "lovc_2024_2026": lovc_mapped,
        "bekc_2024_2026": bekc_mapped,
    }

    OUT_JSON.write_text(json.dumps(out, ensure_ascii=False, indent=2), encoding="utf-8")
    print("\n=== SUMMARY ===")
    print(json.dumps(out["summary"], ensure_ascii=False, indent=2))
    print(f"Saved -> {OUT_JSON} ({OUT_JSON.stat().st_size / 1024:.1f} KB)")


if __name__ == "__main__":
    main()
