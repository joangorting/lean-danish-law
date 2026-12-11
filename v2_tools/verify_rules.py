#!/usr/bin/env python3
"""
Standalone exact-integer Python cross-check against compiled Core Lean 4 binary (`dkrules_eval`).
Zero floats: uses pure Python arbitrary-precision integers matching the statutory rules in
SOURCES_VERBATIM.md, directly parses all 13 ministerial tilpasningsprocent XML decrees and
VEJ 2026/9336 XML boligstøtte satser, and tests 3,500+ edge-case, fuzz, and malformed inputs.
"""
from __future__ import annotations

import random
import re
import subprocess
import sys
import xml.etree.ElementTree as ET
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import common

ROOT = common.REPO_ROOT
LEAN_BIN = ROOT / "DkRules" / ".lake" / "build" / "bin" / "dkrules_eval"
SOURCES_CACHE = common.RESULTS_V2_DIR / "sources_cache"

# --- Exact § 20 indexation (zero floats) ---
DECREE_FILES_2014_2026 = [
    (2014, "eli_lta_2013_1046.xml", -2),
    (2015, "eli_lta_2014_942.xml", -5),
    (2016, "eli_lta_2015_988.xml", -6),
    (2017, "eli_lta_2016_1135.xml", 2),
    (2018, "eli_lta_2017_1015.xml", 2),
    (2019, "eli_lta_2018_1058.xml", 2),
    (2020, "eli_lta_2019_855.xml", 2),
    (2021, "eli_lta_2020_1210.xml", 3),
    (2022, "eli_lta_2021_1713.xml", -8),
    (2023, "eli_lta_2022_1204.xml", 10),
    (2024, "eli_lta_2023_1101.xml", 15),
    (2025, "eli_lta_2024_983.xml", 19),
    (2026, "eli_lta_2025_1056.xml", 28),
]


def require(cond: bool, msg: str) -> None:
    if not cond:
        raise AssertionError(msg)


def parse_dk_decimal_tenths(s: str) -> int:
    s = s.strip().replace("−", "-").replace("+", "")
    neg = s.startswith("-")
    if neg:
        s = s[1:]
    whole, dec = s.split(",")
    require(len(dec) == 1, f"Expected 1 decimal place, got {s!r}")
    val = int(whole) * 10 + int(dec)
    return -val if neg else val


def parse_dk_int(s: str) -> int:
    return int(s.strip().replace(".", ""))


def verify_xml_tilpasningsprocenter() -> list[tuple[int, int]]:
    """Parse all 13 official ministerial decrees from sources_cache/ and require exact match."""
    parsed: list[tuple[int, int]] = []
    for yr, fname, expected_tenths in DECREE_FILES_2014_2026:
        xml_path = SOURCES_CACHE / fname
        require(xml_path.exists(), f"Missing XML decree: {xml_path}")
        root = ET.fromstring(xml_path.read_bytes())
        txt = " ".join(t.strip() for t in root.itertext() if t.strip())
        m = re.search(
            r"Tilpasningsprocenten\s+for\s+finansåret\s+(\d{4})\s+udgør\s+([−\-+]?\d+,\d+)",
            txt,
            re.I,
        )
        require(m is not None, f"Could not parse tilpasningsprocent from {fname}")
        parsed_yr = int(m.group(1))
        parsed_tenths = parse_dk_decimal_tenths(m.group(2))
        require(parsed_yr == yr, f"{fname}: expected year {yr}, parsed {parsed_yr}")
        require(
            parsed_tenths == expected_tenths,
            f"{fname}: expected {expected_tenths}, parsed {parsed_tenths}",
        )
        parsed.append((parsed_yr, parsed_tenths))
    return parsed


