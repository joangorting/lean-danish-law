#!/usr/bin/env python3
"""
Build hand_check_25.json programmatically from atlas.json + summary_stats.json
so that every verbatim statutory quote, AccessionNumber, ELI URL, realm, and
metric is 100% faithful to the active DK-only extracted corpus (zero transcription errors).

Items 1-20: Exact deterministic Top-20 most fragmented active DK-only conceptual terms
            (zero cherry-picking; excluding GL/FO realm collisions, dormant chapters,
            future-dated acts, defunct COVID-19 crisis schemes, repealed-in-snapshot acts,
            and document-local shorthand aliases).
Items 21-25: 5 headline citizen/consumer/property/SME terms (husstand, nærtstående,
             forbruger, produkt, ejendom).
"""
from __future__ import annotations

import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE.parent))
import common  # noqa: E402
from track10_definitions import (  # noqa: E402
    DEFAULT_ATLAS_PATH,
    content_tokens,
    is_active_dk_substantive,
    jaccard_and_containment,
)

RESULTS_V2_DIR = common.RESULTS_V2_DIR
MANIFEST_PATH = common.MANIFEST_TIER2_PATH

# Honest manual legal/red-team classification of each of the 25 active DK-only pairs:
# Categories:
#   - REAL_OVERLAPPING_BOUNDARY: Genuinely divergent legal criteria across >=2 ministries
#     where overlapping citizens, businesses, or IT systems face conflicting definitions.
#   - REAL_DOMAIN_POLYSEMY: Genuinely divergent legal definitions across >=2 ministries
#     arising from distinct sectoral specialization (still a cross-domain IT/search hazard).
#   - PARTIAL_OR_CITATION_SENSITIVE: Low lexical overlap driven primarily by wording
#     variation or EU citation-forwarding vs inline transposition; not a clean semantic clash.
#   - PARSER_ARTIFACT: Extraction/truncation/OCR error.
HAND_LABELS: dict[str, dict[str, str]] = {
    "virksomhed": {
        "verdict": "REAL_OVERLAPPING_BOUNDARY",
        "counts_as_real_divergence": "true",
        "legal_diff_summary": (
            "Erhvervsvirksomhedsloven (LBK nr 639/2026 § 1, stk. 2, Erhvervsministeriet) afgrænser 'virksomhed' til "
            "enkeltmandsvirksomheder, I/S, K/S, andelsselskaber m.v. og EKSKLUDERER udtrykkeligt aktie-/anpartsselskaber "
            "under selskabsloven; energiberedskabsloven (LOV nr 258/2025 § 3, nr. 31, Klima-, Energi- og Forsyningsministeriet) "
            "omfatter enhver fysisk eller juridisk person anerkendt under national ret."
        ),
        "red_team_note": "Begge er aktive DK-love mærket 'I denne lov' (bevidst lokal afgrænsning), men centrale erhvervsregistre og tværministerielle erhvervsportaler støder direkte ind i A/S- og ApS-grænsen.",
    },
    "operatør": {
        "verdict": "REAL_DOMAIN_POLYSEMY",
        "counts_as_real_divergence": "true",
        "legal_diff_summary": (
            "Offshoresikkerhedsloven (LBK nr 794/2026 § 3, stk. 1, nr. 17, Beskæftigelses- og Ligestillingsministeriet) "
            "definerer 'operatør' som den udpegede virksomhed under undergrundsloven; CO2-kvoteloven (LOV nr 1767/2023 § 3, nr. 4, "
            "Klima-, Energi- og Forsyningsministeriet) definerer 'operatør' som driftsleder, luftfarts-, søfarts- eller brændstofoperatør under EU-kvotereglerne."
        ),
        "red_team_note": "Sektorbestemt polysemi i to aktive DK-love ('I denne lov'); samme energiselskab kan dog være begge dele under to forskellige ministerier.",
    },
    "kompetent myndighed": {
        "verdict": "REAL_DOMAIN_POLYSEMY",
        "counts_as_real_divergence": "true",
        "legal_diff_summary": (
            "Udstationeringsloven (LBK nr 681/2026 § 8 a, Beskæftigelses- og Ligestillingsministeriet) knytter 'kompetent myndighed' "
            "snævert til EU-direktiverne 96/71 og 2014/67 (IMI-samarbejde); lov om anerkendelse af visse uddannelses- og erhvervsmæssige "
            "kvalifikationer (LOV nr 1871/2015 § 2, nr. 5, Forsknings-, Uddannelses- og Digitaliseringsministeriet) definerer det som "
            "myndigheder/organer bemyndiget til uddannelsesbeviser og adgang til lovregulerede erhverv."
        ),
        "red_team_note": "Samlet med 'kompetente myndighed'/'kompetente myndigheder' og tværversions-deduplikeret (17 aktive DK-dokumenter på tværs af 8 ministerier). Udstationeringslovens § 8 a er 'syntactically_unqualified' i selve sætningen og rummer EU-henvisninger.",
    },
    "ansøger": {
        "verdict": "REAL_DOMAIN_POLYSEMY",
        "counts_as_real_divergence": "true",
        "legal_diff_summary": (
            "Jernbaneloven (LOV nr 686/2015 § 3, nr. 2, By-, Land- og Transportministeriet) definerer 'ansøger' som enhver fysisk/juridisk "
            "person med interesse i infrastrukturkapacitet; udbudsloven (LBK nr 116/2025 § 24, nr. 4, Erhvervsministeriet) afgrænser til "
            "økonomiske aktører i specifikke udbudsprocedurer."
        ),
        "red_team_note": "Sektorbestemt rolleterm i to aktive DK-love ('I denne lov'); viser hvordan sagsbehandlingssystemer ikke kan dele én generisk 'ansøger'-entitet.",
    },
    "behandling": {
        "verdict": "REAL_DOMAIN_POLYSEMY",
        "counts_as_real_divergence": "true",
        "legal_diff_summary": (
            "Retshåndhævelsesloven (LOV nr 410/2017 § 3, nr. 2, Justitsministeriet) definerer 'behandling' som enhver aktivitet over "
            "personoplysninger; sundhedslovgivningen (BEK nr 359/2019 § 1, stk. 1 jf. sundhedslovens § 5, Sundheds- og Kirkeministeriet) "
            "definerer 'behandling' som klinisk undersøgelse, diagnosticering, pleje og forebyggelse."
        ),
        "red_team_note": "Konservativt klassificeret som sektor-polysemi/homonymi i Phase C (i stedet for overlappende retsgrænse), men fortsat en høj digitaliseringsrisiko i sundheds-IT, hvor journalsystemer håndterer 'behandling' (data) om 'behandling' (patient) samtidigt.",
    },
    "bruger": {
        "verdict": "REAL_OVERLAPPING_BOUNDARY",
        "counts_as_real_divergence": "true",
        "legal_diff_summary": (
            "Betalingsloven (LBK nr 463/2026 § 7, nr. 14, Erhvervsministeriet) inkluderer enhver fysisk eller juridisk person "
            "(inkl. forbrugere) som betaler/modtager; lov om kollektiv forvaltning af ophavsret (LOV nr 321/2016 § 2, nr. 9, "
            "Kulturministeriet) EKSKLUDERER udtrykkeligt forbrugere ('og som ikke handler som forbruger')."
        ),
        "red_team_note": "Skarp aktørgrænse i to aktive DK-love: en forbruger er 'bruger' i Erhvervsministeriets betalingslov, men udtrykkeligt IKKE 'bruger' i Kulturministeriets ophavsretsforvaltningslov.",
    },
    "anlæg": {
        "verdict": "REAL_DOMAIN_POLYSEMY",
        "counts_as_real_divergence": "true",
        "legal_diff_summary": (
            "Bekendtgørelse om tredjepartsadgang til kulbrinteanlæg (BEK nr 805/2019 § 3, nr. 1, Klima-, Energi- og Forsyningsministeriet) "
            "afgrænser 'anlæg' til anlæg godkendt efter undergrundslovens §§ 10 eller 17 ekskl. opstrømsrørledningsnet til naturgas; "
            "risikobekendtgørelsen (BEK nr 372/2016 § 4, nr. 5, Miljøministeriet) definerer 'anlæg' som enhver teknisk enhed på en "
            "risikovirksomhed inkl. udstyr, bygninger, rørledninger, banespor, dokker og depoter."
        ),
        "red_team_note": "Phase C DK-kun par (erstatter Phase A's DK↔Grønland-kollision med A20160062130). Ren teknisk-sektoriel polysemi på tværs af 5 aktive DK-ministerier (11 aktive DK-dokumenter).",
    },
    "hændelse": {
        "verdict": "REAL_DOMAIN_POLYSEMY",
        "counts_as_real_divergence": "true",
        "legal_diff_summary": (
            "Energiberedskabsloven (LOV nr 258/2025 § 3, nr. 11, Klima-, Energi- og Forsyningsministeriet) definerer 'hændelse' som "
            "begivenhed med potentiale til at forstyrre væsentlige tjenester eller datasikkerhed; komitéloven (LBK nr 1268/2024 § 2, nr. 17, "
            "Sundheds- og Kirkeministeriet) definerer 'hændelse' som enhver uønsket hændelse hos en forsøgsperson i et forskningsprojekt."
        ),
        "red_team_note": "Ren tværsektoriel polysemi på tværs af 6 ministerier i aktive DK-primærlove (LOV/LBK).",
    },
    "risiko": {
        "verdict": "PARTIAL_OR_CITATION_SENSITIVE",
        "counts_as_real_divergence": "false",
        "legal_diff_summary": (
            "Radioudstyrsloven (LBK nr 958/2022 § 2, stk. 1, nr. 19, Forsknings-, Uddannelses- og Digitaliseringsministeriet) definerer "
            "'risiko' som kombinationen af sandsynligheden for fare/skade og sværhedsgrad; NIS 2-loven (LOV nr 434/2025 § 3, nr. 27, "
            "Ministeriet for Samfundssikkerhed og Beredskab) definerer 'risiko' som potentialet for tab/forstyrrelse som kombination af størrelse og sandsynlighed."
        ),
        "red_team_note": "RED-TEAM FALSIFICATION CATCH: Lav Jaccard (0,05) skyldes synonym-variation ('skade/sværhedsgrad' vs. 'tab/forstyrrelse/størrelse') over samme sandsynlighed×konsekvens-kerne. Tælles IKKE som ægte substansdivergens.",
    },
    "distributør": {
        "verdict": "REAL_OVERLAPPING_BOUNDARY",
        "counts_as_real_divergence": "true",
        "legal_diff_summary": (
            "Radioudstyrsloven (LBK nr 958/2022 § 2, stk. 1, nr. 5, Forsknings-, Uddannelses- og Digitaliseringsministeriet) omfatter "
            "enhver i forsyningskæden ud over fabrikant/importør, inkl. detailhandel til forbrugere; e-cigaretloven (LBK nr 1166/2024 § 2, nr. 8, "
            "Sundheds- og Kirkeministeriet) EKSKLUDERER udtrykkeligt salg til forbrugerne ('med undtagelse af salg til forbrugerne')."
        ),
        "red_team_note": "Skarp forsyningskæde-grænse i to aktive DK-love: en detailforhandler er 'distributør' i ét ministeriums lov, men udtrykkeligt IKKE 'distributør' i et andet ministeriums lov.",
    },
    "kriseramt virksomhed": {
        "verdict": "PARTIAL_OR_CITATION_SENSITIVE",
        "counts_as_real_divergence": "false",
        "legal_diff_summary": (
            "BEK nr 347/2022 (§ 2, nr. 6, Klima-, Energi- og Forsyningsministeriet) henviser til EU's gældende retningslinjer for "
            "statsstøtte til redning og omstrukturering; BEK nr 862/2026 (§ 2, nr. 3, Ministeriet for Natur og Dyrevelfærd, i kraft 8. okt. 2026) "
            "udskriver GBER-kriterierne (over halvdelen af tegnet kapital tabt, konkurs, gældsandel > 7,5 m.v.) direkte i bekendtgørelsen."
        ),
        "red_team_note": "RED-TEAM CITATION-FORWARDING ASYMMETRI (begge aktive DK-BEK'er; Phase A's fremtidsdaterede 2027-BEK B20260104405 er bortfiltreret i Phase C). Begge stammer fra EU-statsstøtteret, så tilfældet tælles konservativt IKKE som substansdivergens.",
    },
    "erhvervsdrivende": {
        "verdict": "REAL_OVERLAPPING_BOUNDARY",
        "counts_as_real_divergence": "true",
        "legal_diff_summary": (
            "Gruppesøgsmålsloven (LOV nr 406/2023 § 2, nr. 2, Erhvervsministeriet) definerer 'erhvervsdrivende' generelt som enhver "
            "privat/offentligt ejet fysisk eller juridisk person, der handler som led i erhverv/profession; produktansvarsloven 2026 "
            "(LOV nr 1202/2026 § 3, nr. 15, Justitsministeriet) indsnævrer 'erhvervsdrivende' til en lukket 6-punkts liste "
            "(fabrikant, relateret tjenesteudbyder, bemyndiget repræsentant, importør, distributionstjeneste, distributør)."
        ),
        "red_team_note": "Skarp forskel i aktive DK-primærlove (LOV): en servicevirksomhed uden for de 6 produktkæde-roller er 'erhvervsdrivende' under Erhvervsministeriet men ikke under Justitsministeriets 2026-produktansvarslov.",
    },
    "markedsføring": {
        "verdict": "REAL_OVERLAPPING_BOUNDARY",
        "counts_as_real_divergence": "true",
        "legal_diff_summary": (
            "FAIF-loven (LBK nr 468/2026 § 3, stk. 1, nr. 31, Erhvervsministeriet) definerer 'markedsføring' som udbydelse/placering "
            "af alternative investeringsfondsandele til EU-investorer; lov om miljø og genteknologi (LBK nr 9/2017 § 9, stk. 7, "
            "Ministeriet for Fødevarer, Landbrug og Fiskeri) definerer det som enhver stillen til rådighed for tredjemand (med særlig undtagelse for udsætning efter §§ 7-8)."
        ),
        "red_team_note": "Fødevareministeriets § 9, stk. 7 er 'syntactically_unqualified' i selve sætningen (kontekstuelt afgrænset til kapitlet); markedsføringsbegrebet varierer skarpt mellem finans-, forbruger- og miljøret.",
    },
    "skib": {
        "verdict": "REAL_OVERLAPPING_BOUNDARY",
        "counts_as_real_divergence": "true",
        "legal_diff_summary": (
            "Søloven (LBK nr 776/2025 § 191, stk. 3, Erhvervsministeriet) afgrænser 'skib' i olieansvarskapitlet (Kapitel 10) snævert "
            "til flydende indretninger konstrueret til transport af olie i bulk som last; toldbehandlingsbekendtgørelsen "
            "(BEK nr 593/2026 § 37, stk. 2, Skatte- og Vækstministeriet) omfatter 'skibe, både og søfartøjer af enhver art, med undtagelse af søluftfartøjer'."
        ),
        "red_team_note": "Phase C DK-kun par (erstatter Phase A's DK↔Grønland-kollision med A20170153430). Søloven § 191 er kapitel-lokal ('i dette kapitel'), men viser at samme fysiske fartøj er 'skib' i toldretten og ikke-skib i sølovens kap. 10.",
    },
    "koncern": {
        "verdict": "REAL_OVERLAPPING_BOUNDARY",
        "counts_as_real_divergence": "true",
        "legal_diff_summary": (
            "Bekendtgørelse om videodelingsplatformstjenester (BEK nr 1158/2020 § 5, stk. 5, Kulturministeriet) definerer 'koncern' "
            "bredt som en modervirksomhed, datterselskaber og alle andre virksomheder med økonomiske, retlige og organisatoriske forbindelser; "
            "minimumsbeskatningsloven (LBK nr 1089/2025 § 4, nr. 3, Skatte- og Vækstministeriet) knytter 'koncern' til konsolideringspligt "
            "efter regnskabsstandarder samt selvstændige enheder med faste driftssteder."
        ),
        "red_team_note": "Skarp selskabs-/skatteretlig grænse i aktiv DK-ret: én juridisk enhed med et fast driftssted er en 'koncern' i minimumsbeskatningsloven, mens videodelingsbekendtgørelsen bygger på økonomisk-organisatoriske forbindelser uden regnskabskonsolidering.",
    },
    "importør": {
        "verdict": "REAL_OVERLAPPING_BOUNDARY",
        "counts_as_real_divergence": "true",
        "legal_diff_summary": (
            "Radioudstyrsloven (LBK nr 958/2022 § 2, stk. 1, nr. 13, Forsknings-, Uddannelses- og Digitaliseringsministeriet) kræver "
            "etablering i EU og omsætning fra tredjeland; e-cigaretloven (LBK nr 1166/2024 § 2, nr. 7, Sundheds- og Kirkeministeriet) "
            "knytter 'importør' til ejerskab eller rådighedsret over varer ført ind på EU's område uden EU-etableringskrav."
        ),
        "red_team_note": "Væsentlig juridisk ansvarsforskel i to aktive DK-love på samme forsyningskæde-aktør (EU-etableringskrav + omsætning vs. rådighedsret ved indførsel).",
    },
    "enhed": {
        "verdict": "REAL_DOMAIN_POLYSEMY",
        "counts_as_real_divergence": "true",
        "legal_diff_summary": (
            "Bekendtgørelse om nitratholdige gødningsstoffer (BEK nr 328/1983 § 2, stk. 3, Miljøministeriet) definerer 'enhed' fysisk "
            "som en oplagret mængde gødningsstof afgrænset af brandsikre BS-60 vægge eller 2,50 m fri passage; NIS 2-loven "
            "(LOV nr 434/2025 § 3, nr. 9, Ministeriet for Samfundssikkerhed og Beredskab) definerer 'enhed' retligt som enhver fysisk "
            "eller juridisk person med egne rettigheder og forpligtelser."
        ),
        "red_team_note": "Ren tværsektoriel polysemi på tværs af 5 aktive DK-ministerier (Side A er præ-2008 HTML-fallback, verificeret verbatim uden overskriftsstøj).",
    },
    "certifikat": {
        "verdict": "REAL_DOMAIN_POLYSEMY",
        "counts_as_real_divergence": "true",
        "legal_diff_summary": (
            "Bekendtgørelse om eksport af fødevarer og fødevarekontaktmaterialer (BEK nr 1433/2022 § 2, nr. 11, Ministeriet for "
            "Fødevarer, Landbrug og Fiskeri) definerer 'certifikat' som en officiel Fødevarestyrelses-myndighedserklæring ved eksport; "
            "bekendtgørelse om invasive arter (BEK nr 1285/2018 § 2, stk. 3, Ministeriet for Natur og Dyrevelfærd) definerer det som "
            "dokumentation for Miljøstyrelsens tilladelse til arter på EU-listen."
        ),
        "red_team_note": "Phase C DK-kun par (erstatter Phase A's DK↔Grønland-kollision med B20230163805). Sektorbestemt dokumentterm på tværs af 4 aktive DK-ministerier (7 aktive DK-dokumenter).",
    },
    "smv": {
        "verdict": "PARTIAL_OR_CITATION_SENSITIVE",
        "counts_as_real_divergence": "false",
        "legal_diff_summary": (
            "Patentvoucherbekendtgørelsen (BEK nr 2007/2021 § 2, nr. 1, Erhvervsministeriet) udskriver tærsklerne direkte (dansk CVR-nr., "
            "≤ 249 fuldtidsansatte, ≤ 50 mio. EUR omsætning eller ≤ 43 mio. EUR balance); BEK nr 1006/2016 (§ 3, nr. 8, Ministeriet for "
            "Fødevarer, Landbrug og Fiskeri) henviser til Kommissionens henstilling af 6. maj 2003 om mikrovirksomheder, små og mellemstore virksomheder."
        ),
        "red_team_note": "RED-TEAM CITATION-FORWARDING ASYMMETRI: Begge stammer fra EU's SMV-henstilling 2003/361/EF (Side A tilføjer dansk CVR-krav og udelader koncern-ejerskabsreglen, mens Side B henviser til 2003-henstillingen uden 'nr. 361/2003'). Tælles konservativt IKKE som ægte substansdivergens.",
    },
    "projekt": {
        "verdict": "REAL_DOMAIN_POLYSEMY",
        "counts_as_real_divergence": "true",
        "legal_diff_summary": (
            "TEN-T-bekendtgørelsen (BEK nr 975/2023 § 2, nr. 3, By-, Land- og Transportministeriet) definerer 'projekt' som et forslag "
            "til opførelse, tilpasning eller ændring af transportinfrastruktur, der kræver godkendelsesafgørelse; erhvervstilskudsbekendtgørelsen "
            "(BEK nr 213/2026 § 3, nr. 8, Klima-, Energi- og Forsyningsministeriet) definerer 'projekt' som en teknisk foranstaltning "
            "der giver energibesparelse eller CO2-reduktion i én p-enhed."
        ),
        "red_team_note": "Sektorbestemt polysemi i to aktive DK-bekendtgørelser ('I denne bekendtgørelse') på tværs af 4 aktive DK-ministerier (7 dokumenter).",
    },
    "husstand": {
        "verdict": "REAL_OVERLAPPING_BOUNDARY",
        "counts_as_real_divergence": "true",
        "legal_diff_summary": (
            "Kompensationsbekendtgørelsen for Københavns Lufthavn Station (BEK nr 1629/2024 § 2, nr. 4, By-, Land- og Transportministeriet) "
            "definerer 'husstand' rent bopælsbaseret ('Samtlige beboere på en bopæl uanset relationerne mellem disse'); bekendtgørelse om "
            "statens overtagelse af indefrosne energiregninger (BEK nr 1748/2023 § 2, nr. 5, Erhvervsministeriet) inkluderer desuden en "
            "ejer-, andels- eller lejeboligforening uden CVR-nummer med direkte energi-/varmekundeforhold."
        ),
        "red_team_note": "Ægte juridisk grænseforskel, men afgrænset kontekst: alle 14 dokumenter i 'husstand'-klyngen er 2022–2023 energikrise-/varmecheck-ordninger eller enkeltsags-kompensationsbekendtgørelser for infrastruktur/støj (ingen almene velfærdslove som boligstøtteloven eller aktiv socialpolitik optræder i klyngen).",
    },
    "nærtstående": {
        "verdict": "REAL_OVERLAPPING_BOUNDARY",
        "counts_as_real_divergence": "true",
        "legal_diff_summary": (
            "Konkursloven (LBK nr 1162/2024 § 2, Justitsministeriet) inkluderer søskende, selskaber med væsentlig kapitalinteresse samt "
            "den åbne standard 'andre personer, der har stået hinanden særlig nær'; bekendtgørelse om vandselskabers markedsmæssighed "
            "(BEK nr 791/2024 § 7, stk. 4, Klima-, Energi- og Forsyningsministeriet) ekskluderer søskende og selskaber, men inkluderer "
            "eksplicit samlevere, bedsteforældre, børnebørn og dødsboer."
        ),
        "red_team_note": "Klassisk eksempel på 'samme ord, forskellig personkreds' (4 aktive DK-dokumenter, så tælles IKKE med i højfrekvent ≥ 5-dok.-tærsklen). BEK nr 791/2024 § 7, stk. 4 er syntaktisk ukvalificeret, men kontekstuelt knyttet til § 7, stk. 3 / Kapitel 5.",
    },
    "forbruger": {
        "verdict": "REAL_OVERLAPPING_BOUNDARY",
        "counts_as_real_divergence": "true",
        "legal_diff_summary": (
            "Kreditaftaleloven (Bekendtgørelse af lov om kreditaftaler, LBK nr 817/2019 § 4, nr. 1, Justitsministeriet) definerer "
            "'forbruger' som en fysisk person, der 'hovedsagelig' handler uden for sit erhverv; gasforsyningsloven (LBK nr 1286/2025 "
            "§ 6, nr. 8, Klima-, Energi- og Forsyningsministeriet) definerer 'forbruger' som 'Kunde, som køber gas til eget forbrug' "
            "(mens Erhvervsministeriets LOV nr 740/2020 kræver 'fysisk person, der ikke handler som et led i sit erhverv')."
        ),
        "red_team_note": "Tredobbelt grænsedragning i aktive DK-primærlove (LOV/LBK): 'hovedsagelig uden for erhverv' (Kreditaftaleloven) vs. 'ikke som led i erhverv' (LOV nr 740/2020) vs. 'kunde til eget forbrug' (Gasforsyningsloven). (Lovtitel rettet fra Phase A i Phase C.)",
    },
    "produkt": {
        "verdict": "REAL_OVERLAPPING_BOUNDARY",
        "counts_as_real_divergence": "true",
        "legal_diff_summary": (
            "Designloven (LBK nr 89/2019 § 2, nr. 2, Erhvervsministeriet) EKSKLUDERER udtrykkeligt edb-programmer ('men ikke edb-programmer'); "
            "produktansvarsloven 2026 (LOV nr 1202/2026 § 3, nr. 1, Justitsministeriet, i kraft 9. dec. 2026) INKLUDERER udtrykkeligt "
            "software, digitale produktionsfiler og elektricitet."
        ),
        "red_team_note": "Direkte ja/nej-kontrast om software i to aktive DK-primærlove (begge ren Lex Dania XML). I Phase C er den aktive DK-klynge nøjagtig 5 dokumenter efter bortfiltrering af 4 Grønlands-BEK'er samt den ved § 18, stk. 2 ophævede 2007-produktansvarslov (A20070026129, som dog fortsat gælder overgangsvis for produkter bragt i omsætning før 9. dec. 2026 jf. § 18, stk. 3).",
    },
    "ejendom": {
        "verdict": "REAL_OVERLAPPING_BOUNDARY",
        "counts_as_real_divergence": "true",
        "legal_diff_summary": (
            "Lejeloven (LOV nr 341/2022 § 8, Social- og Boligministeriet) definerer 'ejendom' tinglysnings-/matrikelretligt "
            "(matrikelnummer, ejerlejlighed, bygning på lejet grund); BEK nr 523/2025 (§ 3, nr. 2, Ministeriet for Fødevarer, Landbrug "
            "og Fiskeri) definerer 'ejendom' veterinært som en geografisk beliggenhed med besætninger identificeret ved et CHR-nummer."
        ),
        "red_team_note": "Tværministeriel grunddatakonflikt i aktiv DK-ret (7 aktive DK-dokumenter): én matrikel/ejerlejlighed i BBR/Tingbogen svarer ikke 1:1 til et CHR-nummer i landbrugsregistre.",
    },
}

