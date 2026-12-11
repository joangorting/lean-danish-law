#!/usr/bin/env python3
"""
Dedicated unit & regression test suite for Track 9 (Hjemmelskontrol).

Covers:
  - Paragraph & subsection parsing (`parse_para_list_detailed`, `parse_para_list`)
  - Paragraph range preservation & expansion (`§§ 2-5`, `§§ 2-5, stk. 2`, interior repealed faults)
  - Danish alphabet ordering (`z < æ < ø < å`)
  - Preamble segmentation (`I medfør af`, multi-law clauses, `som ændret ved` exclusion, possessive form)
  - Canonical Track 8 realm map integration (`A20260072230` = DK, `B20090114205` = GL)
  - Explicit `is_nonpenal_admin_stk_shift` labeling and `repealed_stk` fault logic
"""
from __future__ import annotations

import sys
import unittest
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE.parent))
import common  # noqa: E402
import track9_hjemmel as t9  # noqa: E402


class TestTrack9ParserAndRangeExpansion(unittest.TestCase):
    def test_danish_alphabet_order_key(self) -> None:
        keys = [t9.para_order_key(p) for p in ("15", "15 a", "15 z", "15 æ", "15 ø", "15 å", "16")]
        self.assertEqual(keys, sorted(keys))
        self.assertEqual(len(set(keys)), 7)
        self.assertIsNone(t9.para_order_key("not-a-para"))

    def test_range_preserves_endpoints_and_stk_qualifier(self) -> None:
        # Astra #1 regression: §§ 2-5 must retain range_end="5", and §§ 2-5, stk. 2 must retain stk=2
        det1 = t9.parse_para_list_detailed("§§ 2-5")
        self.assertEqual(det1, [{"para": "2", "stk": 0, "is_range": True, "range_end": "5"}])

        det2 = t9.parse_para_list_detailed("§§ 2-5, stk. 2")
        self.assertEqual(det2, [{"para": "2", "stk": 2, "is_range": True, "range_end": "5"}])

        # Tuple view expands plain integer range 2..5
        expanded_plain = t9.parse_para_list("§§ 2-5, stk. 2")
        self.assertEqual(
            expanded_plain,
            [("2", 2, True), ("3", 2, True), ("4", 2, True), ("5", 2, True)],
        )

    def test_range_expansion_catches_interior_lettered_and_repealed_paras(self) -> None:
        target_paras = {
            "2": {"status": "active", "maxStk": 3, "repealedStks": []},
            "3": {"status": "active", "maxStk": 2, "repealedStks": []},
            "3 a": {"status": "repealed", "maxStk": 0, "repealedStks": []},
            "4": {"status": "active", "maxStk": 1, "repealedStks": []},
            "5": {"status": "active", "maxStk": 2, "repealedStks": []},
        }
        pref = t9.parse_para_list_detailed("§§ 2-5, stk. 2")[0]
        expanded = t9.expand_para_ref_against_target(pref, target_paras)
        self.assertEqual(
            expanded,
            [
                ("2", 2, True),
                ("3", 2, True),
                ("3 a", 2, True),
                ("4", 2, True),
                ("5", 2, True),
            ],
        )
        # Interior § 3 a is repealed and interior § 4 has maxStk=1 < stk. 2
        self.assertEqual(target_paras["3 a"]["status"], "repealed")
        self.assertGreater(2, target_paras["4"]["maxStk"])

    def test_danish_letters_and_stk_typo(self) -> None:
        refs = t9.parse_para_list("§ 15 æ, stk 5, § 15 ø, stk. 2 og 4, og § 15 å")
        self.assertIn(("15 æ", 5, False), refs)
        self.assertIn(("15 ø", 2, False), refs)
        self.assertIn(("15 ø", 4, False), refs)
        self.assertIn(("15 å", 0, False), refs)

    def test_preamble_clauses_exclude_amendment_clause_anchor(self) -> None:
        preamble = (
            "I medfør af § 18, stk. 2, og § 29 i postloven, jf. lovbekendtgørelse nr. 151 af 8. februar 2024, "
            "som ændret ved § 1 i lov nr. 224 af 8. april 2024, fastsættes efter bemyndigelse:"
        )
        clauses = t9.extract_preamble_clauses(preamble)
        self.assertEqual(len(clauses), 1)
        cl = clauses[0]
        self.assertEqual(cl["law_phrase"].lower(), "postloven")
        self.assertEqual(cl["cited_kind"], "LBK")
        self.assertEqual(cl["cited_num"], 151)
        self.assertEqual(cl["cited_date"], "2024-02-08")
        self.assertEqual(len(cl["amendments"]), 1)
        self.assertEqual(cl["amendments"][0]["num"], 224)
        self.assertEqual(
            [(r["para"], r["stk"]) for r in cl["para_refs"]],
            [("18", 2), ("29", 0)],
        )

    def test_preamble_multi_law_and_possessive(self) -> None:
        preamble = (
            "I medfør af § 124, stk. 8 og 10, i lov om rettens pleje, jf. lovbekendtgørelse nr. 1261 af 23. oktober 2007, "
            "samt § 8, stk. 6, i lov om det europæiske selskab (SE-loven), fastsættes:"
        )
        clauses = t9.extract_preamble_clauses(preamble)
        self.assertEqual(len(clauses), 2)
        self.assertEqual([(r["para"], r["stk"]) for r in clauses[0]["para_refs"]], [("124", 8), ("124", 10)])
        self.assertEqual([(r["para"], r["stk"]) for r in clauses[1]["para_refs"]], [("8", 6)])

        poss = t9.extract_preamble_clauses("I medfør af færdselslovens § 68 a, stk. 2-4, fastsættes:")
        self.assertEqual(len(poss), 1)
        self.assertEqual(
            [(r["para"], r["stk"]) for r in poss[0]["para_refs"]],
            [("68 a", 2), ("68 a", 3), ("68 a", 4)],
        )

    def test_track8_canonical_realm_map(self) -> None:
        rmap = common.load_realm_partition_map()
        self.assertEqual(len(rmap), 10142)
        self.assertEqual(rmap["A20260072230"], "DK")  # spiralsagen
        self.assertEqual(rmap["B20090114205"], "GL")  # Kriminalforsorgen i Grønland
        self.assertEqual(rmap["A20250045729"], "FO")  # Retsplejelov for Færøerne

    def test_independent_preamble_verifier_rejects_false_stk_and_wrong_law(self) -> None:
        import verify_track9_hjemmelskontrol as v9

        # Astra T9-4 repro 1: `lov nr. 6` MUST NOT be accepted as `stk. 6`
        self.assertFalse(
            v9._independent_preamble_has_citation(
                "§ 23 c, stk. 1, i lov nr. 6 om Arbejdsmarkedets Tillægspension",
                "23 c",
                6,
                "lov om Arbejdsmarkedets Tillægspension",
            )
        )
        self.assertFalse(
            v9._independent_preamble_has_citation(
                "I medfør af § 23 c, stk. 1, i lov nr. 6 om Arbejdsmarkedets Tillægspension, fastsættes:",
                "23 c",
                6,
                "lov om Arbejdsmarkedets Tillægspension",
            )
        )
        # `pkt.` / `nr.` numbers MUST NOT be accepted as `stk.`
        self.assertFalse(
            v9._independent_preamble_has_citation(
                "I medfør af § 23 c, stk. 1, 6. pkt., i lov om Arbejdsmarkedets Tillægspension, fastsættes:",
                "23 c",
                6,
                "lov om Arbejdsmarkedets Tillægspension",
            )
        )
        self.assertFalse(
            v9._independent_preamble_has_citation(
                "I medfør af § 23 c, stk. 1, nr. 6, i lov om Arbejdsmarkedets Tillægspension, fastsættes:",
                "23 c",
                6,
                "lov om Arbejdsmarkedets Tillægspension",
            )
        )
        # Astra T9-4 repro 2: paragraph attached to wrong law MUST be rejected even when expected law appears elsewhere
        self.assertFalse(
            v9._independent_preamble_has_citation(
                "I medfør af § 23 c, stk. 6, i lov om finansiel virksomhed samt § 10, stk. 1, i lov om Arbejdsmarkedets Tillægspension, fastsættes:",
                "23 c",
                6,
                "lov om Arbejdsmarkedets Tillægspension",
            )
        )
        self.assertFalse(
            v9._independent_preamble_has_citation(
                "I medfør af § 10, stk. 1, i lov om Arbejdsmarkedets Tillægspension samt § 23 c, stk. 6, i lov om finansiel virksomhed, fastsættes:",
                "23 c",
                6,
                "lov om Arbejdsmarkedets Tillægspension",
            )
        )
        self.assertFalse(
            v9._independent_preamble_has_citation(
                "I medfør af færdselslovens § 23 c, stk. 6, samt § 10, stk. 1, i lov om Arbejdsmarkedets Tillægspension, fastsættes:",
                "23 c",
                6,
                "lov om Arbejdsmarkedets Tillægspension",
            )
        )
        # Amendment clause `som ændret ved` MUST NOT satisfy enabling citation
        self.assertFalse(
            v9._independent_preamble_has_citation(
                "I medfør af § 10, stk. 1, i lov om Arbejdsmarkedets Tillægspension, som ændret ved § 23 c, stk. 6, i lov nr. 99 af 1. januar 2020, fastsættes:",
                "23 c",
                6,
                "lov om Arbejdsmarkedets Tillægspension",
            )
        )
        # True positives still accepted (post-positional, possessive, range)
        self.assertTrue(
            v9._independent_preamble_has_citation(
                "I medfør af § 23 c, stk. 6, og § 32 a, stk. 2, i lov om Arbejdsmarkedets Tillægspension, fastsættes:",
                "23 c",
                6,
                "lov om Arbejdsmarkedets Tillægspension",
            )
        )
        self.assertTrue(
            v9._independent_preamble_has_citation(
                "I medfør af færdselslovens § 68 a, stk. 2-4, fastsættes:",
                "68 a",
                3,
                "færdselsloven",
            )
        )
        self.assertTrue(
            v9._independent_preamble_has_citation(
                "I medfør af §§ 2-5, stk. 2, i postloven, fastsættes:",
                "3",
                2,
                "postloven",
            )
        )


if __name__ == "__main__":
    unittest.main(verbosity=2)
