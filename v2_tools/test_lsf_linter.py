#!/usr/bin/env python3
"""
Unit, adversarial tamper (T1a-T3c), and live 2026 regression test suite for lsf_linter.py.

Verifies:
  1. Missing-§ typo detection (T1a-T1e positive controls, T1f-T1j negative controls)
  2. Premature penal activation & entry-into-force timeline checks (T2a-T2e, T3b)
  3. Dangling bill sections & extreme out-of-bounds target checks despite drift (T3a-sec, T3a-tgt)
  4. Drafting syntax hygiene checks (T3c leading space, inconsistent dates, missing period)
  5. Live 2026 bill regressions across all 10 bills (zero parser FPs, all live defects caught)
"""
from __future__ import annotations

import argparse
import sys
import tempfile
from pathlib import Path

if not __debug__:
    raise RuntimeError("test_lsf_linter.py uses assert statements and must not be executed with python -O")

sys.path.insert(0, str(Path(__file__).resolve().parent))
import common
from lsf_linter import CorpusIndex, check_missing_para_and_typos, expand_para_header, lint_bill

TRACK_DIR = Path(__file__).resolve().parent
CACHE_DIR = common.get_bills_cache_dir()


def test_expand_para_header_grammar() -> int:
    """Verify multi-letter Danish suffixes, Danish alphabet ranges, and strict rejection."""
    assert expand_para_header("§ 12 aa.") == ["12 aa"], expand_para_header("§ 12 aa.")
    assert expand_para_header("§§ 1 æ-1 å") == ["1 æ", "1 ø", "1 å"], expand_para_header("§§ 1 æ-1 å")
    cross = expand_para_header("§§ 1-2 æ")
    assert cross[:3] == ["1", "2", "2 a"] and cross[-1] == "2 æ" and len(cross) == 29, cross
    assert all(ch not in " ".join(cross) for ch in "{|}~["), cross
    # Unsupported/malformed forms must return [] (never silently manufacture ["12"] or ["1"])
    assert expand_para_header("§ 12 aaa.") == [], expand_para_header("§ 12 aaa.")
    assert expand_para_header("§§ 1 å-1 æ") == [], expand_para_header("§§ 1 å-1 æ")
    assert expand_para_header("§§ 5-2") == [], expand_para_header("§§ 5-2")
    return 6


def _lint_xml_str(xml_str: str, corpus: CorpusIndex, name: str = "SYNTH2026L00999.xml") -> dict:
    with tempfile.TemporaryDirectory() as td:
        p = Path(td) / name
        p.write_text(xml_str, encoding="utf-8")
        return lint_bill(p, corpus)


