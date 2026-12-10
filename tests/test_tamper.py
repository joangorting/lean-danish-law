#!/usr/bin/env python3
"""
Negative controls (tamper tests) & unit tests for lean-danish-law.

Every tamper test constructs a Lean 4 proof claim with a deliberately corrupted
BST or fault expectation and asserts that Lean 4's kernel REJECTS it (non-zero exit).
"""
from __future__ import annotations

import os
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
ELAN_HOME = os.environ.get("ELAN_HOME", os.path.expanduser("~/.elan"))


def run_lean_snippet(code: str) -> subprocess.CompletedProcess:
    env = os.environ.copy()
    env["ELAN_HOME"] = ELAN_HOME
    env["PATH"] = f"{ELAN_HOME}/bin:" + env.get("PATH", "")
    return subprocess.run(
        ["nice", "-n", "19", "lake", "env", "lean", "--stdin"],
        input=code,
        text=True,
        capture_output=True,
        cwd=str(ROOT),
        env=env,
        timeout=60,
    )


def test_positive_and_negative_controls() -> None:
    print("[tamper] Running positive baseline + 8 negative tamper controls against Lean 4 kernel...")

    # 0. Positive sanity check (MUST PASS)
    pos_code = """
import DkLaw.Basic
open DkLaw

def goodTree : BST ParaInfo :=
  .node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf)
        "2" ⟨"repealed", 0, []⟩
        (.node .leaf "3" ⟨"active", 3, [2]⟩ .leaf)

def goodLaw : Law := ⟨"A2026TEST001", "/eli/test/1", "LBKH", "Test", "Test", goodTree⟩

theorem t_sorted : goodTree.isSorted = true := by decide +kernel
theorem t_valid : checkIntParaRefs goodLaw [⟨"§ 1", "1", 2⟩, ⟨"§ 1", "3", 3⟩] = [] := by decide +kernel
theorem t_faults :
  checkIntParaRefs goodLaw [⟨"§ 1", "99", 0⟩, ⟨"§ 1", "2", 0⟩, ⟨"§ 1", "3", 2⟩, ⟨"§ 1", "1", 5⟩] =
  [ ⟨"§ 1", "§ 99", "missing_para"⟩,
    ⟨"§ 1", "§ 2", "repealed_para"⟩,
    ⟨"§ 1", "§ 3, stk. 2", "repealed_stk"⟩,
    ⟨"§ 1", "§ 1, stk. 5", "stk_out_of_range"⟩ ] := by decide +kernel
"""
    r0 = run_lean_snippet(pos_code)
    assert r0.returncode == 0, f"Positive baseline FAILED:\n{r0.stdout}\n{r0.stderr}"
    print("  [PASS] 0. Positive baseline (sorted BST + valid refs + all 4 fault kinds)")

    # 1. Tamper: Unsorted BST (swapped keys "3" < "2") -> MUST FAIL
    t1 = """
import DkLaw.Basic
open DkLaw

def badTree : BST ParaInfo :=
  .node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf

theorem t_bad_sorted : badTree.isSorted = true := by decide +kernel
"""
    r1 = run_lean_snippet(t1)
    assert r1.returncode != 0, "Tamper 1 (unsorted BST) unexpectedly PASSED!"
    print("  [PASS] 1. Negative control: Unsorted BST rejected by Lean kernel")

    # 2. Tamper: Duplicate key in BST -> MUST FAIL (strict < required!)
    t2 = """
import DkLaw.Basic
open DkLaw

def dupTree : BST ParaInfo :=
  .node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "2" ⟨"repealed", 0, []⟩ .leaf

theorem t_dup_sorted : dupTree.isSorted = true := by decide +kernel
"""
    r2 = run_lean_snippet(t2)
    assert r2.returncode != 0, "Tamper 2 (duplicate BST key) unexpectedly PASSED!"
    print("  [PASS] 2. Negative control: Duplicate BST key rejected by Lean kernel")

    # 3. Tamper: Suppressing a real missing_para fault (claiming = []) -> MUST FAIL
    t3 = """
import DkLaw.Basic
open DkLaw

def goodTree : BST ParaInfo := .node .leaf "1" ⟨"active", 2, []⟩ .leaf
def goodLaw : Law := ⟨"A2026TEST001", "/eli/test/1", "LBKH", "Test", "Test", goodTree⟩

theorem t_hide_fault : checkIntParaRefs goodLaw [⟨"§ 1", "99", 0⟩] = [] := by decide +kernel
"""
    r3 = run_lean_snippet(t3)
    assert r3.returncode != 0, "Tamper 3 (hidden missing_para fault) unexpectedly PASSED!"
    print("  [PASS] 3. Negative control: Suppressed missing_para fault rejected by Lean kernel")

    # 4. Tamper: Fabricating a fake fault on a valid reference -> MUST FAIL
    t4 = """
import DkLaw.Basic
open DkLaw

def goodTree : BST ParaInfo := .node .leaf "1" ⟨"active", 2, []⟩ .leaf
def goodLaw : Law := ⟨"A2026TEST001", "/eli/test/1", "LBKH", "Test", "Test", goodTree⟩

theorem t_fake_fault :
  checkIntParaRefs goodLaw [⟨"§ 1", "1", 2⟩] = [⟨"§ 1", "§ 1", "missing_para"⟩] := by decide +kernel
"""
    r4 = run_lean_snippet(t4)
    assert r4.returncode != 0, "Tamper 4 (fabricated fault) unexpectedly PASSED!"
    print("  [PASS] 4. Negative control: Fabricated false fault rejected by Lean kernel")

    # 5. Tamper: Hiding a repealed_stk fault -> MUST FAIL
    t5 = """
import DkLaw.Basic
open DkLaw

def goodTree : BST ParaInfo := .node .leaf "1" ⟨"active", 3, [2]⟩ .leaf
def goodLaw : Law := ⟨"A2026TEST001", "/eli/test/1", "LBKH", "Test", "Test", goodTree⟩

theorem t_hide_rep_stk : checkIntParaRefs goodLaw [⟨"§ 1", "1", 2⟩] = [] := by decide +kernel
"""
    r5 = run_lean_snippet(t5)
    assert r5.returncode != 0, "Tamper 5 (hidden repealed_stk fault) unexpectedly PASSED!"
    print("  [PASS] 5. Negative control: Suppressed repealed_stk fault rejected by Lean kernel")

    # 6. Tamper: Hiding a cross-law external stk_out_of_range fault -> MUST FAIL
    t6 = """
import DkLaw.Basic
open DkLaw

def targetTree : BST ParaInfo := .node .leaf "50" ⟨"active", 2, []⟩ .leaf
def targetLaw : Law := ⟨"A2026TGT001", "/eli/test/tgt", "LBKH", "Target", "Target", targetTree⟩

theorem t_hide_ext_oob :
  checkExtParaRefsTo targetLaw [⟨"§ 1", "A2026TGT001", "50", 3⟩] = [] := by decide +kernel
"""
    r6 = run_lean_snippet(t6)
    assert r6.returncode != 0, "Tamper 6 (hidden external stk_out_of_range fault) unexpectedly PASSED!"
    print("  [PASS] 6. Negative control: Suppressed cross-law stk_out_of_range fault rejected by Lean kernel")

    # 7. Tamper: Hiding an outside-corpus Layer 1 <Meta> <Ref_Accn> -> MUST FAIL
    t7 = """
import DkLaw.Basic
open DkLaw

def idxTree : BST String := .node .leaf "A20260000129" "LBKH" .leaf

theorem t_hide_meta_missing :
  checkMetaRefs idxTree [⟨"ref_1", "A19999999999"⟩] = [] := by decide +kernel
"""
    r7 = run_lean_snippet(t7)
    assert r7.returncode != 0, "Tamper 7 (hidden Layer 1 MetaRef miss) unexpectedly PASSED!"
    print("  [PASS] 7. Negative control: Suppressed Layer 1 MetaRef miss rejected by Lean kernel")

    # 8. Tamper: Wrong bucket assignment in sharded Index -> MUST FAIL
    t8 = """
import DkLaw.Basic
open DkLaw

def wrongBucketTree : BST String := .node .leaf "A20260000129" "LBKH" .leaf

theorem t_wrong_bucket :
  wrongBucketTree.allInBucket ((accnBucket "A20260000129" + 1) % 32) = true := by decide +kernel
"""
    r8 = run_lean_snippet(t8)
    assert r8.returncode != 0, "Tamper 8 (wrong Index bucket partition) unexpectedly PASSED!"
    print("  [PASS] 8. Negative control: Misplaced sharded-index bucket rejected by Lean kernel")

    print("[tamper] ALL 9 controls (1 positive + 8 negative) PASSED!")