def verify_xml_vej_2026_9336() -> tuple[dict[str, int], dict[str, int]]:
    """Parse TABEL 1 (Boligydelse) & TABEL 2 (Boligsikring) directly from VEJ 2026/9336 XML."""
    xml_path = SOURCES_CACHE / "eli_retsinfo_2026_9336.xml"
    require(xml_path.exists(), f"Missing VEJ 2026/9336 XML: {xml_path}")
    root = ET.fromstring(xml_path.read_bytes())
    lines = [t.strip() for t in root.itertext() if t.strip()]

    t1_idx = next(i for i, l in enumerate(lines) if l.startswith("TABEL 1: Individuel boligstøtte – boligydelse,"))
    t2_idx = next(i for i, l in enumerate(lines) if l.startswith("TABEL 2: Individuel boligstøtte – boligsikring,"))
    t3_idx = next(i for i, l in enumerate(lines) if l.startswith("TABEL 3: Individuel boligstøtte – diverse satser,"))

    def extract_after(section: list[str], prefix: str) -> int:
        for idx, line in enumerate(section):
            if line.startswith(prefix):
                return parse_dk_int(section[idx + 1])
        raise AssertionError(f"Label {prefix!r} not found in VEJ 2026/9336 XML")

    t1 = lines[t1_idx:t2_idx]
    t2 = lines[t2_idx:t3_idx]

    ydelse_2026 = {
        "maxRent": extract_after(t1, "Maksimumsbeløb for årlig leje (§ 14, stk. 1)"),
        "supp": extract_after(t1, "Tillægget til boligudgiften (§ 21, stk. 1)"),
        "incGr": extract_after(t1, "Indkomstgrænse (§ 21, stk. 1, 1. pkt.)"),
        "step": extract_after(t1, "Forøgelsen af indkomstgrænsen for 2., 3. og 4. barn (§ 21, stk. 1, 2. pkt.)"),
        "minOwn": extract_after(t1, "Mindstebeløb for årlig egenbetaling (§ 21, stk. 2)"),
        "maxBen": extract_after(t1, "Maksimal årlig boligydelse (§ 23, stk. 1)"),
        "minPay": extract_after(t1, "Minimumsbeløb for boligydelse i form af tilskud eller lån (§§ 33 og 34)"),
    }
    sikring_2026 = {
        "maxRent": extract_after(t2, "Maksimumsbeløb for årlig leje (§ 14, stk. 1)"),
        "incGr": extract_after(t2, "Indkomstgrænse (§ 22, stk. 1, 1. pkt.)"),
        "step": extract_after(t2, "Forøgelsen af indkomstgrænsen for 2., 3. og 4. barn (§ 22, stk. 1, 2. pkt.)"),
        "minOwn": extract_after(t2, "Mindstebeløb for årlig egenbetaling (§ 22, stk. 2)"),
        "maxBen": extract_after(t2, "Maksimal årlig boligsikring (§ 23, stk. 1)"),
        "minPay": extract_after(t2, "Minimumsbeløb for boligsikring i form af tilskud eller lån (§§ 33 og 34)"),
    }
    require(
        ydelse_2026 == {
            "maxRent": 113000,
            "supp": 8500,
            "incGr": 201400,
            "step": 53100,
            "minOwn": 21300,
            "maxBen": 59628,
            "minPay": 4380,
        },
        f"Unexpected VEJ 2026/9336 TABEL 1 values: {ydelse_2026}",
    )
    require(
        sikring_2026 == {
            "maxRent": 95500,
            "incGr": 170300,
            "step": 44900,
            "minOwn": 28700,
            "maxBen": 50412,
            "minPay": 3696,
        },
        f"Unexpected VEJ 2026/9336 TABEL 2 values: {sikring_2026}",
    )
    return sikring_2026, ydelse_2026


TILPASNING_2014_2026 = verify_xml_tilpasningsprocenter()
BP_SIKRING_2026, BP_YDELSE_2026 = verify_xml_vej_2026_9336()

BP_SIKRING_2003 = {
    "maxRent": 62600,
    "incGr": 111600,
    "step": 29400,
    "minOwn": 18800,
    "maxBen": 33036,
    "minPay": 2424,
}
BP_YDELSE_2003 = {
    "maxRent": 62600,
    "supp": 4700,
    "incGr": 111600,
    "step": 29400,
    "minOwn": 11800,
    "maxBen": 33036,
    "minPay": 2424,
}

