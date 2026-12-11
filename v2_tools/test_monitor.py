#!/usr/bin/env python3
"""
test_monitor.py — 100% offline unit test suite for weekly_monitor.py and parser_v8.py.

Constructs synthetic Lex Dania XML snapshots (baseline + new) covering:
  - Manifest diffing (added, modified, removed, unchanged)
  - All 8 official Lex Dania XML defect classes (A1–A8)
  - New internal citation mismatch (missing_para & stk_out_of_range)
  - Newly broken external & BEKH enabling-authority ('hjemmel') citation caused
    when a parent statute repeals a section in the new snapshot
  - Resolution of a previously broken citation
  - Staged entry-into-force introductory note flag & (Udelades) flag emission
  - Markdown and JSON alert rendering
  - Content-stable A2 diff keys (zero false NEW/RESOLVED churn on upstream edits)
  - Removed target statute (`target_removed` alerts) & newly added target statute detection
  - Resolved XML defects on removed documents
  - Core Parser v8.3 regression tests (BEKH delegation, multi-law, FO/GL, i§,
    passive -es verb barrier, subordinate clause barrier, inline (Udelades), æøå ranges,
    and preservation of BEK 179/2018 § 21 stk. 3 & BEK 116/2021 § 13 stk. 1).
"""
from __future__ import annotations

import hashlib
import json
import sys
import tempfile
import unittest
from pathlib import Path

HERE = Path(__file__).resolve().parent
if str(HERE) not in sys.path:
    sys.path.insert(0, str(HERE))

import parser_v8 as p8
import weekly_monitor as wm


def _make_xml(
    accn: str,
    title: str,
    indledning: str,
    paragraffer_xml: str,
    meta_extra: str = "",
) -> bytes:
    xml = f"""<?xml version="1.0" encoding="utf-8"?>
<Dokument>
  <Meta>
    <AccessionNumber>{accn}</AccessionNumber>
    <DocumentTitle>{title}</DocumentTitle>
    {meta_extra}
  </Meta>
  <DokumentIndhold>
    <Indledning>
      <Exitus><Linea><Char>{indledning}</Char></Linea></Exitus>
    </Indledning>
    <TekstGruppe>
      <Afsnit>
        <Kapitel>
          <ParagrafGruppe>
            {paragraffer_xml}
          </ParagrafGruppe>
        </Kapitel>
      </Afsnit>
    </TekstGruppe>
  </DokumentIndhold>
</Dokument>
"""
    return xml.encode("utf-8")


def _write_doc(xml_dir: Path, accn: str, doc_type: str, short_name: str, title: str, xml_bytes: bytes, popular: str = "") -> dict:
    fn = f"{accn}.xml"
    (xml_dir / fn).write_bytes(xml_bytes)
    return {
        "accn": accn,
        "retsinfoLink": f"/eli/lta/2026/{accn[-4:]}",
        "documentTypeEliCode": doc_type,
        "shortName": short_name,
        "title": title,
        "popularTitle": popular,
        "ressortName": "Testministeriet",
        "filename": fn,
        "bytes": len(xml_bytes),
        "sha256": hashlib.sha256(xml_bytes).hexdigest(),
        "has_xml_body": True,
    }


