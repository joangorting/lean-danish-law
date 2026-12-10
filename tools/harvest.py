#!/usr/bin/env python3
"""
Respectful, resumable Retsinformation.dk catalog & Lex Dania XML harvester.

Uses only official public endpoints (retsinformation.dk/api/documentsearch and
retsinformation.dk/eli/.../xml). Laws and statutory consolidations are exempt from
copyright under § 9 of the Danish Copyright Act (Ophavsretsloven).
"""
from __future__ import annotations

import argparse
import hashlib
import json
import os
import re
import sys
import time
import urllib.error
import urllib.request
import xml.etree.ElementTree as ET
from datetime import datetime, timezone
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DATA_DIR = ROOT / "data"
XML_DIR = DATA_DIR / "xml_cache"
HTML_FALLBACK_DIR = DATA_DIR / "html_fallback"
CATALOG_PATH = DATA_DIR / "catalog.json"
MANIFEST_PATH = DATA_DIR / "manifest.json"

USER_AGENT = "lean-danish-law/0.1 (open-source formal verification research; contact: ainders.dk)"

# Core landmark Danish acts prioritized for Phase 1 pilot
PILOT_PRIORITY_TERMS = [
    "grundlov",
    "straffelov",
    "retsplejelov",
    "forvaltningslov",
    "offentlighed i forvaltningen",
    "social service",
    "barnets lov",
    "selskabslov",
    "ferielov",
    "funktionærlov",
    "købelov",
    "aftaler",
    "ophavsret",
    "databeskyttelse",
    "miljøbeskyttelse",
    "planlægning",
    "ligningslov",
    "kildeskattelov",
    "merværdiafgift",
    "skatteforvaltningslov",
    "sundhedslov",
    "folkeskolen",
    "færdselslov",
    "lejelov",
    "udlændingelov",
    "konkurslov",
    "erstatningsansvar",
    "forældelse",
    "markedsføring",
    "konkurrencelov",
    "arbejdsmiljø",
    "aktiv socialpolitik",
    "aktiv beskæftigelsesindsats",
    "sygedagpenge",
    "arbejdsløshedsforsikring",
    "social pension",
    "boligstøtte",
    "kommunernes styrelse",
    "personregistrering",
    "ægtefællers økonomiske",
    "arvelov",
    "forældreansvarslov",
    "tinglysningslov",
    "finansiel virksomhed",
    "hvidvask",
    "bogføringslov",
    "årsregnskabslov",
    "betalinger",
    "værdipapirhandel",
    "kapitalmarkeder",
    "udbudslov",
    "byggelov",
    "naturbeskyttelse",
    "vandforsyning",
    "elforsyning",
    "varmeforsyning",
    "klimalov",
    "jernbanelov",
    "luftfart",
    "sølov",
    "politiloven",
    "politiets virksomhed",
    "våben",
    "euforiserende",
    "spil",
    "alkohol",
    "tobak",
    "fødevarer",
    "dyrevelfærd",
    "lægemidler",
    "autorisation af sundhedspersoner",
    "psykiatrilov",
    "tvang i psykiatrien",
    "universiteter",
    "uddannelsesstøtte",
    "dagtilbud",
    "frihedsstraf",
    "straffuldbyrdelse",
    "skatteindberetningslov",
    "selskabsskattelov",
    "personskattelov",
    "ejendomsskattelov",
    "ejendomsvurderingslov",
]


def http_get(url: str, max_retries: int = 4) -> bytes:
    delay = 1.0
    for attempt in range(max_retries):
        req = urllib.request.Request(url, headers={"User-Agent": USER_AGENT})
        try:
            with urllib.request.urlopen(req, timeout=25) as resp:
                return resp.read()
        except urllib.error.HTTPError as e:
            if e.code in (429, 500, 502, 503, 504) and attempt < max_retries - 1:
                wait = delay * (2 ** attempt)
                print(f"  [retry {attempt+1}] HTTP {e.code} for {url}, sleeping {wait:.1f}s...", file=sys.stderr)
                time.sleep(wait)
                continue
            raise
        except Exception as e:
            if attempt < max_retries - 1:
                wait = delay * (2 ** attempt)
                print(f"  [retry {attempt+1}] {e} for {url}, sleeping {wait:.1f}s...", file=sys.stderr)
                time.sleep(wait)
                continue
            raise
    raise RuntimeError(f"Failed to fetch {url}")


