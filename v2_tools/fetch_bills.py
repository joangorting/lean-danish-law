#!/usr/bin/env python3
"""
Polite, sequential fetcher for live 2026 Folketinget bills (LSF - Lovforslag som fremsat).

Sources:
  - Retsinformation ELI XML: https://www.retsinformation.dk/eli/ft/{accn}/xml
  - Folketinget Open Data API: https://oda.ft.dk/api/Sag (for status/metadata verification)

Respects >= 0.8s sequential delay between all network requests and uses the required
User-Agent: "lean-danish-law-research/2.0 (Ainders; ainders.dk)".
"""
from __future__ import annotations

import hashlib
import json
import sys
import time
import urllib.error
import urllib.request
import xml.etree.ElementTree as ET
from datetime import datetime, timezone
from pathlib import Path

TRACK_DIR = Path(__file__).resolve().parent
CACHE_DIR = TRACK_DIR / "bills_cache"
MANIFEST_PATH = CACHE_DIR / "manifest.json"

USER_AGENT = "lean-danish-law-research/2.0 (Ainders; ainders.dk)"
DELAY_SECONDS = 0.8  # Strictly >= 0.5 s

# Diverse set of 10 recent 2026-27 session (samling 2026/1) bills:
# Mix of major omnibus amending bills (Justitsministeriet, Skatteministeriet, Erhvervsministeriet,
# Transportministeriet, Social- og Boligministeriet, Udlændinge- og Integrationsministeriet)
# and brand-new standalone acts (AI-systemer, Medieombudsmanden).
# Fallback candidates included in case a brand-new bill's XML is not yet published on Retsinformation.
CANDIDATE_BILLS = [
    ("202612L00019", "L 19"),   # Færdselsloven + syn (vanvidskørsel / sanktioner)
    ("202612L00082", "L 82"),   # Momsloven, forbrugsafgifter, spiritusafgiftsloven
    ("202612L00083", "L 83"),   # Lov om Medieombudsmanden (new standalone act)
    ("202612L00089", "L 89"),   # Lov om socialtilsyn og forskellige andre love
    ("202612L00099", "L 99"),   # Lov om offentlige myndigheders udvikling og anvendelse af AI-systemer (new act)
    ("202612L00102", "L 102"),  # Retsplejeloven og forskellige andre love
    ("202612L00103", "L 103"),  # Skibes besætning, sikkerhed til søs, søloven m.v.
    ("202612L00106", "L 106"),  # Fondsmæglerselskaber, investeringsservice m.v. (financial omnibus)
    ("202612L00110", "L 110"),  # Hjemrejseloven og udlændingeloven
    ("202612L00111", "L 111"),  # Straffeloven og EU-parlamentsvalgloven
    # Fallbacks if any of the above lacks full XML yet:
    ("202612L00108", "L 108"),  # Planloven og lov om boligforhold
    ("202612L00109", "L 109"),  # Militær straffelov og militær retsplejelov
    ("202612L00017", "L 17"),   # Ekspropriationsproceslov
    ("202612L00063", "L 63"),   # Aktiv socialpolitik, sygedagpenge, social pension m.v.
]


def http_get(url: str, accept: str = "*/*", max_retries: int = 3) -> bytes:
    delay = 1.0
    for attempt in range(max_retries):
        req = urllib.request.Request(
            url,
            headers={"User-Agent": USER_AGENT, "Accept": accept},
        )
        try:
            with urllib.request.urlopen(req, timeout=30) as resp:
                return resp.read()
        except urllib.error.HTTPError as e:
            if e.code in (429, 500, 502, 503, 504) and attempt < max_retries - 1:
                wait = delay * (2 ** attempt)
                print(f"  [retry {attempt+1}] HTTP {e.code} for {url}, sleeping {wait:.1f}s", file=sys.stderr)
                time.sleep(wait)
                continue
            raise
    raise RuntimeError(f"Failed to fetch {url}")


