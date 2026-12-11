#!/usr/bin/env python3
"""Unit and Phase C regression tests for Track 10 (Nationalt Definitionsatlas)."""
from __future__ import annotations

import sys
import tempfile
import unittest
import xml.etree.ElementTree as ET
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))

from track10_definitions import (
    SHORTHAND_ALIAS_TERMS,
    base_clean_term,
    canonicalize_ressort,
    classify_citation_forwarding,
    clean_raw_term,
    conservative_suffix_lemma,
    content_tokens,
    detect_clause_modality,
    detect_scope_kind,
    detect_territorial_realm,
    extract_commencement_date,
    extract_from_xml_doc,
    extract_prose_definitions,
    extract_repealed_keys,
    identify_superseded_active_editions,
    is_active_dk_substantive,
    is_temporary_crisis_scheme,
    jaccard_and_containment,
    norm_instrument_family_title,
    score_term_cluster,
)


class TestTrack10Definitions(unittest.TestCase):
    def _dummy_meta(
        self,
        accn: str = "A20250000130",
        ressort: str = "Erhvervsministeriet",
        title: str = "Testlov",
        doc_type: str = "Lov",
    ) -> dict:
        return {
            "accn": accn,
            "shortName": "LOV nr 1 af 01/01/2025",
            "title": title,
            "popularTitle": "",
            "documentType": doc_type,
            "documentTypeEliCode": "LOVH",
            "ressortName": ressort,
            "retsinfoLink": "/eli/lta/2025/1",
        }

    def test_xml_list_index_extraction(self) -> None:
        xml = """<?xml version="1.0" encoding="utf-8"?>
        <Dokument>
          <Meta><Ministry>Erhvervsministeriet</Ministry><Year>2025</Year></Meta>
          <DokumentIndhold>
            <Paragraf>
              <Explicatus>§ 2.</Explicatus>
              <Stk>
                <Exitus><Linea><Char>I denne lov forstås ved:</Char></Linea></Exitus>
                <Exitus>
                  <Index>
                    <Indentatio>
                      <Explicatus>1)</Explicatus>
                      <Exitus>
                        <Linea><Char formaChar="Italic">Virksomhed:</Char></Linea>
                        <Linea><Char>Enhver enhed, der udøver økonomisk aktivitet uanset retlig form.</Char></Linea>
                      </Exitus>
                    </Indentatio>
                    <Indentatio>
                      <Explicatus>2)</Explicatus>
                      <Exitus>
                        <Linea><Char>Bruger:En fysisk eller juridisk person, der anvender en tjeneste.</Char></Linea>
                      </Exitus>
                    </Indentatio>
                  </Index>
                </Exitus>
              </Stk>
            </Paragraf>
          </DokumentIndhold>
        </Dokument>"""
        with tempfile.NamedTemporaryFile("w", suffix=".xml", delete=False, encoding="utf-8") as tf:
            tf.write(xml)
            p = Path(tf.name)
        try:
            defs, stats = extract_from_xml_doc(self._dummy_meta(), p)
            self.assertFalse(stats["xml_parse_error"])
            self.assertEqual(len(defs), 2)
            self.assertEqual(defs[0]["clean_term"], "virksomhed")
            self.assertEqual(defs[0]["site"], "§ 2, nr. 1")
            self.assertEqual(defs[0]["scope_kind"], "local_lov")
            self.assertEqual(defs[0]["realm"], "DK")
            self.assertEqual(defs[1]["clean_term"], "bruger")
            self.assertIn("missing_space_after_colon", defs[1]["noise_flags"])
        finally:
            p.unlink(missing_ok=True)

    def test_excluded_xml_ancestors_ignored(self) -> None:
        """Definitions inside <AendringNyTekst> or <Bilag> must NOT be extracted."""
        xml = """<?xml version="1.0" encoding="utf-8"?>
        <Dokument>
          <Meta><Ministry>Justitsministeriet</Ministry><Year>2025</Year></Meta>
          <DokumentIndhold>
            <AendringNyTekst>
              <Paragraf>
                <Explicatus>§ 9.</Explicatus>
                <Stk><Exitus><Linea><Char>Ved virksomhed forstås i denne lov en ændret definition.</Char></Linea></Exitus></Stk>
              </Paragraf>
            </AendringNyTekst>
          </DokumentIndhold>
        </Dokument>"""
        with tempfile.NamedTemporaryFile("w", suffix=".xml", delete=False, encoding="utf-8") as tf:
            tf.write(xml)
            p = Path(tf.name)
        try:
            defs, _ = extract_from_xml_doc(self._dummy_meta(), p)
            self.assertEqual(defs, [])
        finally:
            p.unlink(missing_ok=True)

    def test_dormant_chapter_flagged_and_excluded(self) -> None:
        """Phase C Defect 4 regression: <Kapitel> with (Udelades)/(Ophævet) must be flagged dormant."""
        xml = """<?xml version="1.0" encoding="utf-8"?>
        <Dokument>
          <Meta><Ministry>Erhvervsministeriet</Ministry><Year>2025</Year></Meta>
          <DokumentIndhold>
            <Kapitel>
              <Explicatus>Kapitel 11</Explicatus>
              <Rubrica><Linea><Char>(Udelades)</Char></Linea></Rubrica>
              <Paragraf>
                <Explicatus>§ 212.</Explicatus>
                <Stk><Exitus><Linea><Char>Ved ejer forstås i dette kapitel den som er registreret som skibets ejer i skibsregisteret.</Char></Linea></Exitus></Stk>
              </Paragraf>
            </Kapitel>
          </DokumentIndhold>
        </Dokument>"""
        with tempfile.NamedTemporaryFile("w", suffix=".xml", delete=False, encoding="utf-8") as tf:
            tf.write(xml)
            p = Path(tf.name)
        try:
            defs, _ = extract_from_xml_doc(self._dummy_meta(), p)
            self.assertEqual(len(defs), 1)
            self.assertTrue(defs[0]["is_dormant_chapter"])
            self.assertIn("dormant_chapter", defs[0]["noise_flags"])
            self.assertFalse(is_active_dk_substantive(defs[0]))
        finally:
            p.unlink(missing_ok=True)

    def test_future_dated_and_repeal_detection(self) -> None:
        """Phase C Defect 4 regression: future commencement > freeze_date & strict full-act repeal."""
        xml_future = """<?xml version="1.0" encoding="utf-8"?>
        <Dokument>
          <Meta><Ministry>Klima-, Energi- og Forsyningsministeriet</Ministry><Year>2026</Year></Meta>
          <DokumentIndhold>
            <Paragraf>
              <Explicatus>§ 2.</Explicatus>
              <Stk><Exitus><Linea><Char>Ved virksomhed forstås i denne bekendtgørelse enhver økonomisk aktiv enhed i Danmark.</Char></Linea></Exitus></Stk>
            </Paragraf>
            <Paragraf>
              <Explicatus>§ 28.</Explicatus>
              <Stk><Exitus><Linea><Char>Bekendtgørelsen træder i kraft den 1. januar 2027.</Char></Linea></Exitus></Stk>
            </Paragraf>
          </DokumentIndhold>
        </Dokument>"""
        with tempfile.NamedTemporaryFile("w", suffix=".xml", delete=False, encoding="utf-8") as tf:
            tf.write(xml_future)
            p = Path(tf.name)
        try:
            defs, st = extract_from_xml_doc(self._dummy_meta(doc_type="Bekendtgørelse"), p, freeze_date="2026-12-10")
            self.assertEqual(st["commencement_date"], "2027-01-01")
            self.assertTrue(st["is_future_dated"])
            self.assertTrue(defs[0]["is_future_dated"])
            self.assertFalse(is_active_dk_substantive(defs[0]))
        finally:
            p.unlink(missing_ok=True)

        # Full-act repeal vs partial section amendment
        xml_repeal = ET.fromstring("""<Dokument><DokumentIndhold>
          <Paragraf><Explicatus>§ 18.</Explicatus>
            <Stk><Exitus><Linea><Char>Loven træder i kraft den 9. december 2026.</Char></Linea></Exitus></Stk>
            <Stk><Explicatus>Stk. 2.</Explicatus><Exitus><Linea><Char>Lov om produktansvar, jf. lovbekendtgørelse nr. 261 af 20. marts 2007, ophæves.</Char></Linea></Exitus></Stk>
            <Stk><Explicatus>Stk. 3.</Explicatus><Exitus><Linea><Char>I lov om radioudstyr, jf. lovbekendtgørelse nr. 958 af 22. juni 2022, foretages følgende ændring: § 5 ophæves.</Char></Linea></Exitus></Stk>
          </Paragraf>
        </DokumentIndhold></Dokument>""")
        self.assertEqual(extract_commencement_date(xml_repeal, "Lov"), "2026-12-09")
        self.assertEqual(extract_repealed_keys(xml_repeal), [("LBK", 261, "2007-03-20")])

    def test_territorial_realm_detection(self) -> None:
        """Phase C Defect 1 regression: DK / GL / FO / GL+FO realm classification."""
        self.assertEqual(detect_territorial_realm({"title": "Lov om produktansvar"}), "DK")
        self.assertEqual(
            detect_territorial_realm({"title": "Lov for Grønland om kontrol med nukleart materiale"}),
            "GL",
        )
        self.assertEqual(
            detect_territorial_realm({"title": "Lov om beskyttelse af havmiljøet i den eksklusive økonomiske zone ved Grønland"}),
            "GL",
        )
        self.assertEqual(
            detect_territorial_realm({"title": "Bekendtgørelse for Færøerne af lov om produktansvar"}),
            "FO",
        )
        self.assertEqual(
            detect_territorial_realm({"title": "Bekendtgørelse om forsikring for flyvning i Grønland og på Færøerne"}),
            "GL+FO",
        )
        # Explicit Denmark coverage stays DK
        self.assertEqual(
            detect_territorial_realm({"title": "Bekendtgørelse for Danmark og Færøerne om eftersøgning og redning"}),
            "DK",
        )
        self.assertEqual(
            detect_territorial_realm({"title": "Bekendtgørelse om tolkning til borgere med grønlandsk baggrund i Danmark"}),
            "DK",
        )

    def test_temporary_covid_crisis_scheme_detection(self) -> None:
        """Phase C Defect 4 regression: COVID compensation schemes excluded, veterinary BEKs kept."""
        self.assertTrue(
            is_temporary_crisis_scheme({
                "title": "Bekendtgørelse om en midlertidig kompensationsordning for freelancere i økonomisk krise som følge af COVID-19"
            })
        )
        self.assertFalse(
            is_temporary_crisis_scheme({"title": "Bekendtgørelse om COVID-19 i pelsdyr"})
        )

    def test_delegation_clause_rejected(self) -> None:
        """Delegation clauses ('hvad der forstås ved') must NEVER be extracted as definitions."""
        txt = "Ministeren kan fastsætte nærmere regler om, hvad der i denne lov skal forstås ved krigsmateriel."
        defs = extract_prose_definitions(txt, self._dummy_meta(), {"year": "2025", "xml_ministry": ""}, "5", 1, "§ 5", "lex_dania_xml", [])
        self.assertEqual(defs, [])

    def test_prose_ved_forstaas_and_scope_and_modality(self) -> None:
        txt = "Ved lønmodtager forstås i denne lov en person, der modtager vederlag for personligt arbejde i tjenesteforhold."
        defs = extract_prose_definitions(txt, self._dummy_meta(), {"year": "2025", "xml_ministry": ""}, "1", 1, "§ 1", "lex_dania_xml", [])
        self.assertEqual(len(defs), 1)
        self.assertEqual(defs[0]["clean_term"], "lønmodtager")
        self.assertEqual(defs[0]["scope_kind"], "local_lov")
        self.assertEqual(defs[0]["clause_modality"], "definition")

        # Syntactically unqualified scope label (Defect 7)
        self.assertEqual(detect_scope_kind("Ved X forstås enhver person."), "syntactically_unqualified")

        ext_txt = "Ved benzinforhandlerkontrakter forstås i denne lov også servitutter, der tinglyses."
        ext_defs = extract_prose_definitions(ext_txt, self._dummy_meta(), {"year": "2025", "xml_ministry": ""}, "2", 1, "§ 2", "lex_dania_xml", [])
        self.assertEqual(len(ext_defs), 1)
        self.assertEqual(ext_defs[0]["clause_modality"], "extension")

    def test_citation_forwarding_detection(self) -> None:
        pure_eu = "Definitionerne i artikel 2, nr. 18, i Kommissionens forordning (EU) nr. 651/2014 af 17. juni 2014 om visse kategorier af støttes forenelighed."
        has_ref, is_pure = classify_citation_forwarding(pure_eu)
        self.assertTrue(has_ref)
        self.assertTrue(is_pure)

        pure_rec = "Mikrovirksomheder, små og mellemstore virksomheder, som defineret i Kommissionens henstilling (EF) nr. 361/2003 af 6. maj 2003 om definitionen af mikrovirksomheder, små og mellemstore virksomheder, (EU-Tidende 2003, nr. L 124, af 20. maj 2003, side 36)."
        has_ref2, is_pure2 = classify_citation_forwarding(pure_rec)
        self.assertTrue(has_ref2)
        self.assertTrue(is_pure2)

        substantive = "En fysisk eller juridisk person, som anvender en betalingstjeneste enten som betaler eller som betalingsmodtager, jf. § 2."
        has_ref3, is_pure3 = classify_citation_forwarding(substantive)
        self.assertTrue(has_ref3)
        self.assertFalse(is_pure3)

    def test_conservative_lemmatization_phase_c_regressions(self) -> None:
        """Phase C Defect 2 regressions: all 4 false merges blocked, adjective-noun merged, idempotent."""
        attested = {
            "virksomhed", "brug", "bruger", "fisk", "fisker", "forbrug", "forbruger", "indtægt",
            "rede", "reder", "rederen",
            "cigar", "cigaret",
            "natarbejde", "natarbejder",
            "skifteholdsarbejde", "skifteholdsarbejder",
            "kompetent myndighed", "kompetente myndighed", "kompetente myndigheder",
            "ledelsesorgan", "ledelsesorganet",
        }
        # Valid merges preserved
        self.assertEqual(conservative_suffix_lemma("virksomheder", attested), "virksomhed")
        self.assertEqual(conservative_suffix_lemma("indtægter", attested), "indtægt")
        self.assertEqual(conservative_suffix_lemma("ledelsesorganet", attested), "ledelsesorgan")
        self.assertEqual(conservative_suffix_lemma("rederen", attested), "reder")

        # Anti-agentive & -er/-r guards (Defect 2 items 1, 3, 4)
        self.assertEqual(conservative_suffix_lemma("bruger", attested), "bruger")
        self.assertEqual(conservative_suffix_lemma("forbruger", attested), "forbruger")
        self.assertEqual(conservative_suffix_lemma("fisker", attested), "fisker")
        self.assertEqual(conservative_suffix_lemma("reder", attested), "reder")
        self.assertEqual(conservative_suffix_lemma("natarbejder", attested), "natarbejder")
        self.assertEqual(conservative_suffix_lemma("skifteholdsarbejder", attested), "skifteholdsarbejder")

        # Lexical -et stem guard (Defect 2 item 2)
        self.assertEqual(conservative_suffix_lemma("cigaret", attested), "cigaret")

        # Definite/plural adjective-noun normalization (Defect 2 item 5)
        self.assertEqual(conservative_suffix_lemma("kompetente myndighed", attested), "kompetent myndighed")
        self.assertEqual(conservative_suffix_lemma("kompetente myndigheder", attested), "kompetent myndighed")

        # Strict idempotency
        for t in attested:
            l1 = conservative_suffix_lemma(t, attested)
            l2 = conservative_suffix_lemma(l1, attested)
            self.assertEqual(l1, l2, f"Non-idempotent lemma for {t}: {l1} -> {l2}")

        # Leading article & numbered prefix strip (Defect 7)
        self.assertEqual(base_clean_term("En virksomhed"), "virksomhed")
        self.assertEqual(base_clean_term("»Bygge- og anlægsarbejder«:"), "bygge- og anlægsarbejder")
        self.assertEqual(clean_raw_term("1) Bruttosubventionsækvivalent"), "Bruttosubventionsækvivalent")
        self.assertEqual(base_clean_term("1) Bruttosubventionsækvivalent"), "bruttosubventionsækvivalent")

    def test_shorthand_alias_exclusion(self) -> None:
        """Phase C Defect 5 regression: shorthand aliases get fragmentation_index = 0 and alias status."""
        self.assertIn("forordning", SHORTHAND_ALIAS_TERMS)
        self.assertIn("konventionen", SHORTHAND_ALIAS_TERMS)
        self.assertIn("loven", SHORTHAND_ALIAS_TERMS)
        dummy_entries = [
            {
                "accn": "A1", "short_name": "L1", "title": "T1", "document_type": "Lov",
                "realm": "DK", "ressort_canonical": "Erhvervsministeriet", "ressort_raw": "Erhvervsministeriet",
                "site": "§ 1", "eli_url": "https://x/1", "raw_term": "Forordning", "scope_kind": "local_lov",
                "clause_modality": "definition", "is_pure_citation_forwarding": False,
                "is_dormant_chapter": False, "is_future_dated": False,
                "is_temporary_crisis_scheme": False, "is_repealed_in_snapshot": False,
                "token_count": 10, "char_len": 80,
                "definition_text": "Europa-Parlamentets og Rådets forordning nummer 536 fra 2014 om kliniske forsøg med humanmedicinske lægemidler.",
            },
            {
                "accn": "A2", "short_name": "L2", "title": "T2", "document_type": "Lov",
                "realm": "DK", "ressort_canonical": "Miljøministeriet", "ressort_raw": "Miljøministeriet",
                "site": "§ 2", "eli_url": "https://x/2", "raw_term": "Forordning", "scope_kind": "local_lov",
                "clause_modality": "definition", "is_pure_citation_forwarding": False,
                "is_dormant_chapter": False, "is_future_dated": False,
                "is_temporary_crisis_scheme": False, "is_repealed_in_snapshot": False,
                "token_count": 10, "char_len": 80,
                "definition_text": "Kommissionens gennemførelsesakt om overvågning af udledninger fra skibsfart i havområder.",
            },
        ]
        cl = score_term_cluster("forordning", dummy_entries)
        self.assertTrue(cl["is_shorthand_alias"])
        self.assertEqual(cl["fragmentation_index"], 0.0)
        self.assertEqual(cl["review_status"], "udeladt_shorthand_alias")

    def test_canonical_ressort_collapse(self) -> None:
        self.assertEqual(canonicalize_ressort("Beskæftigelsesministeriet"), "Beskæftigelses- og Ligestillingsministeriet")
        self.assertEqual(canonicalize_ressort("Socialministeriet"), "Social- og Boligministeriet")
        self.assertEqual(canonicalize_ressort("Erhvervs- og Vækstministeriet"), "Erhvervsministeriet")
        self.assertNotEqual(canonicalize_ressort("Erhvervsministeriet"), canonicalize_ressort("Justitsministeriet"))

    def test_jaccard_and_containment(self) -> None:
        t1 = content_tokens("Enhver løsøregenstand herunder elektricitet og software")
        t2 = content_tokens("En industrielt fremstillet artikel men ikke edb-programmer")
        jacc, cont, inter, union = jaccard_and_containment(t1, t2)
        self.assertEqual(inter, 0)
        self.assertEqual(jacc, 0.0)
        self.assertEqual(cont, 0.0)
        self.assertGreater(union, 5)


    def test_track8_canonical_realm_and_cross_version_dedup(self) -> None:
        """Wave 2 Stage 3 regressions: Track 8 realm alignment (spiralsagen=DK, GL orders=GL)
        and active-first cross-version deduplication (future-dated never evicts active)."""
        self.assertEqual(detect_territorial_realm({"accn": "A20260072230", "title": "Lov om godtgørelse til kvinder fra Grønland"}), "DK")
        self.assertEqual(detect_territorial_realm({"accn": "B20090016905", "title": "Bekendtgørelse om ..."}), "GL")

        files = [
            {"accn": "A20110045630", "documentTypeEliCode": "LOVH", "shortName": "LOV nr 456 af 18/05/2011",
             "title": "Lov om investeringsforeninger m.v."},
            {"accn": "A20260044529", "documentTypeEliCode": "LBKH", "shortName": "LBK nr 445 af 17/04/2026",
             "title": "Bekendtgørelse af lov om investeringsforeninger m.v."},
            {"accn": "B20250134105", "documentTypeEliCode": "BEKH", "shortName": "BEK nr 1341 af 21/11/2025",
             "title": "Bekendtgørelse om testordning"},
            {"accn": "B20260102905", "documentTypeEliCode": "BEKH", "shortName": "BEK nr 1029 af 01/12/2026",
             "title": "Bekendtgørelse om testordning"},
        ]
        rmap = {f["accn"]: "DK" for f in files}
        # B20260102905 is future-dated -> MUST NOT evict active B20250134105!
        sup = identify_superseded_active_editions(
            files,
            future_accns={"B20260102905"},
            repealed_accns=set(),
            realm_map=rmap,
        )
        self.assertEqual(sup.get("A20110045630"), "A20260044529")
        self.assertNotIn("A20260044529", sup)
        self.assertNotIn("B20250134105", sup)
        self.assertEqual(norm_instrument_family_title("Bekendtgørelse af lov om investeringsforeninger m.v."),
                         norm_instrument_family_title("Lov om investeringsforeninger m.v."))


if __name__ == "__main__":
    unittest.main()