def test_t1_missing_para_matrix() -> None:
    # Base preposition & possessive checks
    hits = check_missing_para_and_typos(
        "Overtrædelse af 14, stk. 2, straffes med bøde, jf. straffelovens 50, stk. 1.",
        "§ 20",
        "Standalone Act",
    )
    kinds = {h["kind"] for h in hits}
    assert "MISSING_PARA_SIGN" in kinds, f"Expected MISSING_PARA_SIGN, got {hits}"
    assert "MISSING_PARA_SIGN_POSSESSIVE" in kinds, f"Expected MISSING_PARA_SIGN_POSSESSIVE, got {hits}"

    # T1a: missing § after stk. disjunction (both with no para_table, maxStk=4, and maxStk=25!)
    t1a_text = "Overtrædelse af § 17, stk. 3 eller 20 straffes med bøde."
    for pt in (
        None,
        {"17": {"status": "active", "maxStk": 4, "repealedStks": []}, "20": {"status": "active", "maxStk": 1, "repealedStks": []}},
        {"17": {"status": "active", "maxStk": 25, "repealedStks": []}, "20": {"status": "active", "maxStk": 1, "repealedStks": []}},
    ):
        h = check_missing_para_and_typos(t1a_text, "§ 30", "Standalone Act", para_table=pt)
        assert any(x["kind"] == "MISSING_PARA_SIGN" for x in h), f"T1a failed for pt={pt}: {h}"

    # T1b & T1c: missing § before N, stk. 1 after stk. disjunction
    for label, txt in [
        ("T1b", "Overtrædelse af § 17, stk. 3 eller 20, stk. 1, straffes med bøde."),
        ("T1c", "Overtrædelse af § 17, stk. 3, eller 20, stk. 1, straffes med bøde."),
    ]:
        h = check_missing_para_and_typos(txt, "§ 30", "Standalone Act")
        assert any(x["kind"] == "MISSING_PARA_SIGN" for x in h), f"{label} failed: {h}"

    # T1d: missing § at start of AendringDefinition ("I 12, stk. 1, ændres ...")
    h_t1d = check_missing_para_and_typos("I 12, stk. 1, ændres »a« til: »b«.", "§ 1, nr. 1 (def)", "§ 1")
    assert any(x["kind"] == "MISSING_PARA_SIGN" for x in h_t1d), f"T1d failed: {h_t1d}"

    # T1e: missing § before number+letter ("efter 14 a")
    h_t1e = check_missing_para_and_typos("Afgørelser efter 14 a kan ikke påklages.", "§ 15", "Standalone Act")
    assert any(x["kind"] == "MISSING_PARA_SIGN" for x in h_t1e), f"T1e failed: {h_t1e}"

    # T1f-T1j: Negative controls — MUST return []!
    neg_controls = [
        ("T1f", "Overtrædelse af § 17, stk. 3 eller 4, straffes med bøde."),
        ("T1g", "Der henvises til lovens 3 hovedprincipper om gennemsigtighed."),
        ("T1h", "Inden for denne lovs 2 anvendelsesområder gælder særlige regler."),
        ("T1i", "Der kan pålægges strafansvar efter reglerne i straffelovens 5. kapitel."),
        ("T1j", "Beløbet reguleres efter lovens 1. januar-regulering."),
        ("clean", "Overtrædelse af § 14, stk. 2, og § 15, stk. 1, straffes efter straffelovens § 50, stk. 1, jf. lov nr. 123 af 1. januar 2026."),
        ("FIL373", "I § 373, stk. 2 og 10, ændres »§ 199, stk. 2 og 6« til: »§ 199, stk. 2 og 4«."),
    ]
    for label, txt in neg_controls:
        h = check_missing_para_and_typos(txt, "§ 20", "Standalone Act")
        assert h == [], f"Negative control {label} produced false positive: {h}"

    # T3c: Stray leading space inside replacement guillemets
    h_t3c = check_missing_para_and_typos(
        "I § 86, stk. 1, ændres »transport« til: » særtransport«.",
        "§ 1, nr. 1 (def)",
        "§ 1",
    )
    assert any(x["kind"] == "DRAFTING_SYNTAX_TYPO" and "» særtransport«" in x["match"] for x in h_t3c), f"T3c failed: {h_t3c}"