class TestXmlDefectScannerA1ToA8(unittest.TestCase):
    def test_all_eight_defect_classes_detected(self) -> None:
        # Build one synthetic XML exhibiting A1, A2, A3, A4, A5, A6, A7, and A8!
        paras = """
        <Paragraf id="ParId_value_Could_Not_Be_Extracted_From_Explicatus">
          <Explicatus>§ 1.</Explicatus>
          <Stk id="dup_id_1">
            <Exitus><Linea><Char>Reglerne gælder for alle. § 2 a. Ny bestemmelse uden Paragraf-tag.</Char></Linea></Exitus>
          </Stk>
          <Stk id="dup_id_1">
            <Explicatus>Stk. 3.</Explicatus>
            <Exitus>
              <Linea><Char>Der henvises til reglerne, jf.</Char></Linea>
              <Linea><Char>§ 1.</Char></Linea>
            </Exitus>
            <Exitus>
              <Linea><Char>Stk. 4.</Char><Char> Inline stk label uden Stk-element.</Char></Linea>
            </Exitus>
          </Stk>
        </Paragraf>
        <Paragraf id="p1_dup">
          <Explicatus>§ 1.</Explicatus>
          <Stk><Exitus><Linea><Char>Duplikeret paragrafnummer.</Char></Linea></Exitus></Stk>
        </Paragraf>
        <Paragraf id="p_irreg">
          <Explicatus>31.</Explicatus>
          <Stk><Exitus><Linea><Char>Manglende paragraftegn i Explicatus.</Char></Linea></Exitus></Stk>
        </Paragraf>
        """
        xml_bytes = _make_xml("A20269990001", "Lov om test", "Herved bekendtgøres lov om test:", paras)
        defects = wm.scan_xml_defects(xml_bytes, "A20269990001")
        found_classes = {d["class"] for d in defects}
        for cls in ("A1", "A2", "A3", "A4", "A5", "A6", "A7", "A8"):
            self.assertIn(cls, found_classes, f"Expected defect class {cls} in {defects}")

        # Verify A2 split cross-reference ("jf. | § 1.") does NOT double-fire as A1!
        a1_defs = [d for d in defects if d["class"] == "A1"]
        self.assertEqual(len(a1_defs), 1, f"Expected exactly 1 A1 defect (inline § 2 a), got {a1_defs}")
        self.assertIn("2 a", a1_defs[0]["detail"])

        # Verify A2 location uses content-stable key (NOT raw byte offset)
        a2_defs = [d for d in defects if d["class"] == "A2"]
        self.assertEqual(len(a2_defs), 1)
        self.assertFalse(a2_defs[0]["location"].startswith("offset:"), f"A2 still uses byte offset: {a2_defs[0]}")

    def test_a2_content_stable_location_no_churn_on_upstream_edit(self) -> None:
        with tempfile.TemporaryDirectory() as td:
            root = Path(td)
            b_xml, n_xml = root / "base", root / "new"
            b_xml.mkdir()
            n_xml.mkdir()

            def build_doc(stk1_extra: str) -> bytes:
                return _make_xml(
                    "A20269990002",
                    "Lov om stabil A2",
                    "Herved bekendtgøres lov om stabil A2:",
                    f"""
                    <Paragraf id="p1"><Explicatus>§ 1.</Explicatus>
                      <Stk id="p1s1"><Exitus><Linea><Char>Første stykke.{stk1_extra}</Char></Linea></Exitus></Stk>
                      <Stk id="p1s2"><Explicatus>Stk. 2.</Explicatus>
                        <Exitus>
                          <Linea><Char>Der henvises til reglerne, jfr.</Char></Linea>
                          <Linea><Char>§ 1.</Char></Linea>
                        </Exitus>
                      </Stk>
                    </Paragraf>
                    """,
                )

            base_m = root / "base.json"
            new_m = root / "new.json"
            base_m.write_text(json.dumps({"files": [
                _write_doc(b_xml, "A20269990002", "LBKH", "LBK nr 2 af 01/01/2026", "Lov om stabil A2", build_doc(""))
            ]}), encoding="utf-8")
            new_m.write_text(json.dumps({"files": [
                _write_doc(n_xml, "A20269990002", "LBKH", "LBK nr 2 af 01/01/2026", "Lov om stabil A2", build_doc(" Ekstra tekst på tredive tegn i stk. 1."))
            ]}), encoding="utf-8")

            report = wm.compare_snapshots(base_m, b_xml, new_m, n_xml)
            self.assertEqual(report["xml_defects_diff"]["new_total"], 0)
            self.assertEqual(report["xml_defects_diff"]["resolved_total"], 0)