def harvest_catalog(doc_types: list[int], delay: float = 0.25, catalog_path: Path = CATALOG_PATH) -> None:
    DATA_DIR.mkdir(parents=True, exist_ok=True)
    all_docs: dict[int, dict] = {}

    for dt in doc_types:
        page = 0
        total_pages = 1
        fetched_dt = 0
        while page < total_pages:
            url = f"https://www.retsinformation.dk/api/documentsearch?dt={dt}&h=false&ps=100&page={page}"
            raw = http_get(url)
            payload = json.loads(raw.decode("utf-8"))
            if payload.get("isError"):
                raise RuntimeError(f"API error on dt={dt} page={page}: {payload}")
            total_pages = int(payload.get("pageCount", 0))
            docs = payload.get("documents", [])
            for d in docs:
                doc_id = int(d["id"])
                all_docs[doc_id] = {
                    "id": doc_id,
                    "shortName": d.get("shortName", ""),
                    "title": d.get("title", ""),
                    "popularTitle": d.get("popularTitle", "") or "",
                    "ressortName": d.get("ressortName", "") or "",
                    "documentType": d.get("documentType", ""),
                    "documentTypeEliCode": d.get("documentTypeEliCode", ""),
                    "retsinfoLink": d.get("retsinfoLink", ""),
                    "offentliggoerelsesDato": d.get("offentliggoerelsesDato", ""),
                    "dtQuery": dt,
                }
                fetched_dt += 1
            page += 1
            if page < total_pages:
                time.sleep(delay)
        print(f"[catalog] dt={dt}: {fetched_dt} valid documents across {total_pages} pages")

    sorted_docs = sorted(all_docs.values(), key=lambda x: (x["documentTypeEliCode"], x["retsinfoLink"], x["id"]))
    out = {
        "snapshot_utc": datetime.now(timezone.utc).isoformat(),
        "source": "https://www.retsinformation.dk/api/documentsearch (h=false)",
        "doc_types": doc_types,
        "count": len(sorted_docs),
        "documents": sorted_docs,
    }
    raw_json = json.dumps(out, ensure_ascii=False, indent=2).encode("utf-8")
    catalog_path.write_bytes(raw_json)
    h = hashlib.sha256(raw_json).hexdigest()
    catalog_path.with_suffix(".sha256").write_text(f"{h}  {catalog_path.name}\n", encoding="utf-8")
    print(f"[catalog] Saved {len(sorted_docs)} documents -> {catalog_path} (sha256={h[:16]}...)")


def select_pilot_docs(docs: list[dict], limit: int) -> list[dict]:
    scored: list[tuple[int, dict]] = []
    for d in docs:
        hay = (d["title"] + " " + d["popularTitle"]).lower()
        score = 0
        if d["popularTitle"]:
            score += 50
        if d["documentTypeEliCode"] == "LBKH":
            score += 20
        for term in PILOT_PRIORITY_TERMS:
            if term in hay:
                score += 100
                break
        # Prefer landmark acts over niche amendment/special acts
        if "færøerne" in hay or "grønland" in hay:
            score -= 60
        scored.append((score, d))

    scored.sort(key=lambda pair: (-pair[0], pair[1]["retsinfoLink"]))
    return [d for _, d in scored[:limit]]


def http_post_json(url: str, max_retries: int = 4) -> bytes:
    delay = 1.0
    for attempt in range(max_retries):
        req = urllib.request.Request(
            url,
            data=b"{}",
            method="POST",
            headers={
                "User-Agent": USER_AGENT,
                "Accept": "application/json",
                "Content-Type": "application/json",
            },
        )
        try:
            with urllib.request.urlopen(req, timeout=25) as resp:
                return resp.read()
        except urllib.error.HTTPError as e:
            if e.code in (429, 500, 502, 503, 504) and attempt < max_retries - 1:
                wait = delay * (2 ** attempt)
                print(f"  [retry {attempt+1}] HTTP {e.code} POST {url}, sleeping {wait:.1f}s...", file=sys.stderr)
                time.sleep(wait)
                continue
            raise
        except Exception as e:
            if attempt < max_retries - 1:
                wait = delay * (2 ** attempt)
                print(f"  [retry {attempt+1}] {e} POST {url}, sleeping {wait:.1f}s...", file=sys.stderr)
                time.sleep(wait)
                continue
            raise
    raise RuntimeError(f"Failed to POST {url}")