def test_t2_and_t3_adversarial_matrix(corpus: CorpusIndex) -> None:
    # Base synthetic standalone penal timeline + missing-§ + dangling § 99
    res_base = _lint_xml_str(
        """<?xml version="1.0" encoding="utf-8"?>
<Dokument>
  <Meta>
    <AccessionNumber>SYNTH2026L00999</AccessionNumber>
    <Number>999</Number><Year>2026</Year><ParliamentarySession>1</ParliamentarySession>
    <DocumentTitle>Syntetisk testlovforslag</DocumentTitle><DateOfIntroduction>2026-12-01</DateOfIntroduction>
  </Meta>
  <DokumentIndhold><Bog><Afsnit><Kapitel>
    <Paragraf><Explicatus>§ 1.</Explicatus><Stk>Virksomheder skal indberette data digitalt.</Stk></Paragraf>
    <Paragraf><Explicatus>§ 2.</Explicatus><Stk>Virksomheder skal føre log efter 1, stk. 1.</Stk></Paragraf>
    <Paragraf><Explicatus>§ 3.</Explicatus><Stk>Med bøde straffes den, der overtræder § 1 eller § 2 eller § 99.</Stk></Paragraf>
    <Paragraf><Explicatus>§ 4.</Explicatus>
      <Stk>Loven træder i kraft den 1. januar 2027, jf. dog stk. 2 og 3.</Stk>
      <Stk><Explicatus>Stk. 2.</Explicatus> § 1 træder i kraft den 1. juli 2027.</Stk>
      <Stk><Explicatus>Stk. 3.</Explicatus> Ministeren fastsætter tidspunktet for ikrafttrædelsen af § 2.</Stk>
    </Paragraf>
  </Kapitel></Afsnit></Bog></DokumentIndhold>
</Dokument>""",
        corpus,
    )
    assert any(x["kind"] == "MISSING_PARA_SIGN" for x in res_base["typo_issues"])
    assert any(x["kind"] == "DANGLING_INTERNAL_PARA" and x["target"] == "§ 99" for x in res_base["internal_issues"])
    t_targets = {(x["cited_obligation"], x["obligation_effective"]) for x in res_base["timeline_issues"]}
    assert ("§ 1", "2027-07-01") in t_targets
    assert ("§ 2", "MINISTERIAL_ORDER") in t_targets

    # T2a: Partial-led premature penal trap (L 83 structure where § 30, 1. led is deferred, leaving 2. led active on 2027-01-01 penalizing deferred § 31!)
    res_t2a = _lint_xml_str(
        """<?xml version="1.0" encoding="utf-8"?>
<Dokument>
  <Meta>
    <AccessionNumber>SYNTH2026T2A</AccessionNumber>
    <Number>901</Number><Year>2026</Year><ParliamentarySession>1</ParliamentarySession>
    <DocumentTitle>Test T2a partial led</DocumentTitle><DateOfIntroduction>2026-12-01</DateOfIntroduction>
  </Meta>
  <DokumentIndhold><Bog><Afsnit><Kapitel>
    <Paragraf><Explicatus>§ 14.</Explicatus>
      <Stk>Regel 1.</Stk>
      <Stk><Explicatus>Stk. 2.</Explicatus> Påbud om ophør.</Stk>
    </Paragraf>
    <Paragraf><Explicatus>§ 30.</Explicatus>
      <Stk>Tilsidesættelse af påbud meddelt i henhold til § 14, stk. 2, eller undladelse af at efterkomme pålæg om offentliggørelse efter § 31 straffes med bøde eller fængsel indtil 4 måneder.</Stk>
    </Paragraf>
    <Paragraf><Explicatus>§ 31.</Explicatus><Stk>Pålæg om offentliggørelse.</Stk></Paragraf>
    <Paragraf><Explicatus>§ 33.</Explicatus>
      <Stk>Loven træder i kraft den 1. januar 2027, jf. dog stk. 2.</Stk>
      <Stk><Explicatus>Stk. 2.</Explicatus> Kulturministeren fastsætter tidspunktet for ikrafttrædelse af § 14, § 30, 1. led, og § 31.</Stk>
    </Paragraf>
  </Kapitel></Afsnit></Bog></DokumentIndhold>
</Dokument>""",
        corpus,
    )
    assert any(
        x["kind"] == "PENAL_BEFORE_OBLIGATION" and x["severity"] == "HIGH" and x["cited_obligation"] == "§ 31"
        for x in res_t2a["timeline_issues"]
    ), f"T2a failed: {res_t2a['timeline_issues']}"
    # Ensure 1. led (§ 14, stk. 2) was NOT falsely flagged since both 1. led and § 14 are MINISTERIAL_ORDER
    assert not any("§ 14" in x["cited_obligation"] for x in res_t2a["timeline_issues"]), res_t2a["timeline_issues"]

    # T2b: Reverse-date penal activation (default 2027-07-01, penal § 3 on PROMULGATION_PLUS_1)
    res_t2b = _lint_xml_str(
        """<?xml version="1.0" encoding="utf-8"?>
<Dokument>
  <Meta>
    <AccessionNumber>SYNTH2026T2B</AccessionNumber>
    <Number>902</Number><Year>2026</Year><ParliamentarySession>1</ParliamentarySession>
    <DocumentTitle>Test T2b</DocumentTitle><DateOfIntroduction>2026-12-01</DateOfIntroduction>
  </Meta>
  <DokumentIndhold><Bog><Afsnit><Kapitel>
    <Paragraf><Explicatus>§ 1.</Explicatus><Stk>Pligtbestemmelse.</Stk></Paragraf>
    <Paragraf><Explicatus>§ 3.</Explicatus><Stk>Overtrædelse af § 1 straffes med bøde.</Stk></Paragraf>
    <Paragraf><Explicatus>§ 4.</Explicatus>
      <Stk>Loven træder i kraft den 1. juli 2027, jf. dog stk. 2.</Stk>
      <Stk><Explicatus>Stk. 2.</Explicatus> § 3 træder i kraft dagen efter bekendtgørelsen i Lovtidende.</Stk>
    </Paragraf>
  </Kapitel></Afsnit></Bog></DokumentIndhold>
</Dokument>""",
        corpus,
    )
    assert any(
        x["kind"] == "PENAL_BEFORE_OBLIGATION" and x["severity"] == "HIGH" and x["penal_effective"] == "PROMULGATION_PLUS_1"
        for x in res_t2b["timeline_issues"]
    ), f"T2b failed: {res_t2b['timeline_issues']}"

    # T2c: Amending bill edits existing penal Færdselsloven § 118, stk. 1, nr. 1 via fragment while § 86 a is deferred to 2027-07-01
    res_t2c = _lint_xml_str(
        """<?xml version="1.0" encoding="utf-8"?>
<Dokument>
  <Meta>
    <AccessionNumber>SYNTH2026T2C</AccessionNumber>
    <Number>903</Number><Year>2026</Year><ParliamentarySession>1</ParliamentarySession>
    <DocumentTitle>Test T2c amending penal fragment</DocumentTitle><DateOfIntroduction>2026-12-01</DateOfIntroduction>
  </Meta>
  <DokumentIndhold>
    <AendringCentreretParagraf>
      <Explicatus>§ 1</Explicatus>
      <Exitus>I færdselsloven, jf. lovbekendtgørelse nr. 118 af 12. januar 2026, foretages følgende ændringer:</Exitus>
      <AendringsNummer><Explicatus>1.</Explicatus><Aendring>
        <AendringDefinition>Efter § 86 indsættes:</AendringDefinition>
        <AendringAktion><AendringNyTekst><Paragraf><Explicatus>§ 86 a.</Explicatus><Stk>Ny færdselspligt.</Stk></Paragraf></AendringNyTekst></AendringAktion>
      </Aendring></AendringsNummer>
      <AendringsNummer><Explicatus>2.</Explicatus><Aendring>
        <AendringDefinition>I § 118, stk. 1, nr. 1, indsættes efter »§ 86,«: »§ 86 a,«.</AendringDefinition>
        <AendringAktion><AendringNyTekst /></AendringAktion>
      </Aendring></AendringsNummer>
    </AendringCentreretParagraf>
    <IkraftCentreretParagraf>
      <Explicatus>§ 2</Explicatus>
      <Stk>Loven træder i kraft den 1. januar 2027, jf. dog stk. 2.</Stk>
      <Stk><Explicatus>Stk. 2.</Explicatus> § 1, nr. 1, træder i kraft den 1. juli 2027.</Stk>
    </IkraftCentreretParagraf>
  </DokumentIndhold>
</Dokument>""",
        corpus,
    )
    assert any(
        x["kind"] == "PENAL_BEFORE_OBLIGATION" and x["severity"] == "HIGH" and "86 a" in x["cited_obligation"]
        for x in res_t2c["timeline_issues"]
    ), f"T2c failed: {res_t2c['timeline_issues']}"

    # T2d: Cross-statute penal activation (§ 1 inserts Færdselsloven § 86 a on 2027-07-01; § 2 inserts penal Straffeloven § 117, stk. 2 on 2027-01-01)
    res_t2d = _lint_xml_str(
        """<?xml version="1.0" encoding="utf-8"?>
<Dokument>
  <Meta>
    <AccessionNumber>SYNTH2026T2D</AccessionNumber>
    <Number>904</Number><Year>2026</Year><ParliamentarySession>1</ParliamentarySession>
    <DocumentTitle>Test T2d cross-statute penal</DocumentTitle><DateOfIntroduction>2026-12-01</DateOfIntroduction>
  </Meta>
  <DokumentIndhold>
    <AendringCentreretParagraf>
      <Explicatus>§ 1</Explicatus>
      <Exitus>I færdselsloven, jf. lovbekendtgørelse nr. 118 af 12. januar 2026, foretages følgende ændring:</Exitus>
      <AendringsNummer><Explicatus>1.</Explicatus><Aendring>
        <AendringDefinition>Efter § 86 indsættes:</AendringDefinition>
        <AendringAktion><AendringNyTekst><Paragraf><Explicatus>§ 86 a.</Explicatus><Stk>Ny færdselspligt.</Stk></Paragraf></AendringNyTekst></AendringAktion>
      </Aendring></AendringsNummer>
    </AendringCentreretParagraf>
    <AendringCentreretParagraf>
      <Explicatus>§ 2</Explicatus>
      <Exitus>I straffeloven, jf. lovbekendtgørelse nr. 1294 af 7. november 2025, foretages følgende ændring:</Exitus>
      <AendringsNummer><Explicatus>1.</Explicatus><Aendring>
        <AendringDefinition>I § 117 indsættes som stk. 2:</AendringDefinition>
        <AendringAktion><AendringNyTekst><Stk><Explicatus>Stk. 2.</Explicatus> Overtrædelse af færdselslovens § 86 a straffes med bøde.</Stk></AendringNyTekst></AendringAktion>
      </Aendring></AendringsNummer>
    </AendringCentreretParagraf>
    <IkraftCentreretParagraf>
      <Explicatus>§ 3</Explicatus>
      <Stk>Loven træder i kraft den 1. januar 2027, jf. dog stk. 2.</Stk>
      <Stk><Explicatus>Stk. 2.</Explicatus> § 1 træder i kraft den 1. juli 2027.</Stk>
    </IkraftCentreretParagraf>
  </DokumentIndhold>
</Dokument>""",
        corpus,
    )
    assert any(
        x["kind"] == "PENAL_BEFORE_OBLIGATION" and x["severity"] == "HIGH" and "86 a" in x["cited_obligation"]
        for x in res_t2d["timeline_issues"]
    ), f"T2d failed: {res_t2d['timeline_issues']}"

    # T2e: Multi-date amendments to same target paragraph (§ 86, stk. 3 added 2027-07-01; § 86, stk. 1 edited 2027-01-01; penal cites § 86, stk. 3 on 2027-01-01)
    res_t2e = _lint_xml_str(
        """<?xml version="1.0" encoding="utf-8"?>
<Dokument>
  <Meta>
    <AccessionNumber>SYNTH2026T2E</AccessionNumber>
    <Number>905</Number><Year>2026</Year><ParliamentarySession>1</ParliamentarySession>
    <DocumentTitle>Test T2e multi-date same para</DocumentTitle><DateOfIntroduction>2026-12-01</DateOfIntroduction>
  </Meta>
  <DokumentIndhold>
    <AendringCentreretParagraf>
      <Explicatus>§ 1</Explicatus>
      <Exitus>I færdselsloven, jf. lovbekendtgørelse nr. 118 af 12. januar 2026, foretages følgende ændringer:</Exitus>
      <AendringsNummer><Explicatus>1.</Explicatus><Aendring>
        <AendringDefinition>I § 86 indsættes som stk. 3:</AendringDefinition>
        <AendringAktion><AendringNyTekst><Stk><Explicatus>Stk. 3.</Explicatus> Ny pligt i stk. 3.</Stk></AendringNyTekst></AendringAktion>
      </Aendring></AendringsNummer>
      <AendringsNummer><Explicatus>2.</Explicatus><Aendring>
        <AendringDefinition>I § 86, stk. 1, ændres »a« til: »b«.</AendringDefinition>
        <AendringAktion><AendringNyTekst /></AendringAktion>
      </Aendring></AendringsNummer>
      <AendringsNummer><Explicatus>3.</Explicatus><Aendring>
        <AendringDefinition>I § 118, stk. 1, nr. 1, indsættes efter »§ 86,«: »§ 86, stk. 3,«.</AendringDefinition>
        <AendringAktion><AendringNyTekst /></AendringAktion>
      </Aendring></AendringsNummer>
    </AendringCentreretParagraf>
    <IkraftCentreretParagraf>
      <Explicatus>§ 2</Explicatus>
      <Stk>Loven træder i kraft den 1. januar 2027, jf. dog stk. 2.</Stk>
      <Stk><Explicatus>Stk. 2.</Explicatus> § 1, nr. 1, træder i kraft den 1. juli 2027.</Stk>
    </IkraftCentreretParagraf>
  </DokumentIndhold>
</Dokument>""",
        corpus,
    )
    assert any(
        x["kind"] == "PENAL_BEFORE_OBLIGATION" and x["severity"] == "HIGH" and x["cited_obligation"] == "§ 86, stk. 3"
        for x in res_t2e["timeline_issues"]
    ), f"T2e failed: {res_t2e['timeline_issues']}"

    # T3a-sec: Non-existent bill sections § 99, nr. 1 and § 88 in Ikraft
    res_t3a_sec = _lint_xml_str(
        """<?xml version="1.0" encoding="utf-8"?>
<Dokument>
  <Meta>
    <AccessionNumber>SYNTH2026T3ASEC</AccessionNumber>
    <Number>906</Number><Year>2026</Year><ParliamentarySession>1</ParliamentarySession>
    <DocumentTitle>Test T3a-sec</DocumentTitle><DateOfIntroduction>2026-12-01</DateOfIntroduction>
  </Meta>
  <DokumentIndhold>
    <AendringCentreretParagraf>
      <Explicatus>§ 1</Explicatus>
      <Exitus>I færdselsloven, jf. lovbekendtgørelse nr. 118 af 12. januar 2026, foretages følgende ændring:</Exitus>
      <AendringsNummer><Explicatus>1.</Explicatus><Aendring>
        <AendringDefinition>I § 86, stk. 1, ændres »a« til: »b«.</AendringDefinition>
        <AendringAktion><AendringNyTekst /></AendringAktion>
      </Aendring></AendringsNummer>
    </AendringCentreretParagraf>
    <IkraftCentreretParagraf>
      <Explicatus>§ 2</Explicatus>
      <Stk>Loven træder i kraft den 1. januar 2027, jf. dog stk. 2.</Stk>
      <Stk><Explicatus>Stk. 2.</Explicatus> § 99, nr. 1, og § 88 træder i kraft den 1. juli 2027.</Stk>
    </IkraftCentreretParagraf>
  </DokumentIndhold>
</Dokument>""",
        corpus,
    )
    dangling_refs = {x["ref"] for x in res_t3a_sec["internal_issues"] if x["kind"] == "DANGLING_BILL_SECTION_REF"}
    assert "§ 99, nr. 1" in dangling_refs and "§ 88" in dangling_refs, f"T3a-sec failed: {res_t3a_sec['internal_issues']}"

    # T3a-tgt: Absurd target § 9999 against post-LBK drifted act must NOT be silently buried as INFO_POST_LBK_DRIFT
    res_t3a_tgt = _lint_xml_str(
        """<?xml version="1.0" encoding="utf-8"?>
<Dokument>
  <Meta>
    <AccessionNumber>SYNTH2026T3ATGT</AccessionNumber>
    <Number>907</Number><Year>2026</Year><ParliamentarySession>1</ParliamentarySession>
    <DocumentTitle>Test T3a-tgt</DocumentTitle><DateOfIntroduction>2026-12-01</DateOfIntroduction>
  </Meta>
  <DokumentIndhold>
    <AendringCentreretParagraf>
      <Explicatus>§ 1</Explicatus>
      <Exitus>I færdselsloven, jf. lovbekendtgørelse nr. 118 af 12. januar 2026, som ændret ved lov nr. 500 af 1. maj 2026, foretages følgende ændring:</Exitus>
      <AendringsNummer><Explicatus>1.</Explicatus><Aendring>
        <AendringDefinition>I § 9999, stk. 1, ændres »a« til: »b«.</AendringDefinition>
        <AendringAktion><AendringNyTekst /></AendringAktion>
      </Aendring></AendringsNummer>
    </AendringCentreretParagraf>
    <IkraftCentreretParagraf>
      <Explicatus>§ 2</Explicatus>
      <Stk>Loven træder i kraft den 1. januar 2027.</Stk>
    </IkraftCentreretParagraf>
  </DokumentIndhold>
</Dokument>""",
        corpus,
    )
    assert res_t3a_tgt["counts"]["target_issues_likely_defect_despite_drift"] == 1, res_t3a_tgt["target_issues"]
    assert res_t3a_tgt["target_issues"][0]["severity"] == "MEDIUM_LIKELY_DEFECT_DESPITE_DRIFT"

    # T3b: Multi-sentence Ikraft Stk. 1 with "træder dog først i kraft"
    res_t3b = _lint_xml_str(
        """<?xml version="1.0" encoding="utf-8"?>
<Dokument>
  <Meta>
    <AccessionNumber>SYNTH2026T3B</AccessionNumber>
    <Number>908</Number><Year>2026</Year><ParliamentarySession>1</ParliamentarySession>
    <DocumentTitle>Test T3b multi-sentence Stk. 1</DocumentTitle><DateOfIntroduction>2026-12-01</DateOfIntroduction>
  </Meta>
  <DokumentIndhold><Bog><Afsnit><Kapitel>
    <Paragraf><Explicatus>§ 1.</Explicatus><Stk>Pligt 1.</Stk></Paragraf>
    <Paragraf><Explicatus>§ 2.</Explicatus><Stk>Pligt 2.</Stk></Paragraf>
    <Paragraf><Explicatus>§ 3.</Explicatus><Stk>Overtrædelse af § 2 straffes med bøde.</Stk></Paragraf>
    <Paragraf><Explicatus>§ 4.</Explicatus>
      <Stk>Loven træder i kraft den 1. januar 2027, jf. dog stk. 2. § 2 træder dog først i kraft den 1. juli 2027.</Stk>
      <Stk><Explicatus>Stk. 2.</Explicatus> § 1 træder i kraft den 1. juli 2027.</Stk>
    </Paragraf>
  </Kapitel></Afsnit></Bog></DokumentIndhold>
</Dokument>""",
        corpus,
    )
    assert any(
        x["kind"] == "PENAL_BEFORE_OBLIGATION" and x["cited_obligation"] == "§ 2" and x["obligation_effective"] == "2027-07-01"
        for x in res_t3b["timeline_issues"]
    ), f"T3b failed: {res_t3b['timeline_issues']}"