def extract_meta(xml_bytes: bytes) -> dict:
    root = ET.fromstring(xml_bytes)
    meta = root.find("Meta")
    def get_text(tag: str) -> str:
        if meta is None:
            return ""
        el = meta.find(tag)
        return (el.text or "").strip() if el is not None else ""

    has_body = root.find("DokumentIndhold") is not None
    # Count Lovforslag body vs Bemaerkninger
    lovtekst_el = root.find(".//Lovtekst")
    has_lovtekst = lovtekst_el is not None
    return {
        "accn": get_text("AccessionNumber"),
        "documentType": get_text("DocumentType"),
        "title": get_text("DocumentTitle"),
        "year": get_text("Year"),
        "number": get_text("Number"),
        "session": get_text("ParliamentarySession"),
        "dateOfIntroduction": get_text("DateOfIntroduction"),
        "dateOfFirstReading": get_text("DateOfFirstReading"),
        "introducedBy": get_text("IntroducedBy"),
        "status": get_text("Status"),
        "hasDokumentIndhold": has_body,
        "hasLovtekst": has_lovtekst,
    }


def fetch_oda_metadata(bill_nr: str) -> dict | None:
    encoded = bill_nr.replace(" ", "%20")
    url = (
        f"https://oda.ft.dk/api/Sag?"
        f"$filter=typeid%20eq%203%20and%20periodeid%20eq%20168%20and%20nummer%20eq%20'{encoded}'"
        f"&$top=1"
    )
    try:
        raw = http_get(url, accept="application/json")
        data = json.loads(raw.decode("utf-8"))
        vals = data.get("value", [])
        if vals:
            s = vals[0]
            return {
                "oda_sag_id": s.get("id"),
                "nummer": s.get("nummer"),
                "statusid": s.get("statusid"),
                "opdateringsdato": s.get("opdateringsdato"),
                "titel": s.get("titel"),
                "titelkort": s.get("titelkort"),
                "resume": s.get("resume"),
            }
    except Exception as e:
        print(f"  [WARN] ODA lookup failed for {bill_nr}: {e}", file=sys.stderr)
    return None


def main(target_count: int = 10) -> None:
    CACHE_DIR.mkdir(parents=True, exist_ok=True)
    fetched: list[dict] = []

    for accn, bill_nr in CANDIDATE_BILLS:
        if len(fetched) >= target_count:
            break
        xml_path = CACHE_DIR / f"{accn}.xml"
        eli = f"/eli/ft/{accn}"
        xml_url = f"https://www.retsinformation.dk{eli}/xml"

        if xml_path.exists():
            raw = xml_path.read_bytes()
            print(f"[cached] {bill_nr} ({accn}) -> {len(raw):,} bytes")
        else:
            print(f"[fetch]  {bill_nr} ({accn}) from {xml_url} ...")
            try:
                raw = http_get(xml_url, accept="application/xml")
                time.sleep(DELAY_SECONDS)
            except Exception as e:
                print(f"  [skip] {bill_nr} ({accn}): {e}", file=sys.stderr)
                time.sleep(DELAY_SECONDS)
                continue
            if b"<DokumentIndhold" not in raw:
                print(f"  [skip] {bill_nr} ({accn}): no <DokumentIndhold> in XML", file=sys.stderr)
                continue
            xml_path.write_bytes(raw)
            print(f"  -> saved {len(raw):,} bytes")

        meta = extract_meta(raw)
        oda_meta = fetch_oda_metadata(bill_nr)
        time.sleep(DELAY_SECONDS)

        sha = hashlib.sha256(raw).hexdigest()
        entry = {
            "bill_nr": bill_nr,
            "accn": accn,
            "eli": eli,
            "xml_url": xml_url,
            "filename": xml_path.name,
            "bytes": len(raw),
            "sha256": sha,
            "fetched_utc": datetime.now(timezone.utc).isoformat(),
            "retsinfo_meta": meta,
            "oda_meta": oda_meta,
        }
        fetched.append(entry)

    manifest = {
        "created_utc": datetime.now(timezone.utc).isoformat(),
        "user_agent": USER_AGENT,
        "delay_seconds": DELAY_SECONDS,
        "bill_count": len(fetched),
        "bills": fetched,
    }
    MANIFEST_PATH.write_text(json.dumps(manifest, ensure_ascii=False, indent=2), encoding="utf-8")
    print(f"\n[done] Cached {len(fetched)} bills -> {MANIFEST_PATH}")
    total_bytes = sum(b["bytes"] for b in fetched)
    print(f"Total XML size: {total_bytes / (1024 * 1024):.2f} MB")


if __name__ == "__main__":
    main(10)