# Explicit active DK-only pair overrides for the 5 extra citizen/consumer/property terms (items 21-25)
EXTRA_PAIR_SPECS: list[tuple[str, str, str]] = [
    ("husstand", "B20240162905", "B20230174805"),
    ("nærtstående", "A20240116229", "B20240079105"),
    ("forbruger", "A20190081729", "A20250128629"),
    ("produkt", "A20190008929", "A20260120230"),
    ("ejendom", "A20220034130", "B20250052305"),
]


def find_entry(atlas_terms: dict, term: str, accn: str) -> dict:
    for e in atlas_terms[term]["entries"]:
        if e["accn"] == accn:
            return e
    raise KeyError(f"Missing {term} / {accn} in atlas.json")


def assert_active_dk_entry(atlas_terms: dict, term: str, accn: str, site: str) -> None:
    matches = [
        e for e in atlas_terms[term]["entries"]
        if e["accn"] == accn and e["site"] == site
    ]
    assert matches, f"Missing entry {term} / {accn} / {site} in atlas.json"
    e = matches[0]
    assert e.get("realm") == "DK", f"Non-DK realm on {term}/{accn}: {e.get('realm')}"
    assert not e.get("is_dormant_chapter", False), f"Dormant chapter on {term}/{accn}"
    assert not e.get("is_future_dated", False), f"Future-dated act on {term}/{accn}"
    assert not e.get("is_temporary_crisis_scheme", False), f"Temporary COVID scheme on {term}/{accn}"
    assert not e.get("is_repealed_in_snapshot", False), f"Repealed-in-snapshot act on {term}/{accn}"
    assert not e.get("is_superseded_edition", False), f"Superseded edition on {term}/{accn}"