class TestWeeklyMonitorSyntheticDiff(unittest.TestCase):
    def test_incremental_diff_offline(self) -> None:
        with tempfile.TemporaryDirectory() as td:
            root = Path(td)
            b_xml = root / "base_xml"
            n_xml = root / "new_xml"
            b_xml.mkdir()
            n_xml.mkdir()

            # --- Baseline snapshot: 1 parent act (A_PARENT) + 1 executive order (B_ORDER) + 1 to-be-removed act ---
            parent_base_xml = _make_xml(
                "A20260000129",
                "Bekendtgørelse af lov om testdrift",
                "Herved bekendtgøres lov om testdrift:",
                """
                <Paragraf id="p1"><Explicatus>§ 1.</Explicatus>
                  <Stk id="p1s1"><Exitus><Linea><Char>Loven gælder for testdrift.</Char></Linea></Exitus></Stk>
                </Paragraf>
                <Paragraf id="p2"><Explicatus>§ 2.</Explicatus>
                  <Stk id="p2s1"><Exitus><Linea><Char>Ministeren kan fastsætte regler efter § 1.</Char></Linea></Exitus></Stk>
                </Paragraf>
                """,
            )
            order_xml = _make_xml(
                "B20260000105",
                "Bekendtgørelse om testdrift",
                "I medfør af § 2 i lov om testdrift, fastsættes:",
                """
                <Paragraf id="o1"><Explicatus>§ 1.</Explicatus>
                  <Stk id="o1s1"><Exitus><Linea><Char>Regler efter lovens § 2, stk. 1, gælder her.</Char></Linea></Exitus></Stk>
                </Paragraf>
                """,
            )
            old_act_xml = _make_xml(
                "A20100000130",
                "Lov om gammel ordning",
                "Vi Margrethe...",
                """
                <Paragraf id="g1"><Explicatus>§ 1.</Explicatus>
                  <Stk id="g1s1"><Exitus><Linea><Char>Overtrædelse af § 99 straffes med bøde.</Char></Linea></Exitus></Stk>
                </Paragraf>
                """,
            )

            base_manifest = {
                "updated_utc": "2026-12-03T00:00:00+00:00",
                "count": 3,
                "files": [
                    _write_doc(b_xml, "A20260000129", "LBKH", "LBK nr 1 af 01/01/2026", "Bekendtgørelse af lov om testdrift", parent_base_xml, popular="testdriftsloven"),
                    _write_doc(b_xml, "B20260000105", "BEKH", "BEK nr 1 af 02/01/2026", "Bekendtgørelse om testdrift", order_xml),
                    _write_doc(b_xml, "A20100000130", "LOVH", "LOV nr 1 af 01/01/2010", "Lov om gammel ordning", old_act_xml),
                ],
            }
            base_mpath = root / "base_manifest.json"
            base_mpath.write_text(json.dumps(base_manifest), encoding="utf-8")

            # --- New snapshot ---
            # 1) A20260000129 MODIFIED: § 2 is now (Ophævet), § 3 is (Udelades), Indledning has staged-entry note,
            #    and introduces an A4 placeholder id!
            parent_new_xml = _make_xml(
                "A20260000129",
                "Bekendtgørelse af lov om testdrift",
                "Herved bekendtgøres lov om testdrift. Den ændring, der følger af lov nr. 999 af 1. december 2026, er ikke indarbejdet i denne lovbekendtgørelse.",
                """
                <Paragraf id="p1"><Explicatus>§ 1.</Explicatus>
                  <Stk id="p1s1"><Exitus><Linea><Char>Loven gælder for testdrift.</Char></Linea></Exitus></Stk>
                </Paragraf>
                <Paragraf id="ParId_value_Could_Not_Be_Extracted_From_Explicatus"><Explicatus>§ 2.</Explicatus>
                  <Stk id="p2s1"><Exitus><Linea><Char>(Ophævet)</Char></Linea></Exitus></Stk>
                </Paragraf>
                <Paragraf id="p3"><Explicatus>§ 3.</Explicatus>
                  <Stk id="p3s1"><Exitus><Linea><Char>(Udelades)</Char></Linea></Exitus></Stk>
                </Paragraf>
                """,
            )
            # 2) B20260000105 UNCHANGED (identical bytes) — but its hjemmel (§ 2) & body ref (lovens § 2, stk. 1)
            #    are NOW BROKEN because A20260000129 repealed § 2!
            # 3) A20100000130 REMOVED (its § 99 fault is now resolved!)
            # 4) B20260000205 ADDED: brand-new order with a missing-§ penal typo (§ 1, stk. 9 where maxStk=1)
            added_order_xml = _make_xml(
                "B20260000205",
                "Bekendtgørelse om ny sikkerhed",
                "I medfør af § 1 i lov om testdrift fastsættes:",
                """
                <Paragraf id="n1"><Explicatus>§ 1.</Explicatus>
                  <Stk id="n1s1"><Exitus><Linea><Char>Krav om sikkerhed.</Char></Linea></Exitus></Stk>
                </Paragraf>
                <Paragraf id="n2"><Explicatus>§ 2.</Explicatus>
                  <Stk id="n2s1"><Exitus><Linea><Char>Overtrædelse af § 1, stk. 9, straffes med bøde.</Char></Linea></Exitus></Stk>
                </Paragraf>
                """,
            )

            new_manifest = {
                "updated_utc": "2026-12-10T00:00:00+00:00",
                "count": 3,
                "files": [
                    _write_doc(n_xml, "A20260000129", "LBKH", "LBK nr 1 af 01/01/2026", "Bekendtgørelse af lov om testdrift", parent_new_xml, popular="testdriftsloven"),
                    _write_doc(n_xml, "B20260000105", "BEKH", "BEK nr 1 af 02/01/2026", "Bekendtgørelse om testdrift", order_xml),
                    _write_doc(n_xml, "B20260000205", "BEKH", "BEK nr 2 af 10/12/2026", "Bekendtgørelse om ny sikkerhed", added_order_xml),
                ],
            }
            new_mpath = root / "new_manifest.json"
            new_mpath.write_text(json.dumps(new_manifest), encoding="utf-8")

            report = wm.compare_snapshots(base_mpath, b_xml, new_mpath, n_xml)

            # Verify manifest delta
            mdiff = report["manifest_diff"]
            self.assertEqual(mdiff["added_accns"], ["B20260000205"])
            self.assertEqual(mdiff["removed_accns"], ["A20100000130"])
            self.assertEqual(mdiff["modified_accns"], ["A20260000129"])
            self.assertEqual(mdiff["unchanged_count"], 1)

            # Verify new XML defect (A4 introduced in modified A20260000129)
            self.assertEqual(report["xml_defects_diff"]["new_total"], 1)
            self.assertEqual(report["xml_defects_diff"]["new_defects"][0]["class"], "A4")

            # Verify citation fault diff:
            cf = report["citation_faults_diff"]
            # - 1 new internal fault in added B20260000205 (§ 2 -> § 1, stk. 9)
            self.assertEqual(cf["new_internal_count"], 1)
            self.assertEqual(cf["new_internal_faults"][0]["source_accn"], "B20260000205")
            self.assertEqual(cf["new_internal_faults"][0]["reason"], "stk_out_of_range")
            # - 1 new hjemmel fault in UNCHANGED B20260000105 (because parent repealed § 2!)
            self.assertEqual(cf["new_hjemmel_count"], 1)
            self.assertEqual(cf["new_hjemmel_faults"][0]["source_accn"], "B20260000105")
            self.assertEqual(cf["new_hjemmel_faults"][0]["reason"], "repealed_para")
            self.assertTrue(cf["new_hjemmel_faults"][0]["target_has_staged_entry_note"])
            # - 1 new external body fault in UNCHANGED B20260000105 (lovens § 2, stk. 1 -> repealed_para)
            self.assertEqual(cf["new_external_body_count"], 1)
            # - 1 resolved fault from removed A20100000130 (§ 99)
            self.assertEqual(cf["resolved_total"], 1)

            # Verify staged-entry & (Udelades) metadata flags emitted for A20260000129
            flags = report["metadata_flags_on_changed_docs"]
            self.assertEqual(len(flags), 1)
            self.assertTrue(flags[0]["hasStagedEntryNote"])
            self.assertTrue(flags[0]["hasUdelades"])
            self.assertEqual(flags[0]["udeladesParas"], ["3"])

            # Verify Markdown rendering succeeds cleanly with dynamic parser version
            md_txt = wm.render_markdown_alert(report)
            self.assertIn("Weekly Danish Law Monitor", md_txt)
            self.assertIn(f"(Parser {p8.PARSER_VERSION})", md_txt)
            self.assertIn("STAGED_ENTRY", md_txt)
            self.assertIn("B20260000205", md_txt)

    def test_removed_target_statute_and_resolved_xml_defects(self) -> None:
        with tempfile.TemporaryDirectory() as td:
            root = Path(td)
            b_xml, n_xml = root / "base", root / "new"
            b_xml.mkdir()
            n_xml.mkdir()

            parent_xml = _make_xml(
                "A20260000129",
                "Bekendtgørelse af lov om testdrift",
                "Herved bekendtgøres lov om testdrift:",
                """
                <Paragraf id="ParId_value_Could_Not_Be_Extracted_From_Explicatus"><Explicatus>§ 1.</Explicatus>
                  <Stk id="p1s1"><Exitus><Linea><Char>Loven gælder for testdrift.</Char></Linea></Exitus></Stk>
                </Paragraf>
                """,
            )
            order_xml = _make_xml(
                "B20260000105",
                "Bekendtgørelse om testdrift",
                "I medfør af § 1 i lov om testdrift fastsættes:",
                """
                <Paragraf id="o1"><Explicatus>§ 1.</Explicatus>
                  <Stk id="o1s1"><Exitus><Linea><Char>Regler efter lovens § 1 og lovens § 99 gælder her.</Char></Linea></Exitus></Stk>
                </Paragraf>
                """,
            )
            base_m = root / "base.json"
            new_m = root / "new.json"
            base_m.write_text(json.dumps({"files": [
                _write_doc(b_xml, "A20260000129", "LBKH", "LBK nr 1 af 01/01/2026", "Bekendtgørelse af lov om testdrift", parent_xml),
                _write_doc(b_xml, "B20260000105", "BEKH", "BEK nr 1 af 02/01/2026", "Bekendtgørelse om testdrift", order_xml),
            ]}), encoding="utf-8")
            # New snapshot REMOVES parent A20260000129 while B20260000105 remains unchanged!
            new_m.write_text(json.dumps({"files": [
                _write_doc(n_xml, "B20260000105", "BEKH", "BEK nr 1 af 02/01/2026", "Bekendtgørelse om testdrift", order_xml),
            ]}), encoding="utf-8")

            report = wm.compare_snapshots(base_m, b_xml, new_m, n_xml)
            cf = report["citation_faults_diff"]
            # Must emit target_removed alerts for hjemmel (§ 1) and body (§ 1 and § 99)
            self.assertEqual(cf["new_target_removed_count"], 3)
            self.assertEqual(cf["new_hjemmel_count"], 1)
            self.assertEqual(cf["new_external_body_count"], 2)
            # Pre-existing fault (lovens § 99 -> missing_para) MUST NOT be falsely marked resolved!
            self.assertEqual(cf["resolved_total"], 0)
            # A4 XML defect on removed A20260000129 must be recorded as resolved XML defect
            self.assertEqual(report["xml_defects_diff"]["resolved_total"], 1)
            self.assertEqual(report["xml_defects_diff"]["resolved_defects"][0]["class"], "A4")

    def test_added_target_statute_alerts_unchanged_order(self) -> None:
        with tempfile.TemporaryDirectory() as td:
            root = Path(td)
            b_xml, n_xml = root / "base", root / "new"
            b_xml.mkdir()
            n_xml.mkdir()

            order_xml = _make_xml(
                "B20260000105",
                "Bekendtgørelse om testdrift",
                "I medfør af § 99 i lov om testdrift fastsættes:",
                """
                <Paragraf id="o1"><Explicatus>§ 1.</Explicatus>
                  <Stk id="o1s1"><Exitus><Linea><Char>Regler efter lovens § 99 gælder her.</Char></Linea></Exitus></Stk>
                </Paragraf>
                """,
            )
            added_parent_xml = _make_xml(
                "A20260000129",
                "Bekendtgørelse af lov om testdrift",
                "Herved bekendtgøres lov om testdrift:",
                """
                <Paragraf id="p1"><Explicatus>§ 1.</Explicatus>
                  <Stk id="p1s1"><Exitus><Linea><Char>Loven gælder for testdrift.</Char></Linea></Exitus></Stk>
                </Paragraf>
                """,
            )
            base_m = root / "base.json"
            new_m = root / "new.json"
            base_m.write_text(json.dumps({"files": [
                _write_doc(b_xml, "B20260000105", "BEKH", "BEK nr 1 af 02/01/2026", "Bekendtgørelse om testdrift", order_xml),
            ]}), encoding="utf-8")
            new_m.write_text(json.dumps({"files": [
                _write_doc(n_xml, "B20260000105", "BEKH", "BEK nr 1 af 02/01/2026", "Bekendtgørelse om testdrift", order_xml),
                _write_doc(n_xml, "A20260000129", "LBKH", "LBK nr 1 af 01/01/2026", "Bekendtgørelse af lov om testdrift", added_parent_xml),
            ]}), encoding="utf-8")

            report = wm.compare_snapshots(base_m, b_xml, new_m, n_xml)
            cf = report["citation_faults_diff"]
            # Unchanged order B20260000105 now resolves against newly added A20260000129 and flags missing § 99!
            self.assertEqual(cf["new_hjemmel_count"], 1)
            self.assertEqual(cf["new_external_body_count"], 1)
            self.assertEqual(cf["new_hjemmel_faults"][0]["reason"], "missing_para")