def has_xml_body(xml_bytes: bytes) -> bool:
    return b"<DokumentIndhold" in xml_bytes or b"<Paragraf" in xml_bytes


def fetch_html_fallback(eli: str, accn: str) -> dict | None:
    HTML_FALLBACK_DIR.mkdir(parents=True, exist_ok=True)
    url = f"https://www.retsinformation.dk/api/document{eli}"
    raw = http_post_json(url)
    # Verify valid JSON with documentHtml
    parsed = json.loads(raw.decode("utf-8"))
    if isinstance(parsed, list) and parsed:
        doc_obj = parsed[0]
    elif isinstance(parsed, dict):
        doc_obj = parsed
    else:
        return None
    if not doc_obj.get("documentHtml"):
        return None
    fname = f"{accn}.json"
    tmp = HTML_FALLBACK_DIR / (fname + ".tmp")
    tmp.write_bytes(raw)
    os.replace(tmp, HTML_FALLBACK_DIR / fname)
    return {
        "html_fallback": fname,
        "html_fallback_bytes": len(raw),
        "html_fallback_sha256": hashlib.sha256(raw).hexdigest(),
    }


def extract_accn(xml_bytes: bytes) -> str:
    try:
        root = ET.fromstring(xml_bytes)
        el = root.find(".//Meta/AccessionNumber")
        if el is not None and el.text:
            return el.text.strip()
    except Exception:
        pass
    m = re.search(rb"<AccessionNumber>([^<]+)</AccessionNumber>", xml_bytes)
    return m.group(1).decode("ascii", errors="ignore").strip() if m else ""


def fetch_xmls(mode: str, limit: int | None, delay: float = 0.25, catalog_path: Path = CATALOG_PATH) -> None:
    if not catalog_path.exists():
        raise SystemExit(f"Catalog {catalog_path} not found. Run `harvest.py catalog` first.")
    catalog = json.loads(catalog_path.read_text(encoding="utf-8"))
    docs = catalog["documents"]
    if mode == "pilot":
        selected = select_pilot_docs(docs, limit or 100)
    else:
        selected = docs[:limit] if limit else docs

    XML_DIR.mkdir(parents=True, exist_ok=True)
    manifest: dict[str, dict] = {}
    if MANIFEST_PATH.exists():
        old = json.loads(MANIFEST_PATH.read_text(encoding="utf-8"))
        for entry in old.get("files", []):
            manifest[entry["retsinfoLink"]] = entry

    downloaded = 0
    cached = 0
    errors = []

    print(f"[fetch] Target: {len(selected)} documents (mode={mode}, delay={delay}s)")
    for idx, d in enumerate(selected, 1):
        eli = d["retsinfoLink"]
        existing = manifest.get(eli)
        if existing and (XML_DIR / existing["filename"]).exists():
            cached += 1
            continue

        xml_url = f"https://www.retsinformation.dk{eli}/xml"
        try:
            raw = http_get(xml_url)
            accn = extract_accn(raw) or f"DOC_{d['id']}"
            fname = f"{accn}.xml"
            tmp = XML_DIR / (fname + ".tmp")
            tmp.write_bytes(raw)
            os.replace(tmp, XML_DIR / fname)
            sha = hashlib.sha256(raw).hexdigest()
            manifest[eli] = {
                "id": d["id"],
                "accn": accn,
                "retsinfoLink": eli,
                "documentType": d["documentType"],
                "documentTypeEliCode": d["documentTypeEliCode"],
                "shortName": d["shortName"],
                "title": d["title"],
                "popularTitle": d["popularTitle"],
                "ressortName": d["ressortName"],
                "filename": fname,
                "bytes": len(raw),
                "sha256": sha,
                "has_xml_body": has_xml_body(raw),
                "fetched_utc": datetime.now(timezone.utc).isoformat(),
            }
            if not manifest[eli]["has_xml_body"]:
                time.sleep(delay)
                try:
                    fb = fetch_html_fallback(eli, accn)
                    if fb:
                        manifest[eli].update(fb)
                except Exception as fb_err:
                    print(f"  [WARN] html_fallback failed for {eli}: {fb_err}", file=sys.stderr)
            downloaded += 1
            if downloaded % 20 == 0 or idx == len(selected):
                print(f"  [{idx}/{len(selected)}] downloaded={downloaded} cached={cached} last={accn} ({len(raw)//1024} KB)")
            time.sleep(delay)
        except Exception as e:
            print(f"  [ERROR] {eli}: {e}", file=sys.stderr)
            errors.append({"retsinfoLink": eli, "error": str(e)})
            time.sleep(delay * 2)

        # Checkpoint manifest every 25 downloads
        if downloaded > 0 and downloaded % 25 == 0:
            _write_manifest(manifest, errors)

    _write_manifest(manifest, errors)
    print(f"[fetch] Done. downloaded={downloaded}, cached={cached}, errors={len(errors)}, total_manifest={len(manifest)}")


