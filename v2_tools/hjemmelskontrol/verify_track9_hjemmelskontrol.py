#!/usr/bin/env python3
"""
Hardened, strictly READ-ONLY deterministic verifier for Track 9 (`DkHjemmel`).

Addresses every Wave 2 audit finding (Fable #1–3, Astra #1–4 & #15–16, Neon Blind Spot D):
  - ZERO bare `assert` statements (safe even under `python3 -O`).
  - Strictly READ-ONLY (never mutates `results/v2/` or `DkHjemmel/`).
  - Portable paths via `v2_tools/common.py` (zero machine-specific hardcoded paths).
  - Independent 20-case raw-XML spot-check verifying full paragraph number + letter,
    explicit `stk.` citation, law citation, `repealed_stk` branch, AND independent raw-XML
    re-derivation of original commencement date / deferred amendments / transitional savings
    / stk. renumberings (does NOT blindly trust producer's `temporal_category`).
  - Full structural sync check between `results/v2/hjemmelskontrol_audit_results.json`,
    ALL `DkHjemmel/Acts/Act_*.lean` fault theorems, and (when `data/parsed_tier2.json` is
    present) every Act's BST against Layer 1 paragraph tables.
  - `#print axioms` audit across **ALL** generated theorems in `DkHjemmel` (not 6 hardcoded).
  - Exact `decide` refutation verification for all 3 negative kernel tamper controls.
  - `--ci` portable mode works cleanly without gitignored `data/xml_cache/` or `data/parsed_tier2.json`.
"""
from __future__ import annotations

import argparse
import html as html_lib
import json
import re
import subprocess
import sys
import xml.etree.ElementTree as ET
from datetime import date
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE.parent))
import common  # noqa: E402
import track9_hjemmel as t9  # noqa: E402

REPO_ROOT = common.REPO_ROOT
AUDIT_JSON = common.RESULTS_V2_DIR / "hjemmelskontrol_audit_results.json"
LEAN_DIR = REPO_ROOT / "DkHjemmel"
XML_DIR = common.XML_CACHE_DIR
HTML_FB_DIR = common.HTML_FALLBACK_DIR
MANIFEST_PATH = common.MANIFEST_TIER2_PATH
PARSED_PATH = common.PARSED_TIER2_PATH

ALLOWED_AXIOMS = {"propext", "Classical.choice", "Quot.sound"}
RE_KERNEL_DECIDE_FALSE = re.compile(
    r"Tactic [`']decide[`'] proved that the proposition\s+.+?\s+is false", re.S
)
RE_RANGE_HDR = re.compile(
    r"^§§?\s*(\d+)(?:\s*([a-zæøå]))?\s*[-–—]\s*(\d+)(?:\s*([a-zæøå]))?\.?$",
    re.I,
)


def fail(msg: str) -> None:
    print(f"[FAIL] {msg}", file=sys.stderr)
    raise SystemExit(1)


def ok(msg: str) -> None:
    print(f"[PASS] {msg}")


def require(cond: bool, msg: str) -> None:
    if not cond:
        fail(msg)


def strip_lean_comments_and_strings(raw: str) -> str:
    out: list[str] = []
    i = 0
    n = len(raw)
    depth = 0
    in_str = False
    while i < n:
        ch = raw[i]
        nxt = raw[i + 1] if i + 1 < n else ""
        if depth > 0:
            if ch == "/" and nxt == "-":
                depth += 1
                i += 2
            elif ch == "-" and nxt == "/":
                depth -= 1
                i += 2
            else:
                if ch == "\n":
                    out.append("\n")
                i += 1
        elif in_str:
            if ch == "\\" and i + 1 < n:
                i += 2
            elif ch == '"':
                in_str = False
                out.append('"')
                i += 1
            else:
                i += 1
        else:
            if ch == "/" and nxt == "-":
                depth = 1
                i += 2
            elif ch == "-" and nxt == "-":
                while i < n and raw[i] != "\n":
                    i += 1
            elif ch == '"':
                in_str = True
                out.append('"')
                i += 1
            else:
                out.append(ch)
                i += 1
    return "".join(out)