class TestParserV8SyntacticRegressions(unittest.TestCase):
    def test_v8_core_upgrades_and_recall(self) -> None:
        reg = {
            "by_name": {
                "lov om kommunernes styrelse": "A_KOM",
                "overgangsloven": "A_OVERG",
                "lov om arbejdsmarkedets tillægspension": "A_ATP",
                "straffuldbyrdelsesloven": "A_STRF_DK",
            },
            "by_name_fo": {
                "lov om fuldbyrdelse af straf m.v": "A_STRF_FO",
            },
            "by_name_gl": {},
            "by_num_year": {},
            "doc_territory": {"A_STRF_DK": "DK", "A_STRF_FO": "FO"},
        }

        # 1. Missing space "i§"
        i1, e1, _ = p8.extract_citations_from_doc(
            "A_SELF",
            [{"para": "85 d", "stk": 6, "site": "§ 85 d, stk. 6",
              "text": "finder reglerne i§ 17, stk. 3-5, og regler udstedt i medfør af § 17, stk. 8, i lov om Arbejdsmarkedets Tillægspension tilsvarende anvendelse."}],
            reg,
        )
        self.assertEqual(i1, [])
        self.assertTrue(any(r["targetAccn"] == "A_ATP" and r["targetPara"] == "17" and r["targetStk"] == 3 for r in e1))

        # 2. Multi-law single sentence split
        i2, e2, _ = p8.extract_citations_from_doc(
            "B_VED",
            [{"para": "46", "stk": 2, "site": "§ 46, stk. 2",
              "text": "udpeget efter overgangslovens § 86, jf. § 7, stk. 3, § 66 a, stk. 4, i lov om kommunernes styrelse."}],
            reg,
            doc_type="BEKH",
        )
        e2k = {(r["targetAccn"], r["targetPara"], r["targetStk"]) for r in e2}
        self.assertIn(("A_OVERG", "86", 0), e2k)
        self.assertIn(("A_KOM", "66 a", 4), e2k)
        self.assertNotIn(("A_OVERG", "66 a", 4), e2k)

        # 3. Faroe short-name disambiguation -> resolves to FO act, NEVER mainland DK act
        _, e3, _ = p8.extract_citations_from_doc(
            "B_FO",
            [{"para": "20", "stk": 1, "site": "§ 20",
              "text": "reaktion efter straffuldbyrdelseslovens § 79 d, stk. 7."}],
            reg,
            doc_type="BEKH",
            source_territory="FO",
        )
        self.assertEqual({r["targetAccn"] for r in e3}, {"A_STRF_FO"})

        # 4. Staged-entry detector
        has_st, exc = p8.detect_staged_entry_note(
            "Herved bekendtgøres lov om X. De ændringer, der følger af lov nr. 712 af 20. juni 2025, er ikke indarbejdet i denne lovbekendtgørelse."
        )
        self.assertTrue(has_st)
        self.assertIn("712", exc)

        # 5. Mandatory BEKH penal recall (BEK 179/2018 & BEK 116/2021)
        ik, _, _ = p8.extract_citations_from_doc(
            "B20180017905",
            [{"para": "21", "stk": 3, "site": "§ 21, stk. 3",
              "text": "På samme måde som anført i stk. 1 straffes den, der ikke efterkommer afgørelser truffet i medfør af § 17, stk. 3 eller 20."}],
            reg,
            doc_type="BEKH",
        )
        self.assertIn(("17", 20), {(r["targetPara"], r["targetStk"]) for r in ik})

        im, _, _ = p8.extract_citations_from_doc(
            "B20210011605",
            [{"para": "13", "stk": 1, "site": "§ 13, stk. 1",
              "text": "Medmindre højere straf er forskyldt efter anden lovgivning, straffes den med bøde, der 1) overtræder eller forsøger at overtræde § 2, stk. 1, § 5, § 7, § 9, stk. 1-2, § 10, stk. 1-2 og 11 eller 2) tilsidesætter vilkår efter § 6, stk. 1."}],
            reg,
            doc_type="BEKH",
        )
        self.assertIn(("10", 11), {(r["targetPara"], r["targetStk"]) for r in im})

    def test_v83_audit_fixes(self) -> None:
        # 1. Rule 1 passive -es verb barrier ("forlænges efter § 20, stk. 9" stays internal!)
        reg = {
            "by_name": {
                "udlændingeloven": "A_UDL",
                "våbenloven": "A_VAAB_DK",
            },
            "by_name_fo": {"lov om fuldbyrdelse af straf m.v": "A_STRF_FO"},
            "by_name_gl": {
                "færdselslov for grønland": "A_FAERD_GL",
                "færdselsloven for grønland": "A_FAERD_GL",
                "våbenlov for grønland": "A_VAAB_GL",
                "våbenloven": "A_VAAB_GL",
            },
            "by_num_year": {("LOV", 719, 2023): "A_STRF_FO"},
            "doc_territory": {
                "A_UDL": "DK",
                "A_VAAB_DK": "DK",
                "A_STRF_FO": "FO",
                "A_FAERD_GL": "GL",
                "A_VAAB_GL": "GL",
            },
        }
        i_r1, e_r1, _ = p8.extract_citations_from_doc(
            "B20250135405",
            [{"para": "42", "stk": 12, "site": "§ 42, stk. 12",
              "text": "Opholdstilladelser efter udlændingelovens § 7, stk. 1 eller 2, eller § 8, stk. 1 eller 2, meddelt før den 1. marts 2019, forlænges efter § 20, stk. 9, 1. og 2. pkt."}],
            reg,
            doc_type="BEKH",
            parent_law_accn="A_UDL",
        )
        self.assertIn(("20", 9), {(r["targetPara"], r["targetStk"]) for r in i_r1})
        self.assertNotIn(("A_UDL", "20", 9), {(r["targetAccn"], r["targetPara"], r["targetStk"]) for r in e_r1})

        # 2. Rule 6 subordinate clause & infinitive barrier (", bestemme, at reglerne i § 414" stays internal!)
        i_r6, e_r6, _ = p8.extract_citations_from_doc(
            "A20250100729",
            [{"para": "415", "stk": 1, "site": "§ 415, stk. 1",
              "text": "kan retten, hvis efterforskningen angår en forsætlig grov overtrædelse af lov om euforiserende stoffer eller våbenloven, bestemme, at reglerne i § 414, stk. 2, stk. 3 og 4, fraviges."}],
            reg,
            doc_type="LBKH",
            source_territory="GL",
        )
        self.assertIn(("414", 4), {(r["targetPara"], r["targetStk"]) for r in i_r6})
        self.assertEqual(e_r6, [])

        # 3. FO/GL by_num_year lookup runs before secondary territorial fallback
        hit_fo, tskip_fo = p8.resolve_external_phrase(
            "lov nr. 719 af 13. juni 2023 for Færøerne om fuldbyrdelse af straf m.v.",
            reg,
            source_territory="FO",
            source_is_secondary=True,
        )
        self.assertEqual((hit_fo, tskip_fo), ("A_STRF_FO", False))

        # 4. analyze_indledning_enabling_laws strips appositive ", jf. lov nr. ..."
        p_gl, _, _ = p8.analyze_indledning_enabling_laws(
            "I medfør af § 49, stk. 3, i færdselslov for Grønland, jf. lov nr. 832 af 18. december 1991, fastsættes:",
            reg,
            "B20070147105",
            "GL",
        )
        self.assertEqual(p_gl, "A_FAERD_GL")

        # 5. Danish æøå in expand_para_header and inline (Udelades) narrowing
        self.assertEqual(p8.expand_para_header("§§ 1 æ-1 å"), ["1 æ", "1 ø", "1 å"])
        self.assertEqual(p8.expand_para_header("§ 12 aa."), ["12 aa"])
        cross = p8.expand_para_header("§§ 1-2 æ")
        self.assertEqual(cross[:3], ["1", "2", "2 a"])
        self.assertEqual(cross[-1], "2 æ")
        self.assertEqual(len(cross), 29)
        self.assertTrue(all("{" not in k and all(ord(c) >= 32 for c in k) for k in cross))
        self.assertEqual(p8.expand_para_header("§ 12 aaa."), [])
        self.assertFalse(p8.is_udelades_body("Loven finder anvendelse på varer. Stk. 3-6. (Udelades)"))
        self.assertEqual(p8.extract_inline_udelades_stks("Loven finder anvendelse på varer. Stk. 3-6. (Udelades)"), [3, 4, 5, 6])