def test_parser_unit() -> None:
    sys.path.insert(0, str(ROOT / "tools"))
    import parse_xml as px

    print("[unit] Running parser unit tests...")
    # 1. Paragraph header expansion
    assert px.expand_para_header("§\xa014 a.") == ["14 a"]
    assert px.expand_para_header("§ 6 A.") == ["6 a"]
    assert px.expand_para_header("§§ 51-54.") == ["51", "52", "53", "54"]
    assert px.expand_para_header("§§ 24-24 c.") == ["24", "24 a", "24 b", "24 c"]
    assert px.expand_para_header("§§ 15 c og 15 d.") == ["15 c", "15 d"]

    # 2. Danish citation parsing edge cases
    # Must NOT treat "§ 5 i lov om..." as "5 i"!
    reg = {"by_name": {"straffeloven": "A_STRAF", "lov om fuldbyrdelse af straf m.v": "A_FULDB"}, "by_num_year": {}}
    stks = [
        {"para": "11", "stk": 1, "site": "§ 11", "text": "som nævnt i § 10, nr. 2, § 12, stk. 1, og § 78 a, stk. 3, i lov om fuldbyrdelse af straf m.v."},
        {"para": "27", "stk": 1, "site": "§ 27", "text": "har tavshedspligt, jf. straffelovens § 152 og §§ 152 c-152 f, med hensyn til oplysninger."},
        {"para": "51", "stk": 3, "site": "§ 51, stk. 3", "text": "jf. § 49, stk. 2, 234 kr. (2010-niveau) eller derunder."},
        {"para": "2", "stk": 1, "site": "§ 2, stk. 1", "text": "§§ 3-9, 12-13, 15, stk. 1, 16-18 og 20 anvendes i forhold til stater."},
        {"para": "41", "stk": 1, "site": "§ 41, stk. 1", "text": "Overtrædelse af §§ 26 og 38, stk. 1 og 4, straffes med bøde."},
    ]
    int_refs, ext_refs, _ = px.extract_citations_from_doc("A_SELF", stks, reg)

    # Check external resolution for § 11 and § 27
    ext_keys = {(r["site"], r["targetAccn"], r["targetPara"], r["targetStk"]) for r in ext_refs}
    assert ("§ 11", "A_FULDB", "10", 0) in ext_keys, ext_keys
    assert ("§ 11", "A_FULDB", "12", 1) in ext_keys, ext_keys
    assert ("§ 11", "A_FULDB", "78 a", 3) in ext_keys, ext_keys
    assert ("§ 27", "A_STRAF", "152", 0) in ext_keys, ext_keys
    assert ("§ 27", "A_STRAF", "152 c", 0) in ext_keys, ext_keys
    assert ("§ 27", "A_STRAF", "152 f", 0) in ext_keys, ext_keys

    # Check internal parsing: NO "234" stk, NO "16" stk on § 15, NO stk 4 on § 26!
    int_keys = {(r["site"], r["targetPara"], r["targetStk"]) for r in int_refs}
    assert ("§ 51, stk. 3", "49", 2) in int_keys, int_keys
    assert ("§ 51, stk. 3", "49", 234) not in int_keys, int_keys
    assert ("§ 2, stk. 1", "15", 1) in int_keys, int_keys
    assert ("§ 2, stk. 1", "15", 16) not in int_keys, int_keys
    assert ("§ 2, stk. 1", "16", 0) in int_keys, int_keys
    assert ("§ 2, stk. 1", "20", 0) in int_keys, int_keys
    assert ("§ 41, stk. 1", "26", 0) in int_keys, int_keys
    assert ("§ 41, stk. 1", "26", 4) not in int_keys, int_keys
    assert ("§ 41, stk. 1", "38", 1) in int_keys, int_keys
    assert ("§ 41, stk. 1", "38", 4) in int_keys, int_keys

    # 3. v4/v5 Danish legal edge cases: zero-width joiner, 350 kr., "§ 16 i 3 måneder", penalty boilerplate, BEKH parent law
    reg2 = {"by_name": {"straffeloven": "A_STRAF", "adoptionsloven": "A_ADOPT", "arbejdsmiljøloven": "A_AM"}, "by_num_year": {}}
    stks2 = [
        {"para": "71", "stk": 2, "site": "§ 71, stk. 2", "text": "adoption uden samtykke efter § 9, stk. 3, i adopti\u200donsloven skal kommunalbestyrelsen."},
        {"para": "25 b", "stk": 6, "site": "§ 25 b, stk. 6", "text": "boligstøtte efter stk. 2, 350 kr. (2024-niveau), nedsættes."},
        {"para": "86", "stk": 15, "site": "§ 86, stk. 15", "text": "ret til kontanthjælp efter § 16 i 3 sammenhængende måneder."},
        {"para": "23", "stk": 1, "site": "§ 23, stk. 1", "text": "Medmindre højere straf er forskyldt efter straffeloven, straffes overtrædelse af § 2, stk. 3, med bøde."},
    ]
    int2, ext2, _ = px.extract_citations_from_doc("A_SELF", stks2, reg2, doc_type="LBKH")
    int2_keys = {(r["site"], r["targetPara"], r["targetStk"]) for r in int2}
    ext2_keys = {(r["site"], r["targetAccn"], r["targetPara"], r["targetStk"]) for r in ext2}
    assert ("§ 71, stk. 2", "A_ADOPT", "9", 3) in ext2_keys, ext2_keys
    assert ("§ 25 b, stk. 6", "25 b", 2) in int2_keys, int2_keys
    assert ("§ 25 b, stk. 6", "25 b", 35) not in int2_keys, int2_keys
    assert ("§ 86, stk. 15", "16", 0) in int2_keys, int2_keys
    assert ("§ 86, stk. 15", "16 i", 0) not in int2_keys, int2_keys
    assert ("§ 23, stk. 1", "2", 3) in int2_keys, int2_keys
    assert ("§ 23, stk. 1", "A_STRAF", "2", 3) not in ext2_keys, ext2_keys

    # BEKH: "bekendtgørelsens § 4" = internal, "lovens § 72" = external to parent law A_AM
    bek_stks = [
        {"para": "10", "stk": 1, "site": "§ 10", "text": "Overtrædelse af bekendtgørelsens § 4 eller lovens § 72 straffes med bøde."},
    ]
    bint, bext, _ = px.extract_citations_from_doc("B_SELF", bek_stks, reg2, doc_type="BEKH", parent_law_accn="A_AM")
    assert {("§ 10", "4", 0)} == {(r["site"], r["targetPara"], r["targetStk"]) for r in bint}, bint
    assert {("§ 10", "A_AM", "72", 0)} == {(r["site"], r["targetAccn"], r["targetPara"], r["targetStk"]) for r in bext}, bext

    # 4. v6 Danish legal edge cases: litra b-d + "i lov om", "henholdsvis", descriptive "om ..." bridge,
    #    historical LBK pinning in transitional clauses, and "Fra samme tidspunkt ophæves"
    reg3 = {
        "by_name": {
            "lov om finansiel virksomhed": "A_FIN",
            "lov om tjenestemandspension": "A_TJEN",
            "lov om ferie": "A_FERIE_2024",
            "lov om kommunernes styrelse": "A_KOM",
        },
        "by_num_year": {
            ("LBK", 152, 2024): "A_FERIE_2024",
        },
    }
    stks3 = [
        {"para": "1", "stk": 1, "site": "§ 1", "text": "Bestemmelserne i §§ 45, 53, stk. 2, 59, stk. 1, litra b-d, i lov om finansiel virksomhed finder anvendelse."},
        {"para": "2", "stk": 1, "site": "§ 2", "text": "Bestemmelserne i § 27 henholdsvis § 27 a i lov om tjenestemandspension finder tilsvarende anvendelse."},
        {"para": "3", "stk": 1, "site": "§ 3", "text": "§ 233, § 234, stk. 1-3, og § 235 om konkurs i lov om finansiel virksomhed finder anvendelse."},
        {"para": "4", "stk": 1, "site": "§ 4", "text": "§ 28, stk. 3, om rigsrevisors undersøgelser, § 28 a, stk. 2, om økonomisk opfølgning og § 37 om regnskab i lov om kommunernes styrelse."},
        {"para": "5", "stk": 1, "site": "§ 5", "text": "Optjent ferie, der efter § 48 a, stk. 2, i lov om ferie, jf. lovbekendtgørelse nr. 1177 af 9. oktober 2015, overføres."},
        {"para": "6", "stk": 1, "site": "§ 6", "text": "Fra samme tidspunkt ophæves § 77 i forordning af 13. december 1793 om vejvæsenet."},
    ]
    int3, ext3, st3 = px.extract_citations_from_doc("A_FERIE_2024", stks3, reg3, doc_type="LBKH")
    assert len(int3) == 0, f"Expected 0 internal refs from external/historical/repeal clauses, got: {int3}"
    ext3_keys = {(r["site"], r["targetAccn"], r["targetPara"], r["targetStk"]) for r in ext3}
    assert ("§ 1", "A_FIN", "45", 0) in ext3_keys, ext3_keys
    assert ("§ 1", "A_FIN", "59", 1) in ext3_keys, ext3_keys
    assert ("§ 2", "A_TJEN", "27", 0) in ext3_keys, ext3_keys
    assert ("§ 2", "A_TJEN", "27 a", 0) in ext3_keys, ext3_keys
    assert ("§ 3", "A_FIN", "234", 2) in ext3_keys, ext3_keys
    assert ("§ 4", "A_KOM", "28 a", 2) in ext3_keys, ext3_keys
    assert st3.get("historical_lbk_skipped", 0) >= 1, st3

    # 5. v7 Danish legal edge cases: numbered list items "2)" / "3)", "nedlukningsbekendtgørelsen",
    #    "som sat i kraft for Færøerne", long enum ending in "kapitel 23 i barnets lov",
    #    numbered delegation list in BEKH, and "denne lovs § 4" inside a BEKH
    reg4 = {
        "by_name": {
            "nedlukningsbekendtgørelsen": "B_NEDLUK",
            "barnets lov": "A_BARN",
            "lov om finansiel virksomhed": "A_FIN",
            "lov om naturbeskyttelse": "A_NATUR",
            "lov om leje": "A_LEJE",
        },
        "by_num_year": {},
    }
    stks4 = [
        {"para": "66", "stk": 1, "site": "§ 66", "text": "tilsidesætter §§ 27 og 55, 2) med bøde hvis han overtræder § 32, stk. 2, 3) undlader indberetning."},
        {"para": "16", "stk": 1, "site": "§ 16, stk. 1", "text": "minkspecifikke anlægsaktiver, jf. § 6, stk. 1-4, og § 7 i nedlukningsbekendtgørelsen."},
        {"para": "12", "stk": 1, "site": "§ 12, stk. 1", "text": "engagementer omfattet af § 145, stk. 4 og 5, i lov om finansiel virksomhed, som sat i kraft for Færøerne ved anordning."},
        {"para": "62 x", "stk": 1, "site": "§ 62 x, stk. 1", "text": "finder § 50, stk. 1-6, § 51, stk. 1, og kapitel 23 i barnets lov anvendelse."},
        {"para": "1", "stk": 1, "site": "§ 1, stk. 1", "text": "92) Lov om afgift efter denne lovs § 4, stk. 1."},
        {"para": "7", "stk": 12, "site": "§ 7, stk. 12", "text": "Følgende dispensationer i lov om naturbeskyttelse er omfattet: 1) Dispensation fra § 17, stk. 2. 2) Dispensation fra § 19."},
    ]
    int4, ext4, st4 = px.extract_citations_from_doc("B_SELF", stks4, reg4, doc_type="BEKH")
    int4_keys = {(r["site"], r["targetPara"], r["targetStk"]) for r in int4}
    ext4_keys = {(r["site"], r["targetAccn"], r["targetPara"], r["targetStk"]) for r in ext4}
    # No "2)" as § 2, no "3)" as stk. 3!
    assert ("§ 66", "27", 0) in int4_keys and ("§ 66", "55", 0) in int4_keys, int4_keys
    assert ("§ 66", "2", 0) not in int4_keys, int4_keys
    assert ("§ 66", "32", 2) in int4_keys and ("§ 66", "32", 3) not in int4_keys, int4_keys
    # BEKH -> BEKH resolved via compound popularTitle!
    assert ("§ 16, stk. 1", "B_NEDLUK", "6", 1) in ext4_keys, ext4_keys
    assert ("§ 16, stk. 1", "B_NEDLUK", "7", 0) in ext4_keys, ext4_keys
    # Territorial Faroe version skipped cleanly!
    assert st4.get("territorial_version_skipped", 0) >= 2, st4
    assert not any(r["site"] == "§ 12, stk. 1" for r in ext4), ext4
    # Long enum ending in "kapitel 23 i barnets lov" resolved to A_BARN!
    assert ("§ 62 x, stk. 1", "A_BARN", "50", 1) in ext4_keys, ext4_keys
    assert not any(r["site"] == "§ 62 x, stk. 1" for r in int4), int4
    # "denne lovs" inside BEKH NOT treated as internal!
    assert not any(r["site"] == "§ 1, stk. 1" for r in int4), int4
    # Numbered delegation list in BEKH resolved to A_NATUR!
    assert ("§ 7, stk. 12", "A_NATUR", "17", 2) in ext4_keys, ext4_keys
    assert ("§ 7, stk. 12", "A_NATUR", "19", 0) in ext4_keys, ext4_keys
    assert not any(r["site"] == "§ 7, stk. 12" for r in int4), int4

    # 6. v7.1: "stk. 8-10 i konkursloven" (preposition "i" after stk range),
    #    "straffelovens kapitel 12 eller 13 eller §§ 210, 215", and possessive + historical LBK
    reg5 = {
        "by_name": {"konkursloven": "A_KONK", "straffeloven": "A_STRAF", "ligningsloven": "A_LIGN"},
        "by_num_year": {},
    }
    stks5 = [
        {"para": "0", "stk": 0, "site": "Indledning (hjemmel)", "text": "I medfør af § 6 a, stk. 8-10 i konkursloven, jf. lovbekendtgørelse nr. 1162 af 9. november 2024, fastsættes:"},
        {"para": "9", "stk": 15, "site": "§ 9, stk. 15", "text": "overtrædelse af straffelovens kapitel 12 eller 13 eller §§ 210, 215 eller § 260, stk. 2."},
        {"para": "3", "stk": 1, "site": "§ 3, stk. 1", "text": "lejeværdiberegning, jf. ligningslovens § 15 C, jf. lovbekendtgørelse nr. 819 af 3. november 1997."},
    ]
    int5, ext5, st5 = px.extract_citations_from_doc("A_SELF", stks5, reg5, doc_type="LBKH")
    assert len(int5) == 0, int5
    ext5_keys = {(r["site"], r["targetAccn"], r["targetPara"], r["targetStk"]) for r in ext5}
    assert ("Indledning (hjemmel)", "A_KONK", "6 a", 8) in ext5_keys, ext5_keys
    assert ("Indledning (hjemmel)", "A_KONK", "6 a", 10) in ext5_keys, ext5_keys
    assert ("§ 9, stk. 15", "A_STRAF", "210", 0) in ext5_keys, ext5_keys
    assert ("§ 9, stk. 15", "A_STRAF", "260", 2) in ext5_keys, ext5_keys
    assert not any(r["site"] == "§ 3, stk. 1" for r in ext5), ext5
    assert st5.get("historical_lbk_skipped", 0) >= 1, st5

    print("  [PASS] All parser unit tests passed!")


if __name__ == "__main__":
    test_parser_unit()
    test_positive_and_negative_controls()