def check_audit_json() -> dict:
    require(AUDIT_JSON.is_file(), f"Missing {AUDIT_JSON}. Run v2_tools/hjemmelskontrol/track9_hjemmel.py first.")
    data = json.loads(AUDIT_JSON.read_text(encoding="utf-8"))
    s = data["summary"]
    require(s["total_bekh_in_corpus"] == 8446, f"Expected 8446 BEKH, got {s['total_bekh_in_corpus']}")
    require(s["penal_bekh_total"] >= 1800, f"Unexpected penal_bekh_total: {s['penal_bekh_total']}")
    require(s["preamble_para_refs_checked"] >= 9400, f"Unexpected checked count: {s['preamble_para_refs_checked']}")

    actionable = data["actionable_faults"]
    require(s["actionable_faults_count"] == len(actionable), "actionable_faults_count mismatch")
    require(len(actionable) > 0, "Empty actionable_faults")

    realm_map = common.load_realm_partition_map()

    forbidden_cats = {
        "post_corpus_amendment_skew",
        "successor_act_replacement",
        "deferred_commencement_skew",
        "saved_by_transitional_clause",
        "stk_renumbered_in_ikraft",
    }
    nonpenal_erhv = 0
    for fl in actionable:
        if fl["temporal_category"] in forbidden_cats:
            fail(f"Excluded category {fl['temporal_category']} leaked into actionable_faults: {fl['bek_accn']}")
        if fl["target_doc_type"] == "LOVH":
            fail(f"LOVH target leaked into actionable_faults: {fl['bek_accn']} -> {fl['target_accn']}")
        require("bek_has_unconsolidated_amendments" in fl, f"Missing change_* provenance on {fl['bek_accn']}")
        require("bek_change_count" in fl, f"Missing bek_change_count on {fl['bek_accn']}")
        require("is_nonpenal_admin_stk_shift" in fl, f"Missing is_nonpenal_admin_stk_shift flag on {fl['bek_accn']}")
        require(
            realm_map.get(fl["bek_accn"]) == "DK" and realm_map.get(fl["target_accn"]) == "DK",
            f"Non-DK realm leaked into actionable_faults: {fl['bek_accn']} ({realm_map.get(fl['bek_accn'])}) -> {fl['target_accn']} ({realm_map.get(fl['target_accn'])})",
        )
        if fl["is_nonpenal_admin_stk_shift"]:
            nonpenal_erhv += 1

    require(
        nonpenal_erhv == s["actionable_nonpenal_admin_stk_shift_count"] == 20,
        f"Expected 20 flagged non-penal erhvervsfremme shifts, got {nonpenal_erhv} / {s.get('actionable_nonpenal_admin_stk_shift_count')}",
    )

    # Retracted Phase A false positives MUST be absent from actionable_faults
    actionable_pairs = {(f["bek_accn"], f["target_accn"], f["target_para"]) for f in actionable}
    for bad in [
        ("B20250100905", "A20260043229", "2"),
        ("B20230162405", "A20260043229", "56 a"),
        ("B20250079205", "A20240014729", "33 a"),
        ("B20180104405", "A20210032929", "12"),
        ("B20180121505", "A20250001729", "5 e"),
        ("B20180121605", "A20260097629", "24 f"),
        ("B20240019105", "A20260089629", "157"),
        ("B20240019105", "A20260089629", "157 a"),
        ("B20230067105", "A20170001329", "15"),
    ]:
        require(bad not in actionable_pairs, f"Retracted false positive {bad} still present in actionable_faults!")

    # Specific regressions & flagships
    saved_56a = [
        f for f in data["transitional_saved_or_renumbered_faults"]
        if f["bek_accn"] == "B20230162405" and f["target_para"] == "56 a"
    ]
    require(len(saved_56a) == 1 and saved_56a[0]["fault_reason"] == "repealed_para", f"Unexpected saved_56a: {saved_56a}")

    succ_ae = [
        f for f in data["successor_act_excluded_faults"]
        if f["bek_accn"] == "B19920026005" and f["target_para"] == "15 æ"
    ]
    require(
        len(succ_ae) == 1 and succ_ae[0]["successor_subtype"] == "consolidated_successor_lbkh",
        f"Unexpected succ_ae: {succ_ae}",
    )

    for must_have in [
        ("B20110072505", "A20240015129", "18"),
        ("B20240019105", "A20260089629", "271"),
        ("B20240153405", "A20260097629", "23 c"),
        ("B20070142705", "A20190073529", "8"),
    ]:
        require(must_have in actionable_pairs, f"Expected flagship {must_have} missing from actionable_faults")

    require(
        data["lean_generation"]["kernel_proved_faults"] == len(actionable),
        f"Lean proved {data['lean_generation']['kernel_proved_faults']} != actionable {len(actionable)}",
    )

    ok(
        f"Audit JSON invariants valid: {s['actionable_faults_count']} actionable structural mismatches "
        f"({s['actionable_unamended_faults_count']} unamended, "
        f"{s['actionable_no_other_penal_deleg_para_faults']} strict penal-scrutiny "
        f"[{s['actionable_no_other_penal_deleg_unamended_faults']} unamended], "
        f"{s['actionable_nonpenal_admin_stk_shift_count']} flagged non-penal erhvervsfremme shifts, "
        f"100% DK->DK per Track 8)"
    )
    return data