class TestMonitorGate2Hardening(unittest.TestCase):
    """Adversarial regression tests for Gate 2 audit fixes (Astra Track 5)."""

    def test_simultaneous_target_and_citation_removal_no_false_alert(self) -> None:
        """Removing both a target statute AND its citation in the source must emit 0 target_removed alerts."""
        import hashlib
        import json
        import tempfile

        law_xml = b"""<?xml version="1.0" encoding="utf-8"?>
<Dokument><Meta><AccessionNumber>A_OLDLAW</AccessionNumber></Meta>
<DokumentIndhold><Paragraf><Explicatus>\xc2\xa7 1.</Explicatus><Stk>Regel.</Stk></Paragraf></DokumentIndhold></Dokument>"""
        order_base_xml = b"""<?xml version="1.0" encoding="utf-8"?>
<Dokument><Meta><AccessionNumber>B_ORDER1</AccessionNumber></Meta>
<DokumentIndhold><Paragraf><Explicatus>\xc2\xa7 1.</Explicatus><Stk>Se \xc2\xa7 1 i testloven.</Stk></Paragraf></DokumentIndhold></Dokument>"""
        order_new_xml = b"""<?xml version="1.0" encoding="utf-8"?>
<Dokument><Meta><AccessionNumber>B_ORDER1</AccessionNumber></Meta>
<DokumentIndhold><Paragraf><Explicatus>\xc2\xa7 1.</Explicatus><Stk>Opdateret regel uden henvisning.</Stk></Paragraf></DokumentIndhold></Dokument>"""

        with tempfile.TemporaryDirectory() as td:
            root = Path(td)
            bdir = root / "base"
            ndir = root / "new"
            bdir.mkdir()
            ndir.mkdir()
            (bdir / "A_OLDLAW.xml").write_bytes(law_xml)
            (bdir / "B_ORDER1.xml").write_bytes(order_base_xml)
            (ndir / "B_ORDER1.xml").write_bytes(order_new_xml)

            bm = root / "base.json"
            nm = root / "new.json"
            bm.write_text(json.dumps({"files": [
                {"accn": "A_OLDLAW", "filename": "A_OLDLAW.xml", "title": "Testloven", "popularTitle": "Testloven",
                 "shortName": "LOV nr 1 af 01/01/2020", "documentTypeEliCode": "LOVH",
                 "sha256": hashlib.sha256(law_xml).hexdigest(), "has_xml_body": True},
                {"accn": "B_ORDER1", "filename": "B_ORDER1.xml", "title": "Bekendtgørelse om test", "popularTitle": "",
                 "shortName": "BEK nr 1 af 01/01/2021", "documentTypeEliCode": "BEKH",
                 "sha256": hashlib.sha256(order_base_xml).hexdigest(), "has_xml_body": True},
            ]}), encoding="utf-8")
            nm.write_text(json.dumps({"files": [
                {"accn": "B_ORDER1", "filename": "B_ORDER1.xml", "title": "Bekendtgørelse om test", "popularTitle": "",
                 "shortName": "BEK nr 1 af 01/01/2021", "documentTypeEliCode": "BEKH",
                 "sha256": hashlib.sha256(order_new_xml).hexdigest(), "has_xml_body": True},
            ]}), encoding="utf-8")

            rep = wm.compare_snapshots(bm, bdir, nm, ndir)
            self.assertEqual(rep["citation_faults_diff"]["new_target_removed_count"], 0, rep["citation_faults_diff"])

    def test_missing_xml_raises_and_sha_mismatch_raises(self) -> None:
        import hashlib
        import json
        import tempfile

        xml_a = b"<Dokument><Meta/><DokumentIndhold><Paragraf><Explicatus>\xc2\xa7 1.</Explicatus><Stk>Ok.</Stk></Paragraf></DokumentIndhold></Dokument>"
        with tempfile.TemporaryDirectory() as td:
            root = Path(td)
            bdir = root / "base"
            ndir = root / "new"
            bdir.mkdir()
            ndir.mkdir()
            (bdir / "A1.xml").write_bytes(xml_a)
            bm = root / "base.json"
            nm = root / "new.json"
            bm.write_text(json.dumps({"files": [
                {"accn": "A1", "filename": "A1.xml", "title": "Lov", "shortName": "LOV 1",
                 "documentTypeEliCode": "LOVH", "sha256": hashlib.sha256(xml_a).hexdigest(), "has_xml_body": True},
            ]}), encoding="utf-8")
            # Missing A1.xml in new_xml_dir must raise FileNotFoundError (never resolve old faults)
            nm.write_text(json.dumps({"files": [
                {"accn": "A1", "filename": "A1.xml", "title": "Lov", "shortName": "LOV 1",
                 "documentTypeEliCode": "LOVH", "sha256": hashlib.sha256(xml_a).hexdigest(), "has_xml_body": True},
            ]}), encoding="utf-8")
            with self.assertRaises(FileNotFoundError):
                wm.compare_snapshots(bm, bdir, nm, ndir)

            # Wrong SHA-256 in manifest vs disk bytes must raise ValueError
            (ndir / "A1.xml").write_bytes(xml_a + b" ")
            with self.assertRaises(ValueError):
                wm.compare_snapshots(bm, bdir, nm, ndir)

    def test_metadata_change_invalidates_reuse(self) -> None:
        import hashlib
        import json
        import tempfile

        xml_a = b"<Dokument><Meta/><DokumentIndhold><Paragraf><Explicatus>\xc2\xa7 1.</Explicatus><Stk>Ok.</Stk></Paragraf></DokumentIndhold></Dokument>"
        sha = hashlib.sha256(xml_a).hexdigest()
        with tempfile.TemporaryDirectory() as td:
            root = Path(td)
            bdir = root / "base"
            ndir = root / "new"
            bdir.mkdir()
            ndir.mkdir()
            (bdir / "A1.xml").write_bytes(xml_a)
            (ndir / "A1.xml").write_bytes(xml_a)
            bm = root / "base.json"
            nm = root / "new.json"
            bm.write_text(json.dumps({"files": [
                {"accn": "A1", "filename": "A1.xml", "title": "Gammel titel", "shortName": "LOV 1",
                 "documentTypeEliCode": "LOVH", "sha256": sha, "has_xml_body": True},
            ]}), encoding="utf-8")
            nm.write_text(json.dumps({"files": [
                {"accn": "A1", "filename": "A1.xml", "title": "Ny titel", "shortName": "LOV 1",
                 "documentTypeEliCode": "LOVH", "sha256": sha, "has_xml_body": True},
            ]}), encoding="utf-8")
            rep = wm.compare_snapshots(bm, bdir, nm, ndir)
            self.assertEqual(rep["manifest_diff"]["modified_count"], 1)

    def test_fetch_exponential_backoff_on_429_and_503(self) -> None:
        import io
        import tempfile
        import urllib.error
        from unittest import mock

        sleeps: list[float] = []
        attempts = {"n": 0}

        class _DummyResp:
            def __enter__(self):
                return self
            def __exit__(self, *a):
                return False
            def read(self):
                return b"<Dokument/>"

        def fake_urlopen(req, timeout=30):
            attempts["n"] += 1
            if attempts["n"] == 1:
                raise urllib.error.HTTPError(req.full_url, 429, "Too Many Requests", {}, io.BytesIO(b""))
            if attempts["n"] == 2:
                raise urllib.error.HTTPError(req.full_url, 503, "Service Unavailable", {}, io.BytesIO(b""))
            return _DummyResp()

        with tempfile.TemporaryDirectory() as td:
            out = Path(td) / "x.xml"
            with mock.patch("urllib.request.urlopen", side_effect=fake_urlopen):
                data = wm.fetch_xml_respectfully("/eli/lta/2026/1", out, delay_sec=0.6, max_retries=3, base_backoff_sec=1.0, sleep_fn=sleeps.append)
            self.assertEqual(data, b"<Dokument/>")
            self.assertEqual(sleeps, [0.6, 1.0, 2.0])

            # Exhaustion must raise HTTPError
            def always_503(req, timeout=30):
                raise urllib.error.HTTPError(req.full_url, 503, "Service Unavailable", {}, io.BytesIO(b""))

            sleeps2: list[float] = []
            with mock.patch("urllib.request.urlopen", side_effect=always_503):
                with self.assertRaises(urllib.error.HTTPError):
                    wm.fetch_xml_respectfully("/eli/lta/2026/1", out, delay_sec=0.5, max_retries=2, base_backoff_sec=1.0, sleep_fn=sleeps2.append)
            self.assertEqual(sleeps2, [0.5, 1.0, 2.0])


if __name__ == "__main__":
    unittest.main(verbosity=2)