def test_live_2026_regressions(corpus: CorpusIndex, cache_dir: Path = CACHE_DIR) -> int:
    executed_bills: list[str] = []

    # L 19: Clean bill with zero internal/typo/timeline/shift issues; 1 high/critical blast-radius item
    r19 = lint_bill(cache_dir / "202612L00019.xml", corpus)
    assert r19["counts"]["internal_issues"] == 0, r19["internal_issues"]
    assert r19["counts"]["typo_issues"] == 0, r19["typo_issues"]
    assert r19["counts"]["target_checks_total"] == 11, r19["counts"]
    assert r19["counts"]["target_issues_high"] == 0, r19["target_issues"]
    assert r19["counts"]["target_issues_likely_defect_despite_drift"] == 0, r19["target_issues"]
    assert r19["counts"]["timeline_issues"] == 0, r19["timeline_issues"]
    assert r19["counts"]["intra_statute_shift_alerts"] == 0, r19["intra_statute_shift_alerts"]
    assert r19["counts"]["blast_radius_high_or_critical"] == 1, r19["blast_radius"]
    executed_bills.append("202612L00019.xml")

    # L 82: Zero non-drift internal/target/typo/timeline/shift defects; known post-LBK drift items isolated
    r82 = lint_bill(cache_dir / "202612L00082.xml", corpus)
    assert r82["counts"]["internal_issues_non_drift"] == 0, r82["internal_issues"]
    assert r82["counts"]["internal_issues_post_lbk_drift"] == 9, r82["internal_issues"]
    assert r82["counts"]["typo_issues"] == 0, r82["typo_issues"]
    assert r82["counts"]["target_checks_total"] == 52, r82["counts"]
    assert r82["counts"]["target_issues_high"] == 0, r82["target_issues"]
    assert r82["counts"]["target_issues_likely_defect_despite_drift"] == 0, r82["target_issues"]
    assert r82["counts"]["target_issues_post_lbk_drift"] == 16, r82["target_issues"]
    assert r82["counts"]["timeline_issues"] == 0, r82["timeline_issues"]
    assert r82["counts"]["intra_statute_shift_alerts"] == 0, r82["intra_statute_shift_alerts"]
    executed_bills.append("202612L00082.xml")

    # L 83: RPL § 260 stk 1, stk 2, § 267 a stk 1 + space typo » stk. 6-8« + clean § 30 partial-led timeline
    r83 = lint_bill(cache_dir / "202612L00083.xml", corpus)
    sites83 = {x["unamended_citing_site"] for x in r83["intra_statute_shift_alerts"]}
    assert {"§ 260, stk. 1", "§ 260, stk. 2", "§ 267 a, stk. 1"}.issubset(sites83), sites83
    assert any(x["kind"] == "DRAFTING_SYNTAX_TYPO" and "» stk. 6-8«" in x["match"] for x in r83["typo_issues"])
    assert r83["counts"]["timeline_issues"] == 0, r83["timeline_issues"]
    executed_bills.append("202612L00083.xml")

    # L 89: 0 parser FPs in internal_issues (only genuine § 5, stk. 10), 2 newly caught Friplejeboligloven shifts,
    #       missing period + unmatched guillemet, Serviceloven § 4 stk 4 downgraded to INFO_HANDLED_IN_BILL,
    #       Barnets lov § 12 stk 3 tagged with transitional sunset 2027-12-31!
    r89 = lint_bill(cache_dir / "202612L00089.xml", corpus)
    assert r89["counts"]["internal_issues_non_drift"] == 1
    assert r89["counts"]["internal_issues_post_lbk_drift"] == 0, r89["internal_issues"]
    sites89 = {x["unamended_citing_site"] for x in r89["intra_statute_shift_alerts"]}
    assert {"§ 68, stk. 2", "§ 97"} == sites89, sites89
    typo_kinds89 = {x["kind"] for x in r89["typo_issues"]}
    assert {"UNMATCHED_GUILLEMET", "MISSING_TERMINAL_PERIOD"} == typo_kinds89, r89["typo_issues"]
    assert any(br["severity"] == "INFO_HANDLED_IN_BILL" and "§ 4, stk. 4" in br["affected_para"] for br in r89["blast_radius"])
    assert any(
        br["severity"] == "HIGH_STK_REPEAL"
        and "§ 12, stk. 3" in br["affected_para"]
        and any(t["until"] == "2027-12-31" for t in br.get("transitional_until", []))
        for br in r89["blast_radius"]
    )
    executed_bills.append("202612L00089.xml")

    # L 102: critical § 7, stk. 3 -> § 1, nr. 42 + 0 parser FPs (no § 174 a / § 10 b drift) + RPL § 970 + LOV 804/2026
    r102 = lint_bill(cache_dir / "202612L00102.xml", corpus)
    assert r102["counts"]["internal_issues"] == 1, r102["internal_issues"]
    assert r102["internal_issues"][0]["kind"] == "DANGLING_BILL_NR_REF"
    assert r102["internal_issues"][0]["ref"] == "§ 1, nr. 42"
    assert any(x["unamended_citing_site"] == "§ 970, stk. 2" for x in r102["intra_statute_shift_alerts"])
    assert any(
        br["severity"] == "HIGH_STK_SHIFT"
        and any(s["accn"] == "A20260080430" and not s["updated_in_same_bill"] for s in br["sample_affected"])
        for br in r102["blast_radius"]
    )
    executed_bills.append("202612L00102.xml")

    # L 103: LOV 457/2011 triple intra-statute shift + stray colon typo
    r103 = lint_bill(cache_dir / "202612L00103.xml", corpus)
    sites103 = {x["unamended_citing_site"] for x in r103["intra_statute_shift_alerts"]}
    assert {"§ 5, stk. 4", "§ 5, stk. 5", "§ 11, stk. 1"} == sites103, sites103
    assert any(x["kind"] == "DRAFTING_SYNTAX_TYPO" for x in r103["typo_issues"])
    executed_bills.append("202612L00103.xml")

    # L 106: 0 parser FPs (internal drift dropped 36 -> 11, NO § 15 b HIGH_PARA_REPEAL FP),
    #        Ejendomskreditselskaber § 13, stk. 3 caught, inconsistent date 16. november 2025 caught,
    #        savings clauses tagged on LBK 1537/2025 & Ejendomskreditselskaber § 8 a!
    r106 = lint_bill(cache_dir / "202612L00106.xml", corpus)
    assert r106["counts"]["internal_issues_non_drift"] == 0
    assert r106["counts"]["internal_issues_post_lbk_drift"] == 11, r106["internal_issues"]
    assert not any(br["severity"] == "HIGH_PARA_REPEAL" for br in r106["blast_radius"]), r106["blast_radius"]
    assert any(br["severity"] == "CRITICAL_ACT_REPEAL" and br["affected_doc_count"] == 10 and br.get("explicitly_saved_by_clause") for br in r106["blast_radius"])
    sites106 = {x["unamended_citing_site"] for x in r106["intra_statute_shift_alerts"]}
    assert {"§ 1, stk. 1", "§ 322", "§ 13, stk. 3"} == sites106, sites106
    typo_kinds106 = {x["kind"] for x in r106["typo_issues"]}
    assert {"TARGET_LAW_TITLE_TYPO", "DRAFTING_SYNTAX_TYPO", "INCONSISTENT_ACT_DATE"} == typo_kinds106, r106["typo_issues"]
    assert r106["counts"]["typo_issues"] == 4
    executed_bills.append("202612L00106.xml")

    # L 110: Hjemrejseloven § 21, stk. 1
    r110 = lint_bill(cache_dir / "202612L00110.xml", corpus)
    assert {x["unamended_citing_site"] for x in r110["intra_statute_shift_alerts"]} == {"§ 21, stk. 1"}
    executed_bills.append("202612L00110.xml")

    # L 99 & L 111: clean bills with zero false positives
    for fn in ("202612L00099.xml", "202612L00111.xml"):
        r = lint_bill(cache_dir / fn, corpus)
        assert r["counts"]["internal_issues"] == 0
        assert r["counts"]["typo_issues"] == 0
        assert r["counts"]["target_issues_high"] == 0
        assert r["counts"]["target_issues_likely_defect_despite_drift"] == 0
        assert r["counts"]["timeline_issues"] == 0
        assert r["counts"]["intra_statute_shift_alerts"] == 0
        executed_bills.append(fn)

    assert len(set(executed_bills)) == len(executed_bills) == 10, executed_bills
    return len(executed_bills)