_LAW_STOPWORDS = {
    "lov", "om", "af", "til", "for", "og", "det", "den", "samt", "nr", "m", "v",
    "medfør", "akt", "bekendtgørelse", "lovbekendtgørelse", "visse", "mv",
    "januar", "februar", "marts", "april", "maj", "juni", "juli", "august",
    "september", "oktober", "november", "december",
}
_RE_SOM_AENDRET = re.compile(
    r",?\s*som\s+(?:senest\s+)?ændret\b.*?(?=(?:,?\s*(?:og|samt)\s+§§?\s*\d|,\s*§§?\s*\d|;\s*|fastsættes|$))",
    re.I | re.S,
)
_RE_PARA_STK_END = re.compile(
    r"§|;|\bi\s+(?:lov\b|bekendtgørelse\b|denne\s+lov\b|[a-zæøå][a-zæøå\-]*loven\b)"
    r"|\bjf\.\s*(?:lov|lovbekendtgørelse|bekendtgørelse)|\bsom\s+(?:senest\s+)?ændret\b"
    r"|\bfastsættes\b|\befter\s+bemyndigelse\b",
    re.I,
)
_RE_STK_GROUP = re.compile(
    r"\bstk\.?\s*(\d+(?:\s*[-–—]\s*\d+|\s+til\s+\d+)?"
    r"(?:\s*(?:,\s*(?!\d+\s*\.\s*pkt\b)|\s+(?:og|eller)\s+)\s*\d+(?!\s*\.\s*pkt\b)"
    r"(?:\s*[-–—]\s*\d+|\s+til\s+\d+)?)*)",
    re.I,
)
_RE_POST_LAW = re.compile(
    r"\bi\s+((?:lov(?:\s+nr\.\s*\d+(?:\s+af\s+\d+\.\s*[a-zæøå]+\s+\d{4})?)?\s+om\s+(?:[^,;.]|\bm\.v\.|\bnr\.|\b\d+\.)+?"
    r"|[a-zæøå][a-zæøå\-]*loven(?:\s*\([^)]+\))?"
    r"|bekendtgørelse(?:\s+nr\.\s*\d+(?:[^,;.]|\bm\.v\.|\bnr\.|\b\d+\.)+)?"
    r"|denne\s+lov))(?=\s*(?:,|;|fastsættes|\bog\s+i\s+medfør\b|\bog\s+§§?\s*\d"
    r"|\bsamt\s+§§?\s*\d|\bjf\.|\bsom\s+ændret|\befter\s+bemyndigelse|$))",
    re.I,
)
_RE_POSS_IMMEDIATE = re.compile(r"([a-zæøå][a-zæøå\-]*lovens)\s+$", re.I)
_RE_PARA_RANGE = re.compile(
    r"§§\s*(\d+)(?:\s*([a-zæøå]))?\s*[-–—]\s*(\d+)(?:\s*([a-zæøå]))?\b",
    re.I,
)


def _parse_stk_numbers(stk_span: str) -> set[int]:
    """Parse ONLY contiguous `stk.` subsection numbers/ranges inside a single paragraph's span."""
    nums: set[int] = set()
    for m in _RE_STK_GROUP.finditer(stk_span):
        grp = m.group(1)
        for part in re.split(r"\s*(?:,|\bog\b|\beller\b)\s*", grp):
            part = part.strip()
            if not part:
                continue
            mr = re.match(r"^(\d+)\s*(?:[-–—]|\btil\b)\s*(\d+)$", part, re.I)
            if mr:
                a, b = int(mr.group(1)), int(mr.group(2))
                if 1 <= a <= b <= 200:
                    nums.update(range(a, b + 1))
            elif part.isdigit():
                nums.add(int(part))
    return nums


def _owner_law_matches(owner_law: str, law_phrase: str) -> bool:
    clean = re.split(
        r"\b(?:og\s+i\s+medfør\s+af|i\s+medfør\s+af|jf\.|som\s+ændret)\b",
        law_phrase,
        maxsplit=1,
        flags=re.I,
    )[0]
    law_toks = [w for w in re.findall(r"[a-zæøå]{4,}", clean.lower()) if w not in _LAW_STOPWORDS]
    if not law_toks:
        return True
    low = owner_law.lower()
    return all(tok[:6] in low for tok in law_toks)