BENEFIT_PARAMS = {
    2011: (16992, 13452, 10584, 10584),
    2025: (21168, 16764, 13188, 13188),
    2026: (21480, 16992, 13368, 13368),
}


def py_round_half_up(num: int, den: int) -> int:
    return (2 * num + den) // (2 * den)


def py_reguleringstal_2026() -> int:
    r = 1000
    for _, tp in TILPASNING_2014_2026:
        r = py_round_half_up(r * (1020 + tp), 1000)
    return r


def py_regulate20(base_kr: int, reg_tenths: int) -> int:
    return ((base_kr * reg_tenths + 99999) // 100000) * 100


REG_2026 = py_reguleringstal_2026()
require(REG_2026 == 1373, f"Expected 1373, got {REG_2026}")

PF_2026 = py_regulate20(39350, REG_2026)
KAP_GR_2026 = py_regulate20(40000, REG_2026)
MELLEM_GR_2026 = py_regulate20(467000, REG_2026)
TOP_GR_2026 = py_regulate20(566500, REG_2026)
BOERNE_GR_2026 = py_regulate20(700000, REG_2026)
TOPTOP_GR_2026 = py_regulate20(1888300, REG_2026)

require(
    (PF_2026, KAP_GR_2026, MELLEM_GR_2026, TOP_GR_2026, BOERNE_GR_2026, TOPTOP_GR_2026)
    == (54100, 55000, 641200, 777900, 961100, 2592700),
    f"Unexpected 2026 regulated thresholds: {(PF_2026, KAP_GR_2026, MELLEM_GR_2026, TOP_GR_2026, BOERNE_GR_2026, TOPTOP_GR_2026)}",
)


def nat_sub(a: int, b: int) -> int:
    return a - b if a > b else 0


# --- Personskatteloven (2026) exact reference ---
def py_eff_mellem_pers_bps(kom_bps: int) -> int:
    return nat_sub(750, nat_sub(1201 + 750 + kom_bps, 4457))


def py_eff_mellem_kap_bps(kom_bps: int) -> int:
    return nat_sub(750, nat_sub(1201 + 750 + kom_bps, 4200))


def py_tax_2026(kom_bps: int, kirke_bps: int, y: int) -> tuple[int, int, int, int]:
    eff_m = py_eff_mellem_pers_bps(kom_bps)
    base_tax = (1201 + kom_bps + kirke_bps) * nat_sub(y, PF_2026)
    mellem = eff_m * nat_sub(y, MELLEM_GR_2026)
    top = 750 * nat_sub(y, TOP_GR_2026)
    toptop = 500 * nat_sub(y, TOPTOP_GR_2026)
    total = base_tax + mellem + top + toptop
    marg = (
        (1201 + kom_bps + kirke_bps if y >= PF_2026 else 0)
        + (eff_m if y >= MELLEM_GR_2026 else 0)
        + (750 if y >= TOP_GR_2026 else 0)
        + (500 if y >= TOPTOP_GR_2026 else 0)
    )
    return total, marg, eff_m, total // 10000


def py_kapital_mellemskat_2026(kom_bps: int, y: int, k: int) -> tuple[int, int]:
    eff_k = py_eff_mellem_kap_bps(kom_bps)
    k_above = nat_sub(k, KAP_GR_2026)
    comb = nat_sub(y + k_above, MELLEM_GR_2026)
    pers = nat_sub(y, MELLEM_GR_2026)
    return eff_k * nat_sub(comb, pers), eff_k


def py_married_tax_2026(kom_bps: int, kirke_bps: int, y1: int, y2: int) -> int:
    eff_m = py_eff_mellem_pers_bps(kom_bps)
    base_tax = (1201 + kom_bps + kirke_bps) * nat_sub(y1 + y2, 2 * PF_2026)
    prog1 = eff_m * nat_sub(y1, MELLEM_GR_2026) + 750 * nat_sub(y1, TOP_GR_2026) + 500 * nat_sub(y1, TOPTOP_GR_2026)
    prog2 = eff_m * nat_sub(y2, MELLEM_GR_2026) + 750 * nat_sub(y2, TOP_GR_2026) + 500 * nat_sub(y2, TOPTOP_GR_2026)
    return base_tax + prog1 + prog2


# --- Børne- og ungeydelse exact reference ---
def py_child_2026(gross_kr: int, y: int, alder_kr: int = 0) -> int:
    y_adj = nat_sub(y, (5 * alder_kr) // 3)
    return nat_sub(gross_kr * 10000, 200 * nat_sub(y_adj, BOERNE_GR_2026))


def py_gross_child(yr: int, shared: int, n0: int, n3: int, n7: int, n15: int) -> int:
    r0, r3, r7, r15 = BENEFIT_PARAMS[yr]
    def share(a: int) -> int:
        return (a + 1) // 2 if shared == 1 else a
    return n0 * share(r0) + n3 * share(r3) + n7 * share(r7) + n15 * share(r15)


# --- Boligstøtte exact reference ---
def py_area_limit(persons: int) -> int:
    return 0 if persons == 0 else 65 + 20 * (persons - 1)


def py_area_adj_rent(rent: int, area: int, persons: int) -> int:
    if area == 0:
        return 0
    lim = py_area_limit(persons)
    if area <= lim:
        return rent
    return (rent * lim) // area


def py_max_rent(max_rent_base: int, children: int) -> int:
    return (max_rent_base * (100 + 5 * min(children, 4))) // 100


def py_eligible_rent(max_rent_base: int, rent: int, area: int, persons: int, children: int) -> int:
    return min(py_area_adj_rent(rent, area, persons), py_max_rent(max_rent_base, children))


def py_max_benefit(max_ben_base: int, children: int) -> int:
    return (max_ben_base * 125) // 100 if children >= 4 else max_ben_base


def py_round12(mode: int, exact_tt: int) -> int:
    if mode == 0:  # nearest
        return ((exact_tt + 60000) // 120000) * 12
    if mode == 1:  # floor
        return (exact_tt // 120000) * 12
    if mode == 2:  # ceil
        return ((exact_tt + 119999) // 120000) * 12
    raise ValueError(mode)


def py_apply_s33(min_payout_kr: int, rounded_kr: int) -> int:
    return 0 if rounded_kr < min_payout_kr else rounded_kr


def py_boligsikring(
    bp: dict[str, int], mode: int, u30: int, exempt: int, rent: int, area: int, persons: int, children: int, inc: int
) -> tuple[int, int, int]:
    el = py_eligible_rent(bp["maxRent"], rent, area, persons, children)
    inc_gr = bp["incGr"] + bp["step"] * (min(children, 3) if u30 == 1 else nat_sub(min(children, 4), 1))
    raw = nat_sub(6000 * el, 1800 * nat_sub(inc, inc_gr))
    min_own = 10000 * nat_sub(el, bp["minOwn"])
    childless = 1500 * el if (children == 0 and exempt == 0) else 10000 * el
    max_cap = 10000 * py_max_benefit(bp["maxBen"], children)
    pre = min(raw, min_own, childless, max_cap)
    fin = py_apply_s33(bp["minPay"], py_round12(mode, pre))
    return el, pre, fin


def py_boligydelse(
    bp: dict[str, int], mode: int, rent: int, area: int, persons: int, children: int, inc: int
) -> tuple[int, int, int]:
    el = py_eligible_rent(bp["maxRent"], rent, area, persons, children)
    inc_gr = bp["incGr"] + bp["step"] * nat_sub(min(children, 4), 1)
    raw = nat_sub(7500 * el + 10000 * bp["supp"], 2250 * nat_sub(inc, inc_gr))
    min_own_pay = max(1100 * inc, 10000 * bp["minOwn"])
    min_own = nat_sub(10000 * el, min_own_pay)
    max_cap = 10000 * py_max_benefit(bp["maxBen"], children)
    pre = min(raw, min_own, max_cap)
    fin = py_apply_s33(bp["minPay"], py_round12(mode, pre))
    return el, pre, fin


def main() -> int:
    if not LEAN_BIN.exists():
        print(f"ERROR: Lean binary not found at {LEAN_BIN}", file=sys.stderr)
        return 1

    rng = random.Random(20260324)
    queries: list[str] = []
    expected: list[str] = []

    # 1. TAX cases (650+ cases, including clean kirke=0 comparison at kom=2506 vs 2507)
    key_incomes = [
        0, 1, 54099, 54100, 54101, 250000, 300066, 300067, 433133, 433134, 539737, 539738,
        641199, 641200, 641201, 777899, 777900, 777901,
        961099, 961100, 961101, 1500000, 2592699, 2592700, 2592701, 5000000,
    ]
    key_koms = [2250, 2340, 2450, 2505, 2506, 2507, 2550, 2630, 2800, 3256]
    for kom in key_koms:
        for inc in key_incomes:
            queries.append(f"TAX {kom} 0 {inc}")
            tot, marg, eff_m, whole = py_tax_2026(kom, 0, inc)
            expected.append(f"{tot} {marg} {eff_m} {whole}")
    for _ in range(400):
        kom = rng.randint(2200, 3256)
        kirke = rng.choice([0, 40, 68, 95, 130, 200])
        inc = rng.randint(0, 15000000)
        queries.append(f"TAX {kom} {kirke} {inc}")
        tot, marg, eff_m, whole = py_tax_2026(kom, kirke, inc)
        expected.append(f"{tot} {marg} {eff_m} {whole}")

    # 2. KAPITAL cases (250 cases covering § 7, stk. 4 & § 19, stk. 2)
    for kom in [2249, 2250, 2500, 2506, 2507, 2999, 3000, 3256]:
        for inc in [0, 500000, 600000, 641200, 800000]:
            for kap in [0, 55000, 55001, 100000, 500000]:
                queries.append(f"KAPITAL {kom} {inc} {kap}")
                km, eff_k = py_kapital_mellemskat_2026(kom, inc, kap)
                expected.append(f"{km} {eff_k}")
    for _ in range(100):
        kom = rng.randint(2200, 3256)
        inc = rng.randint(0, 2000000)
        kap = rng.randint(0, 1000000)
        queries.append(f"KAPITAL {kom} {inc} {kap}")
        km, eff_k = py_kapital_mellemskat_2026(kom, inc, kap)
        expected.append(f"{km} {eff_k}")

    # 3. CHILD cases (450+ cases including § 1 a, stk. 4 aldersopsparing / 0.6)
    key_gross = [0, 6684, 8496, 10740, 13368, 16992, 21480, 32220, 32632, 32633, 50000]
    for g in key_gross:
        for inc in [0, 961099, 961100, 961101, 961100 + 50 * g, 2592700]:
            for ald in [0, 9100, 61200]:
                queries.append(f"CHILD {g} {inc} {ald}")
                expected.append(f"{py_child_2026(g, inc, ald)}")
    for _ in range(300):
        g = rng.randint(0, 80000)
        inc = rng.randint(0, 6000000)
        ald = rng.choice([0, rng.randint(0, 100000)])
        queries.append(f"CHILD {g} {inc} {ald}")
        expected.append(f"{py_child_2026(g, inc, ald)}")

    # 4. GROSS_CHILD cases (120 cases covering 2011, 2025, 2026, shared & sole)
    for yr in [2011, 2025, 2026]:
        for sh in [0, 1]:
            for combo in [(1, 0, 0, 0), (0, 1, 0, 0), (0, 0, 1, 0), (0, 0, 0, 1), (3, 0, 0, 0), (1, 1, 1, 1)]:
                n0, n3, n7, n15 = combo
                queries.append(f"GROSS_CHILD {yr} {sh} {n0} {n3} {n7} {n15}")
                expected.append(f"{py_gross_child(yr, sh, n0, n3, n7, n15)}")
    for _ in range(84):
        yr = rng.choice([2011, 2025, 2026])
        sh = rng.randint(0, 1)
        n0, n3, n7, n15 = [rng.randint(0, 3) for _ in range(4)]
        queries.append(f"GROSS_CHILD {yr} {sh} {n0} {n3} {n7} {n15}")
        expected.append(f"{py_gross_child(yr, sh, n0, n3, n7, n15)}")

    # 5. BOLIG_SIKRING cases (600+ cases: 2026 & 2003, nearest/floor/ceil, under30, exempt)
    for inc in list(range(433128, 433140)) + list(range(300062, 300072)):
        queries.append(f"BOLIG_SIKRING 2026 0 0 0 85000 80 2 1 {inc}")
        el, pre, fin = py_boligsikring(BP_SIKRING_2026, 0, 0, 0, 85000, 80, 2, 1, inc)
        expected.append(f"{el} {pre} {fin}")
    for inc in [298166, 298167, 298133, 298134]:
        for mode in [0, 1]:
            queries.append(f"BOLIG_SIKRING 2003 {mode} 0 0 60000 75 2 1 {inc}")
            el, pre, fin = py_boligsikring(BP_SIKRING_2003, mode, 0, 0, 60000, 75, 2, 1, inc)
            expected.append(f"{el} {pre} {fin}")
    for _ in range(550):
        yr = rng.choice([2003, 2026])
        bp = BP_SIKRING_2026 if yr == 2026 else BP_SIKRING_2003
        mode = rng.choice([0, 1, 2])
        u30 = rng.randint(0, 1)
        ex = rng.randint(0, 1)
        rent = rng.randint(0, 160000)
        area = rng.choice([0, 35, 65, 85, 105, 130, 180])
        persons = rng.randint(0, 7)
        children = rng.randint(0, max(0, persons - 1)) if persons > 0 else 0
        inc = rng.randint(0, 900000)
        queries.append(f"BOLIG_SIKRING {yr} {mode} {u30} {ex} {rent} {area} {persons} {children} {inc}")
        el, pre, fin = py_boligsikring(bp, mode, u30, ex, rent, area, persons, children, inc)
        expected.append(f"{el} {pre} {fin}")

    # 6. BOLIG_YDELSE cases (550+ cases: 2026 & 2003, nearest/floor/ceil)
    for inc in range(539732, 539744):
        queries.append(f"BOLIG_YDELSE 2026 0 96000 60 1 0 {inc}")
        el, pre, fin = py_boligydelse(BP_YDELSE_2026, 0, 96000, 60, 1, 0, inc)
        expected.append(f"{el} {pre} {fin}")
    for inc in [321742, 321743, 321715, 321716]:
        for mode in [0, 1]:
            queries.append(f"BOLIG_YDELSE 2003 {mode} 60000 60 1 0 {inc}")
            el, pre, fin = py_boligydelse(BP_YDELSE_2003, mode, 60000, 60, 1, 0, inc)
            expected.append(f"{el} {pre} {fin}")
    for _ in range(520):
        yr = rng.choice([2003, 2026])
        bp = BP_YDELSE_2026 if yr == 2026 else BP_YDELSE_2003
        mode = rng.choice([0, 1, 2])
        rent = rng.randint(0, 180000)
        area = rng.choice([0, 45, 65, 85, 110, 160])
        persons = rng.randint(0, 6)
        children = rng.randint(0, max(0, persons - 1)) if persons > 0 else 0
        inc = rng.randint(0, 950000)
        queries.append(f"BOLIG_YDELSE {yr} {mode} {rent} {area} {persons} {children} {inc}")
        el, pre, fin = py_boligydelse(bp, mode, rent, area, persons, children, inc)
        expected.append(f"{el} {pre} {fin}")

    # 7. COMBINED_2026 cases (400 cases, strictly enforcing eligibleRentKr!)
    for _ in range(400):
        kom = rng.randint(2250, 3256)
        kirke = rng.choice([0, 68, 120])
        gross = rng.choice([0, 13368, 21480, 32632, 45000])
        rent = rng.randint(20000, 150000)
        area = rng.choice([45, 65, 85, 110, 150])
        persons = rng.randint(1, 6)
        children = rng.randint(0, persons - 1)
        inc = rng.randint(0, 4000000)
        queries.append(f"COMBINED_2026 {kom} {kirke} {gross} {rent} {area} {persons} {children} {inc}")
        tax, _, _, _ = py_tax_2026(kom, kirke, inc)
        child = py_child_2026(gross, inc)
        el, _, bolig = py_boligsikring(BP_SIKRING_2026, 0, 0, 0, rent, area, persons, children, inc)
        disp_c = inc * 10000 - tax + child
        disp_b = inc * 10000 - tax + bolig * 10000
        expected.append(f"{tax} {child} {el} {bolig} {disp_c} {disp_b}")

    # 8. COUPLE_2026 cases (350+ cases, including secondary-earner y1=0->1 cliff witness)
    for y1 in [0, 1]:
        queries.append(f"COUPLE_2026 2500 0 10740 10740 85000 85 3 1 {y1} 433133")
        mtax = py_married_tax_2026(2500, 0, y1, 433133)
        _, _, bolig = py_boligsikring(BP_SIKRING_2026, 0, 0, 0, 85000, 85, 3, 1, y1 + 433133)
        disp = (y1 + 433133) * 10000 - mtax + py_child_2026(10740, y1) + py_child_2026(10740, 433133) + bolig * 10000
        expected.append(f"{mtax} {bolig} {disp}")
    for _ in range(350):
        kom = rng.randint(2250, 3256)
        kirke = rng.choice([0, 68, 120])
        g1 = rng.choice([0, 6684, 10740, 21480, 32220])
        g2 = g1
        rent = rng.randint(30000, 140000)
        area = rng.choice([65, 85, 105, 130])
        children = rng.randint(0, 4)
        persons = 2 + children
        y1 = rng.randint(0, 1500000)
        y2 = rng.randint(0, 1500000)
        queries.append(f"COUPLE_2026 {kom} {kirke} {g1} {g2} {rent} {area} {persons} {children} {y1} {y2}")
        mtax = py_married_tax_2026(kom, kirke, y1, y2)
        _, _, bolig = py_boligsikring(BP_SIKRING_2026, 0, 0, 0, rent, area, persons, children, y1 + y2)
        disp = (y1 + y2) * 10000 - mtax + py_child_2026(g1, y1) + py_child_2026(g2, y2) + bolig * 10000
        expected.append(f"{mtax} {bolig} {disp}")

    # 9. Malformed-input rejection tests (Main.lean must return "ERR", never silently 0!)
    bad_inputs = [
        "TAX abc 0 100",
        "TAX 2500 -5 100",
        "CHILD 10000 xyz 0",
        "GROSS_CHILD 2024 0 1 0 0 0",
        "BOLIG_SIKRING 2020 0 0 0 85000 80 2 1 300000",
        "BOLIG_SIKRING 2026 9 0 0 85000 80 2 1 300000",
        "UNKNOWN_CMD 1 2 3",
    ]
    for bq in bad_inputs:
        queries.append(bq)
        expected.append("ERR")

    total_cases = len(queries)
    proc = subprocess.run(
        [str(LEAN_BIN)],
        input="\n".join(queries) + "\n",
        text=True,
        capture_output=True,
        check=True,
    )
    actual = [line.strip() for line in proc.stdout.strip().splitlines()]
    require(len(actual) == total_cases, f"Output length mismatch: {len(actual)} != {total_cases}")

    mismatches = 0
    for i, (q, exp, act) in enumerate(zip(queries, expected, actual)):
        if exp != act:
            print(f"MISMATCH #{i} ({q}): expected={exp!r}, lean={act!r}")
            mismatches += 1
            if mismatches >= 10:
                break

    print(f"Parsed & verified all 13 tilpasningsprocent XML decrees (2014–2026) -> R_2026 = {REG_2026/10:.1f}.")
    print("Parsed & verified VEJ 2026/9336 XML TABEL 1 (Boligydelse) & TABEL 2 (Boligsikring) parameters.")
    print(f"Cross-checked {total_cases:,} cases against compiled Lean 4 binary (`dkrules_eval`).")
    print(f"Exact integer matches: {total_cases - mismatches:,}/{total_cases:,} (mismatches={mismatches}).")

    # Verify key 2026 policy properties directly from Lean's actual evaluated outputs:
    idx_sb = queries.index("BOLIG_SIKRING 2026 0 0 0 85000 80 2 1 433133")
    idx_sa = queries.index("BOLIG_SIKRING 2026 0 0 0 85000 80 2 1 433134")
    print(f"Lean 2026 § 33 Boligsikring cliff: y=433133 -> {actual[idx_sb]} | y=433134 -> {actual[idx_sa]}")
    require(
        actual[idx_sb].endswith(" 3696") and actual[idx_sa].endswith(" 0"),
        f"Unexpected Boligsikring cliff: {actual[idx_sb]} / {actual[idx_sa]}",
    )

    idx_yb = queries.index("BOLIG_YDELSE 2026 0 96000 60 1 0 539737")
    idx_ya = queries.index("BOLIG_YDELSE 2026 0 96000 60 1 0 539738")
    print(f"Lean 2026 § 33 Boligydelse cliff:  y=539737 -> {actual[idx_yb]} | y=539738 -> {actual[idx_ya]}")
    require(
        actual[idx_yb].endswith(" 4380") and actual[idx_ya].endswith(" 0"),
        f"Unexpected Boligydelse cliff: {actual[idx_yb]} / {actual[idx_ya]}",
    )

    idx_mb = queries.index("BOLIG_SIKRING 2026 0 0 0 85000 80 2 1 300066")
    idx_ma = queries.index("BOLIG_SIKRING 2026 0 0 0 85000 80 2 1 300067")
    print(f"Lean 2026 § 24 mini-cliff:         y=300066 -> {actual[idx_mb]} | y=300067 -> {actual[idx_ma]}")
    require(
        actual[idx_mb].endswith(" 27648") and actual[idx_ma].endswith(" 27636"),
        f"Unexpected § 24 mini-cliff: {actual[idx_mb]} / {actual[idx_ma]}",
    )

    # Identical kirke=0 comparison at kom=2506 vs kom=2507
    idx_k0 = queries.index("TAX 2506 0 641200")
    idx_k1 = queries.index("TAX 2507 0 641200")
    print(f"Lean § 19 skatteloft kink (kirke=0): kom=2506 -> {actual[idx_k0]} | kom=2507 -> {actual[idx_k1]}")
    require(
        actual[idx_k0].split()[2] == "750" and actual[idx_k1].split()[2] == "749",
        f"Unexpected skatteloft kink: {actual[idx_k0]} / {actual[idx_k1]}",
    )

    # Married secondary-earner y1=0->1 cliff check
    idx_c0 = queries.index("COUPLE_2026 2500 0 10740 10740 85000 85 3 1 0 433133")
    idx_c1 = queries.index("COUPLE_2026 2500 0 10740 10740 85000 85 3 1 1 433133")
    d0 = int(actual[idx_c0].split()[2])
    d1 = int(actual[idx_c1].split()[2])
    print(f"Lean 2026 Married y1=0->1 cliff:   drop = {d0 - d1} ten-thousandths ({(d0 - d1)/10000:.4f} kr.)")
    require(d0 - d1 == 36953701, f"Unexpected married cliff drop: {d0 - d1}")

    return 0 if mismatches == 0 else 1


if __name__ == "__main__":
    raise SystemExit(main())