def _write_manifest(manifest: dict[str, dict], errors: list[dict]) -> None:
    files = sorted(manifest.values(), key=lambda x: (x["accn"], x["retsinfoLink"]))
    out = {
        "updated_utc": datetime.now(timezone.utc).isoformat(),
        "count": len(files),
        "error_count": len(errors),
        "errors": errors,
        "files": files,
    }
    tmp = MANIFEST_PATH.with_suffix(".json.tmp")
    tmp.write_text(json.dumps(out, ensure_ascii=False, indent=2), encoding="utf-8")
    os.replace(tmp, MANIFEST_PATH)


def backfill_html_fallbacks(delay: float = 0.25) -> None:
    if not MANIFEST_PATH.exists():
        raise SystemExit("No manifest.json found.")
    old = json.loads(MANIFEST_PATH.read_text(encoding="utf-8"))
    manifest = {e["retsinfoLink"]: e for e in old.get("files", [])}
    errors = list(old.get("errors", []))
    fetched = 0
    checked = 0
    for eli, entry in manifest.items():
        p = XML_DIR / entry["filename"]
        if not p.exists():
            continue
        raw = p.read_bytes()
        entry["has_xml_body"] = has_xml_body(raw)
        if not entry["has_xml_body"]:
            checked += 1
            fb_name = entry.get("html_fallback")
            if fb_name and (HTML_FALLBACK_DIR / fb_name).exists():
                continue
            try:
                fb = fetch_html_fallback(eli, entry["accn"])
                if fb:
                    entry.update(fb)
                    fetched += 1
                    print(f"  [fallback] {entry['accn']} ({entry.get('popularTitle') or entry['shortName']}) -> {fb['html_fallback_bytes']//1024} KB")
                time.sleep(delay)
            except Exception as e:
                print(f"  [ERROR] fallback {eli}: {e}", file=sys.stderr)
                errors.append({"retsinfoLink": eli, "error": f"fallback: {e}"})
                time.sleep(delay * 2)
    _write_manifest(manifest, errors)
    print(f"[backfill] Done. metadata_only={checked}, fetched_fallback={fetched}")


def main() -> None:
    ap = argparse.ArgumentParser()
    sub = ap.add_subparsers(dest="cmd", required=True)

    p_cat = sub.add_parser("catalog")
    p_cat.add_argument("--types", default="10,30,40", help="Comma-separated dt codes (10=LOVH, 30=LBKH, 40=DSKH, 60=BEKH, 100=ANDH)")
    p_cat.add_argument("--delay", type=float, default=0.25)
    p_cat.add_argument("--catalog", type=Path, default=CATALOG_PATH)

    p_fetch = sub.add_parser("fetch")
    p_fetch.add_argument("--mode", choices=["pilot", "all"], default="pilot")
    p_fetch.add_argument("--limit", type=int, default=0, help="0 means no limit when mode=all (120 default for pilot)")
    p_fetch.add_argument("--delay", type=float, default=0.25)
    p_fetch.add_argument("--catalog", type=Path, default=CATALOG_PATH)

    p_fb = sub.add_parser("backfill-html")
    p_fb.add_argument("--delay", type=float, default=0.25)

    args = ap.parse_args()
    if args.cmd == "catalog":
        dts = [int(x.strip()) for x in args.types.split(",") if x.strip()]
        harvest_catalog(dts, delay=args.delay, catalog_path=args.catalog)
    elif args.cmd == "fetch":
        lim = args.limit if args.limit > 0 else (120 if args.mode == "pilot" else None)
        fetch_xmls(args.mode, lim, delay=args.delay, catalog_path=args.catalog)
    elif args.cmd == "backfill-html":
        backfill_html_fallbacks(delay=args.delay)


if __name__ == "__main__":
    main()