def _independent_preamble_has_citation(preamble_txt: str, pkey: str, tstk: int, law_phrase: str) -> bool:
    """
    Independently verify that the raw BEK preamble actually cites:
      1. The exact paragraph number AND letter (e.g. '19 a', '3 f', '23 c') or enclosing `§§ A-B` range.
      2. When `tstk > 0`, the exact `stk.` number parsed strictly from THIS paragraph's contiguous
         `stk.` qualifier (never bridging across `i lov nr. N`, `pkt.`, `nr.`, dates, or later `§`s).
      3. Clause-level attachment to `law_phrase` (either immediately preceding possessive `<law>s §`
         or the FIRST post-positional `i <law>` following THIS paragraph before any clause boundary),
         rejecting paragraphs attached to a different law even if `law_phrase` appears elsewhere.
    """
    m_start = re.search(r"\bI\s+(?:medfør\s+af|henhold\s+til)\b", preamble_txt, re.I)
    txt = preamble_txt[m_start.start():] if m_start else preamble_txt
    m_end = re.search(r"\bfastsættes\b", txt, re.I)
    if m_end:
        txt = txt[:m_end.start()]
    txt = _RE_SOM_AENDRET.sub("", txt)

    p_parts = pkey.split()
    p_num = re.escape(p_parts[0])
    if len(p_parts) == 2:
        p_let = re.escape(p_parts[1])
        pat_para = re.compile(rf"§§?\s*{p_num}\s*{p_let}\b", re.I)
    else:
        pat_para = re.compile(rf"§§?\s*{p_num}(?!\d|\s*[a-zæøå](?![a-zæøå]))\b", re.I)

    candidate_spans: list[tuple[int, int]] = [(m.start(), m.end()) for m in pat_para.finditer(txt)]
    pkey_ord = t9.para_order_key(pkey)
    if pkey_ord is not None:
        for mr in _RE_PARA_RANGE.finditer(txt):
            p1 = f"{int(mr.group(1))} {mr.group(2).lower()}" if mr.group(2) else str(int(mr.group(1)))
            p2 = f"{int(mr.group(3))} {mr.group(4).lower()}" if mr.group(4) else str(int(mr.group(3)))
            k1, k2 = t9.para_order_key(p1), t9.para_order_key(p2)
            if k1 and k2 and k1 <= pkey_ord <= k2:
                candidate_spans.append((mr.start(), mr.end()))

    for start_pos, end_pos in candidate_spans:
        after = txt[end_pos:]
        m_stk_end = _RE_PARA_STK_END.search(after)
        stk_span = after[:m_stk_end.start()] if m_stk_end else after
        if tstk > 0 and tstk not in _parse_stk_numbers(stk_span):
            continue

        owner_law: str | None = None
        m_poss = _RE_POSS_IMMEDIATE.search(txt[:start_pos])
        if m_poss:
            owner_law = m_poss.group(1)
        else:
            clause_after = after
            m_cb = re.search(
                r";|\bI\s+(?:medfør\s+af|henhold\s+til)\b|\bjf\.\s*(?:lov|lovbekendtgørelse|bekendtgørelse)",
                clause_after,
                re.I,
            )
            if m_cb:
                clause_after = clause_after[:m_cb.start()]
            m_post = _RE_POST_LAW.search(clause_after)
            if m_post:
                owner_law = m_post.group(1)

        if owner_law and _owner_law_matches(owner_law, law_phrase):
            return True

    return False