def main() -> None:
    ap = argparse.ArgumentParser(description="Test suite for lsf_linter.py")
    ap.add_argument("--offline-only", action="store_true", help="Run only corpus-independent unit/grammar tests (for CI without data/parsed_tier2.json)")
    ap.add_argument("--bills-dir", type=Path, default=CACHE_DIR, help="Directory containing cached live LSF bill XMLs")
    args = ap.parse_args()

    grammar_cnt = test_expand_para_header_grammar()
    print(f"[PASS] test_expand_para_header_grammar ({grammar_cnt} grammar/edge assertions)")
    test_t1_missing_para_matrix()
    print("[PASS] test_t1_missing_para_matrix (T1a-T1j + T3c)")

    if args.offline_only:
        print(f"\nOFFLINE UNIT TESTS PASSED ({grammar_cnt} grammar + T1a-T1j/T3c; corpus regressions skipped via --offline-only)!")
        return

    corpus = CorpusIndex()
    test_t2_and_t3_adversarial_matrix(corpus)
    print("[PASS] test_t2_and_t3_adversarial_matrix (T2a-T2e + T3a-sec + T3a-tgt + T3b)")
    live_cnt = test_live_2026_regressions(corpus, cache_dir=args.bills_dir)
    print(f"[PASS] test_live_2026_regressions ({live_cnt}/{live_cnt} live 2026 bills verified)")
    print(f"\nALL TESTS PASSED ({grammar_cnt} grammar + 18 adversarial cases + {live_cnt}/{live_cnt} live regressions)!")


if __name__ == "__main__":
    main()