def main() -> int:
    summary = json.loads((RESULTS_V2_DIR / "definitions_summary_stats.json").read_text(encoding="utf-8"))
    atlas = json.loads(DEFAULT_ATLAS_PATH.read_text(encoding="utf-8"))
    man = json.loads(MANIFEST_PATH.read_text(encoding="utf-8"))
    title_by_accn = {f["accn"]: f.get("title", "") for f in man["files"]}

    items = []

    # 1..20: Exact deterministic Top-20 active DK-only conceptual terms from summary_stats.json
    for idx, cl in enumerate(summary["top_50_fragmented_terms"][:20], 1):
        term = cl["normalized_term"]
        pair = cl.get("most_divergent_primary_statute_pair") or cl.get("most_divergent_pair")
        assert pair is not None, f"No pair for {term}"
        assert_active_dk_entry(atlas["terms"], term, pair["a"]["accn"], pair["a"]["site"])
        assert_active_dk_entry(atlas["terms"], term, pair["b"]["accn"], pair["b"]["site"])
        lbl = HAND_LABELS[term]
        items.append({
            "id": idx,
            "selection_stratum": "top20_deterministic_rank",
            "normalized_term": term,
            "fragmentation_index": cl["fragmentation_index"],
            "substantive_doc_count": cl["substantive_doc_count"],
            "substantive_ressort_count": cl["substantive_ressort_count"],
            "low_overlap_pair_count": cl["low_overlap_pair_count"],
            "mean_cross_ressort_jaccard": cl["mean_cross_ressort_jaccard"],
            "pair_jaccard": pair["jaccard"],
            "pair_containment": pair["containment"],
            "pair_shared_tokens": pair["shared_tokens"],
            "pair_union_tokens": pair["union_tokens"],
            "pair_length_delta_chars": pair["length_delta_chars"],
            "review_status": "kræver juridisk review",
            "hand_verdict": lbl["verdict"],
            "counts_as_real_divergence": lbl["counts_as_real_divergence"] == "true",
            "legal_diff_summary": lbl["legal_diff_summary"],
            "red_team_note": lbl["red_team_note"],
            "a": pair["a"],
            "b": pair["b"],
        })

    # 21..25: 5 headline citizen/consumer/property/SME terms (all verified active DK-only)
    for offset, (term, accn_a, accn_b) in enumerate(EXTRA_PAIR_SPECS, 21):
        t_obj = atlas["terms"][term]
        ea = find_entry(atlas["terms"], term, accn_a)
        eb = find_entry(atlas["terms"], term, accn_b)
        assert_active_dk_entry(atlas["terms"], term, ea["accn"], ea["site"])
        assert_active_dk_entry(atlas["terms"], term, eb["accn"], eb["site"])
        ta = content_tokens(ea["definition_text"])
        tb = content_tokens(eb["definition_text"])
        jacc, cont, inter, union = jaccard_and_containment(ta, tb)
        lbl = HAND_LABELS[term]

        def fmt_side(e: dict) -> dict:
            return {
                "accn": e["accn"],
                "short_name": e["short_name"],
                "title": title_by_accn.get(e["accn"], ""),
                "document_type": e["document_type"],
                "realm": e.get("realm", "DK"),
                "ressort_canonical": e["ressort_canonical"],
                "ressort_raw": e["ressort_raw"],
                "site": e["site"],
                "eli_url": e["eli_url"],
                "raw_term": e["raw_term"],
                "scope_kind": e["scope_kind"],
                "definition_text": e["definition_text"],
            }

        items.append({
            "id": offset,
            "selection_stratum": "headline_citizen_welfare_property",
            "normalized_term": term,
            "fragmentation_index": t_obj["fragmentation_index"],
            "substantive_doc_count": t_obj["substantive_doc_count"],
            "substantive_ressort_count": t_obj["substantive_ressort_count"],
            "low_overlap_pair_count": t_obj["low_overlap_pair_count"],
            "mean_cross_ressort_jaccard": t_obj["mean_cross_ressort_jaccard"],
            "pair_jaccard": round(jacc, 4),
            "pair_containment": round(cont, 4),
            "pair_shared_tokens": inter,
            "pair_union_tokens": union,
            "pair_length_delta_chars": abs(len(ea["definition_text"]) - len(eb["definition_text"])),
            "review_status": "kræver juridisk review",
            "hand_verdict": lbl["verdict"],
            "counts_as_real_divergence": lbl["counts_as_real_divergence"] == "true",
            "legal_diff_summary": lbl["legal_diff_summary"],
            "red_team_note": lbl["red_team_note"],
            "a": fmt_side(ea),
            "b": fmt_side(eb),
        })

    strict_boundary_ge5 = sum(
        1 for x in items
        if x["counts_as_real_divergence"]
        and x["substantive_doc_count"] >= 5
        and x["hand_verdict"] == "REAL_OVERLAPPING_BOUNDARY"
    )
    high_freq_real = sum(
        1 for x in items if x["counts_as_real_divergence"] and x["substantive_doc_count"] >= 5
    )

    out = {
        "schema_version": "track10_hand_check_25_v2.0_integrated",
        "realm_filter": "DK_ONLY_ACTIVE_DEDUP_TRACK8",
        "total_items": len(items),
        "verdict_counts": {
            "REAL_OVERLAPPING_BOUNDARY": sum(1 for x in items if x["hand_verdict"] == "REAL_OVERLAPPING_BOUNDARY"),
            "REAL_DOMAIN_POLYSEMY": sum(1 for x in items if x["hand_verdict"] == "REAL_DOMAIN_POLYSEMY"),
            "PARTIAL_OR_CITATION_SENSITIVE": sum(1 for x in items if x["hand_verdict"] == "PARTIAL_OR_CITATION_SENSITIVE"),
            "PARSER_ARTIFACT": sum(1 for x in items if x["hand_verdict"] == "PARSER_ARTIFACT"),
        },
        "total_real_divergent_terms": sum(1 for x in items if x["counts_as_real_divergence"]),
        "high_freq_ge5docs_real_divergent_terms": high_freq_real,
        "strict_boundary_ge5docs_real_divergent_terms": strict_boundary_ge5,
        "fast_falsifier_kill_threshold": 5,
        "fast_falsifier_verdict": "PASS" if high_freq_real >= 5 and strict_boundary_ge5 >= 5 else "KILL",
        "items": items,
    }

    out_path = RESULTS_V2_DIR / "definitions_hand_check_25.json"
    out_path.write_text(json.dumps(out, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    print(f"Wrote {out_path}")
    print("Verdict counts:", out["verdict_counts"])
    print("Total real divergent terms:", out["total_real_divergent_terms"], "/ 25")
    print("High-freq (>=5 docs) real divergent terms:", out["high_freq_ge5docs_real_divergent_terms"], "/ 25")
    print("Strict boundary (>=5 docs) real divergent terms:", out["strict_boundary_ge5docs_real_divergent_terms"], "/ 25")
    print("Fast falsifier verdict:", out["fast_falsifier_verdict"])
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