def check_20_case_spot_check_readonly(data: dict, fmap: dict) -> None:
    """
    Strictly READ-ONLY independent 20-case raw-XML spot-check.
    Reconstructs target structure, preamble citations (with letter + stk + law), AND
    original commencement / savings / renumbering skew directly from raw XML.
    """
    faults = data["actionable_faults"]
    prio = {"missing_para": 0, "repealed_para": 1, "repealed_stk": 2, "stk_out_of_range": 3}
    by_bek: dict[str, dict] = {}
    for fl in sorted(
        faults,
        key=lambda x: (x["bek_accn"], prio.get(x["fault_reason"], 9), x["target_para"], x["target_stk"]),
    ):
        by_bek.setdefault(fl["bek_accn"], fl)
    bek_list = [by_bek[k] for k in sorted(by_bek.keys())]
    require(len(bek_list) >= 20, f"Need >= 20 distinct flagged BEKs, got {len(bek_list)}")
    sample = [bek_list[(i * len(bek_list)) // 20] for i in range(20)]

    parser_errors = 0
    skew_errors = 0

    for idx, fl in enumerate(sample, 1):
        taccn = fl["target_accn"]
        tf = fmap[taccn]
        require(bool(tf.get("has_xml_body")), f"Target {taccn} missing XML body")
        troot = ET.fromstring((XML_DIR / tf["filename"]).read_bytes())
        tbody = troot.find("DokumentIndhold")
        require(tbody is not None, f"Target {taccn} missing DokumentIndhold")

        pkey = fl["target_para"]
        pkey_ord = t9.para_order_key(pkey)
        tstk = fl["target_stk"]
        reason = fl["fault_reason"]

        matched_pars = []
        parent_map = {c: p for p in tbody.iter() for c in p}
        excluded = {"Ikraft", "Bilag", "AendringNyTekst", "Aendring", "Nota"}
        for par in tbody.findall(".//Paragraf"):
            cur = par
            if any((cur := parent_map[cur]).tag in excluded for _ in iter(lambda: cur in parent_map, False)):
                continue
            exp = par.find("Explicatus")
            et = t9.norm_ws("".join(exp.itertext())) if exp is not None else ""
            stk_infos = []
            for st in par.findall("Stk"):
                se = st.find("Explicatus")
                se_txt = t9.norm_ws("".join(se.itertext())) if se is not None else ""
                st_txt = t9.norm_ws("".join(st.itertext()))
                stk_infos.append((se_txt, st_txt))
            if re.match(rf"^§§?\s*{re.escape(pkey)}(?:\.|,|$|\s*[-–—]|\s+og\b)", et.lower()):
                matched_pars.append((et, t9.norm_ws("".join(par.itertext())), stk_infos))
            else:
                mr = RE_RANGE_HDR.match(et)
                if mr and pkey_ord is not None:
                    p1 = f"{int(mr.group(1))} {mr.group(2).lower()}" if mr.group(2) else str(int(mr.group(1)))
                    p2 = f"{int(mr.group(3))} {mr.group(4).lower()}" if mr.group(4) else str(int(mr.group(3)))
                    k1, k2 = t9.para_order_key(p1), t9.para_order_key(p2)
                    if k1 and k2 and k1 <= pkey_ord <= k2:
                        matched_pars.append((et, t9.norm_ws("".join(par.itertext())), stk_infos))

        case_parser_ok = True
        if reason == "missing_para":
            if matched_pars:
                case_parser_ok = False
        elif reason == "repealed_para":
            if not any("ophævet" in txt.lower() for _, txt, _ in matched_pars):
                case_parser_ok = False
        elif reason == "repealed_stk":
            # Astra #2 fix: explicit repealed_stk validation branch
            found_rep_stk = False
            for _, _, stk_infos in matched_pars:
                for se_txt, st_txt in stk_infos:
                    if re.search(rf"\bStk\.\s*{tstk}\b", se_txt, re.I) and "ophævet" in st_txt.lower():
                        found_rep_stk = True
            if not found_rep_stk:
                case_parser_ok = False
        elif reason == "stk_out_of_range":
            if not matched_pars:
                case_parser_ok = False
            else:
                max_observed = 0
                for _, _, stk_infos in matched_pars:
                    stk_nums = [int(m) for se, _ in stk_infos for m in re.findall(r"\bStk\.\s*(\d+)", se)]
                    mx = max(stk_nums) if stk_nums else max(1, len(stk_infos))
                    max_observed = max(max_observed, mx)
                if tstk <= max_observed:
                    case_parser_ok = False
        else:
            case_parser_ok = False

        # Independently verify full citation (para + letter + stk + law) in raw BEK preamble
        bf = fmap[fl["bek_accn"]]
        if bf.get("has_xml_body"):
            broot = ET.fromstring((XML_DIR / bf["filename"]).read_bytes())
            bindl = broot.find(".//Indledning")
            bindl_txt = t9.norm_ws("".join(bindl.itertext())) if bindl is not None else ""
            if not _independent_preamble_has_citation(bindl_txt, pkey, tstk, fl["law_phrase"]):
                case_parser_ok = False
        elif bf.get("html_fallback") and (HTML_FB_DIR / bf["html_fallback"]).exists():
            hd = json.loads((HTML_FB_DIR / bf["html_fallback"]).read_text(encoding="utf-8"))
            if isinstance(hd, list) and hd:
                hd = hd[0]
            htxt = t9.norm_ws(html_lib.unescape(re.sub(r"<[^>]+>", " ", hd.get("documentHtml", ""))))
            if not _independent_preamble_has_citation(htxt[:2500], pkey, tstk, fl["law_phrase"]):
                case_parser_ok = False
        else:
            case_parser_ok = False

        if not case_parser_ok:
            parser_errors += 1

        # Independent skew reconstruction directly from raw XML (NOT reusing producer's dates/categories)
        is_skew = False
        if tf["documentTypeEliCode"] == "LOVH":
            is_skew = True
        bek_dt = t9.parse_shortname_date(bf.get("shortName", ""))
        # Re-extract earliest original commencement date directly from target raw XML body
        raw_comm_dates: list[date] = []
        for par in tbody.findall(".//Paragraf"):
            cur = par
            if any((cur := parent_map[cur]).tag in {"Ikraft", "Bilag", "AendringNyTekst", "Aendring"} for _ in iter(lambda: cur in parent_map, False)):
                continue
            pt_all = t9.norm_ws("".join(par.itertext()))
            for mc in t9.RE_LOV_COMMENCE.finditer(pt_all):
                d = t9.parse_dk_date(mc.group(1), mc.group(2), mc.group(3))
                if d:
                    raw_comm_dates.append(d)
        if raw_comm_dates and bek_dt is not None:
            if (min(raw_comm_dates) - bek_dt).days > 365:
                is_skew = True
        # Re-check same-Act <Ikraft> explicit savings mentioning this exact paragraph
        for ik in troot.findall(".//Ikraft"):
            ik_txt = t9.norm_ws("".join(ik.itertext()))
            if "forbliver" in ik_txt.lower() and "i kraft" in ik_txt.lower():
                if re.search(rf"regler[^.]{{0,180}}§\s*{re.escape(pkey)}(?!\d|\s*[a-zæøå])[^.]{{0,120}}forbliver\s+(?:dog\s+)?i\s+kraft", ik_txt, re.I):
                    is_skew = True
        if is_skew:
            skew_errors += 1

    strict_rate = (parser_errors + skew_errors) / 20.0
    require(parser_errors == 0, f"Independent 20-case spot-check found {parser_errors}/20 parser errors")
    require(strict_rate <= 0.10, f"Independent 20-case spot-check skew rate {strict_rate:.1%} > 10%")
    ok(
        f"Independent read-only 20-case raw-XML spot-check passed (full para+letter+stk+law & raw-XML skew check): "
        f"parser_errors={parser_errors}/20, skew_errors={skew_errors}/20 ({strict_rate:.1%} <= 10%)"
    )


def check_flagship_quotes_raw_xml(fmap: dict) -> None:
    checks = [
        ("B20110072505", "I medfør af § 18 og § 29 i postloven, lov nr. 1536 af 21. december 2010"),
        ("B20110072505", "straffes med bøde den der overtræder denne bekendtgørelses § 2"),
        ("A20240015129", "§ 18. (Ophævet)"),
        ("B20240153405", "§ 23 c, stk. 6, og § 32 a, stk. 2, i lov om Arbejdsmarkedets Tillægspension, jf. lovbekendtgørelse nr. 1142 af 1. november 2024"),
        ("B20240153405", "Overtrædelse af §§ 2-5 straffes med bøde"),
        ("A20260097629", "regler fastsat i medfør af stk. 6. 1) Arbejdsmarkedets Tillægspensions ansvar og kontrol med en leverandør"),
        ("B20070142705", "I medfør af § 124, stk. 8 og 10, i lov om rettens pleje, jf. lovbekendtgørelse nr. 1261 af 23. oktober 2007, samt § 8, stk. 6, i lov om det europæiske selskab (SE-loven)"),
        ("B20070142705", "Overtrædelse af §§ 3-10, §§ 12-18 og § 20, straffes med bøde"),
        ("A20190073529", "§ 8. (Ophævet)"),
        ("B20140082205", "I medfør af § 37 b, stk. 4, § 40, stk. 3, og § 50, stk. 1, i lov om naturgasforsyning"),
        ("A20250128629", "§§ 37 b og 37 c. (Ophævet)"),
        ("B20100027705", "I medfør af § 9 b, stk. 3 og 4, § 28, stk. 3"),
        ("A20260054429", "§ 9 b. (Ophævet)"),
        ("B20240019105", "§ 157, stk. 5, 8, 11 og 14, § 157 a, stk. 4, 9 og 10, § 193 a, og § 271, stk. 4, i sundhedsloven"),
        ("A20260089629", "Regler udstedt i medfør af §§ 157 og 157 a i sundhedsloven"),
        ("A20260089629", "Stk. 3. Sundhedsministeren kan i regler, der udstedes i medfør af § 41, stk. 8, og § 42 a, stk. 7, fastsætte bestemmelser om straf af bøde eller fængsel indtil 4 måneder"),
        ("B20230134905", "§ 23 a og § 50, stk. 1, i lov om gasforsyning"),
        ("A20250128629", "§ 23 a. (Ophævet)"),
        ("B20250100905", "Bekendtgørelsen træder i kraft den 1. januar 2027"),
        ("A20260043229", "er ikke indarbejdet i denne lovbekendtgørelse, da de træder i kraft den 1. januar 2027"),
        ("A20260043229", "§§ 55-60 e. (Ophævet)"),
        ("A20260046129", "§ 56, § 56 a, § 60, stk. 4"),
        ("A20240014729", "De ændringer, der følger af § 1, nr. 3-11 i lov nr. 463 af 15. maj 2017"),
        ("A20210032929", "ophævelse af § 12, stk. 3, hvorved stk. 4-6 er blevet til stk. 3-5"),
        ("A20250001729", "Regler fastsat i medfør af § 5 e i lov om Lønmodtagernes Dyrtidsfond"),
        ("A20260097629", "Regler fastsat i medfør af § 24 f i lov om Arbejdsmarkedets Tillægspension"),
        ("A20260002229", "Regler fastsat i medfør af færdselslovens § 68 a, stk. 2-4"),
    ]
    for accn, needle in checks:
        p = XML_DIR / fmap[accn]["filename"]
        txt = t9.norm_ws("".join(ET.fromstring(p.read_bytes()).itertext()))
        require(needle in txt, f"Verbatim XML quote missing in {accn}: {needle!r}")
    ok(f"All {len(checks)} verbatim statutory quotes (flagships + retraction proofs) verified against raw XML")


def check_lean4_project_sync_and_axioms(data: dict, ci_mode: bool) -> None:
    require(LEAN_DIR.is_dir(), f"Missing Lean 4 project directory: {LEAN_DIR}")
    tc = (LEAN_DIR / "lean-toolchain").read_text(encoding="utf-8").strip()
    require(tc == "leanprover/lean4:v4.33.1", f"Unexpected toolchain: {tc}")

    # 1. Comment- and string-aware hygiene scan across all positive .lean files
    lean_files = sorted(
        lf for lf in LEAN_DIR.rglob("*.lean")
        if ".lake" not in lf.parts and "tamper_tests" not in lf.parts
    )
    expected_acts = data["lean_generation"]["target_act_modules"]
    require(
        len(lean_files) == expected_acts + 2,
        f"Expected {expected_acts + 2} positive .lean files, found {len(lean_files)}",
    )
    for lf in lean_files:
        cleaned = strip_lean_comments_and_strings(lf.read_text(encoding="utf-8"))
        for bad_tok in ("sorry", "admit", "native_decide", "implemented_by", "debug.skipKernelTC"):
            require(not re.search(rf"\b{re.escape(bad_tok)}\b", cleaned), f"Forbidden `{bad_tok}` in {lf}")
        require(not re.search(r"^\s*(?:axiom|unsafe)\b", cleaned, re.M), f"Forbidden axiom/unsafe in {lf}")
        require(not re.search(r"\bimport\s+Mathlib\b", cleaned), f"Forbidden Mathlib import in {lf}")

    # 2. Full structural sync between audit_results.json and ALL DkHjemmel/Acts/Act_*.lean files
    by_target: dict[str, list[dict]] = {}
    for fl in data["actionable_faults"]:
        by_target.setdefault(fl["target_accn"], []).append(fl)

    act_files = sorted((LEAN_DIR / "DkHjemmel" / "Acts").glob("Act_*.lean"))
    require(len(act_files) == len(by_target), f"Act file count {len(act_files)} != JSON targets {len(by_target)}")

    all_generated_theorems: list[str] = []
    parsed_docs: dict[str, dict] | None = None
    if not ci_mode and PARSED_PATH.is_file():
        parsed_docs = {d["accn"]: d for d in json.loads(PARSED_PATH.read_text(encoding="utf-8"))["documents"]}

    for target_accn, faults in sorted(by_target.items()):
        mod_name = f"Act_{target_accn}"
        act_path = LEAN_DIR / "DkHjemmel" / "Acts" / f"{mod_name}.lean"
        require(act_path.is_file(), f"Missing generated Act module: {act_path}")
        src = act_path.read_text(encoding="utf-8")

        # Confirm paras_sorted theorem exists
        require("theorem paras_sorted : paras.isSorted = true := by" in src, f"Missing paras_sorted in {mod_name}")
        all_generated_theorems.append(f"DkHjemmel.Acts.{mod_name}.paras_sorted")

        # Verify every single fault in JSON has matching _check and soundness theorems in Lean
        seen = set()
        for idx, fl in enumerate(faults):
            key = (fl["bek_accn"], fl["site"], fl["target_para"], fl["target_stk"], fl["fault_reason"])
            if key in seen:
                continue
            seen.add(key)
            tname = f"fault_{idx}_{fl['bek_accn']}"
            reason = fl["fault_reason"]
            suffix = {
                "missing_para": "not_mem",
                "repealed_para": "repealed",
                "repealed_stk": "repealed_stk",
                "stk_out_of_range": "stk_oob",
            }[reason]
            site_s = t9.lean_str(f"{fl['bek_accn']} {fl['site']}")
            tp_s = t9.lean_str(fl["target_para"])
            expected_call = f"checkOnePara paras {site_s} {t9.lean_str(target_accn + ' ')} {tp_s} {fl['target_stk']}"
            require(f"theorem {tname}_check :" in src, f"Missing {tname}_check in {mod_name}")
            require(expected_call in src, f"Fault signature mismatch for {tname} in {mod_name}")
            require(f'"{reason}"' in src, f"Missing reason {reason} in {mod_name}")
            require(f"theorem {tname}_{suffix}" in src, f"Missing {tname}_{suffix} in {mod_name}")
            all_generated_theorems.append(f"DkHjemmel.Acts.{mod_name}.{tname}_check")
            all_generated_theorems.append(f"DkHjemmel.Acts.{mod_name}.{tname}_{suffix}")

        # Verify Lean BST matches parsed_tier2.json Layer 1 keys/status/maxStk (local mode)
        if parsed_docs is not None:
            pdoc = parsed_docs[target_accn]
            for pk, info in pdoc["paras"].items():
                st_ctor = ".repealed" if info["status"] == "repealed" else ".active"
                rep_list = "[" + ", ".join(str(x) for x in info.get("repealedStks", [])) + "]"
                needle = f'{t9.lean_str(pk)} ⟨{st_ctor}, {info["maxStk"]}, {rep_list}⟩'
                require(needle in src, f"BST node mismatch in {mod_name} for § {pk}")

    expected_thm_count = len(by_target) + 2 * len(data["actionable_faults"])
    require(
        len(all_generated_theorems) == expected_thm_count,
        f"Expected {expected_thm_count} generated theorems, found {len(all_generated_theorems)}",
    )
    ok(
        f"Lean-to-JSON structural sync verified across all {len(by_target)} Act modules "
        f"and {len(all_generated_theorems)} theorems"
        + (" (+ BST-to-parsed_tier2 node verification)" if parsed_docs is not None else " (CI mode)")
    )

    env = common.get_elan_env()

    # 3. Build entire isolated Core Lean 4 workspace
    res = subprocess.run(["lake", "build"], cwd=LEAN_DIR, env=env, capture_output=True, text=True, timeout=600)
    require(res.returncode == 0, f"lake build failed:\n{res.stdout}\n{res.stderr}")
    ok("Isolated Core Lean 4 (`DkHjemmel`, `lake build`) succeeded with exit code 0")

    # 4. Axiom audit across ALL generated theorems (not 6 hardcoded!)
    axiom_lines_in = ["import DkHjemmel"] + [f"#print axioms {thm}" for thm in all_generated_theorems]
    ares = subprocess.run(
        ["lake", "env", "lean", "--stdin"],
        input="\n".join(axiom_lines_in) + "\n",
        cwd=LEAN_DIR,
        env=env,
        capture_output=True,
        text=True,
        timeout=300,
    )
    require(ares.returncode == 0, f"All-theorem axiom audit failed:\n{ares.stdout}\n{ares.stderr}")
    checked_theorems: set[str] = set()
    for m_ax in re.finditer(
        r"'([^']+)'\s+(?:depends on axioms:\s*\[([^\]]*)\]|does not depend on any axioms)",
        ares.stdout,
        re.S,
    ):
        thm_name = m_ax.group(1)
        checked_theorems.add(thm_name)
        ax_body = m_ax.group(2)
        if ax_body is not None:
            axs = {a.strip() for a in ax_body.split(",") if a.strip()}
            extra = axs - ALLOWED_AXIOMS
            require(not extra, f"Non-standard axioms detected: {extra} in {thm_name}")
    missing_ax = set(all_generated_theorems) - checked_theorems
    require(
        not missing_ax and len(checked_theorems) == len(all_generated_theorems),
        f"Axiom audit checked {len(checked_theorems)} theorems != expected {len(all_generated_theorems)} (missing: {sorted(missing_ax)[:5]})",
    )
    ok(f"All-theorem axiom audit passed ({len(checked_theorems)}/{len(all_generated_theorems)} theorems; subset of {sorted(ALLOWED_AXIOMS)})")

    # 5. Negative kernel tamper controls (exact `decide` refutation required)
    tdir = LEAN_DIR / "tamper_tests"
    tfiles = sorted(tdir.glob("*.lean"))
    require(len(tfiles) >= 3, f"Expected >= 3 tamper tests in {tdir}, found {len(tfiles)}")
    for tf in tfiles:
        tres = subprocess.run(
            ["lake", "env", "lean", str(tf)],
            cwd=LEAN_DIR,
            env=env,
            capture_output=True,
            text=True,
            timeout=60,
        )
        combined = tres.stdout + "\n" + tres.stderr
        require(tres.returncode != 0, f"Tamper test unexpectedly passed: {tf.name}")
        require(
            bool(RE_KERNEL_DECIDE_FALSE.search(combined)),
            f"Tamper test {tf.name} failed for non-decide reason: {combined[:300]}",
        )
    ok(f"Negative kernel tamper controls passed: {len(tfiles)}/{len(tfiles)} rejected with exact `decide` refutation")


def run_unit_tests() -> None:
    res = subprocess.run(
        [sys.executable, str(HERE / "test_track9_hjemmel.py")],
        cwd=str(REPO_ROOT),
        capture_output=True,
        text=True,
        timeout=120,
    )
    require(res.returncode == 0, f"Track 9 unit tests failed:\n{res.stdout}\n{res.stderr}")
    ok("Track 9 dedicated unit-test suite passed")


def main() -> None:
    ap = argparse.ArgumentParser(description="Hardened Read-Only Track 9 Verifier")
    ap.add_argument("--ci", action="store_true", help="Portable CI mode (skip checks requiring gitignored data/xml_cache)")
    args = ap.parse_args()

    data = check_audit_json()
    run_unit_tests()
    if not args.ci and MANIFEST_PATH.is_file() and XML_DIR.is_dir():
        manifest = json.loads(MANIFEST_PATH.read_text(encoding="utf-8"))
        fmap = {f["accn"]: f for f in manifest["files"]}
        check_20_case_spot_check_readonly(data, fmap)
        check_flagship_quotes_raw_xml(fmap)
    else:
        ok("Skipping raw XML spot-check & quotes in portable CI mode")
    check_lean4_project_sync_and_axioms(data, ci_mode=args.ci)
    print("\nALL TRACK 9 VERIFICATION CHECKS PASSED (EXIT 0).")


if __name__ == "__main__":
    main()
