# Spot-Check Report — High-Confidence Formal Verification Findings

All entries below are **Lean 4 kernel-verified** (`decide +kernel`, sorted BST completeness theorem) on official Retsinformation.dk Lex Dania XML. Every entry links directly to the official statute on `retsinformation.dk` for independent manual verification.

- Total fault rows in CSV: **2,097**
- High-confidence modern XML non-range rows: **1,692**

## 1. Internal References to Non-Existent Paragraphs (`missing_para`) (550 total, showing up to 20)

1. **ATP-loven** ([`A20260097629`](https://www.retsinformation.dk/eli/lta/2026/976)) at **§ 27 g, stk. 1** cites **ATP-loven** ([`A20260097629`](https://www.retsinformation.dk/eli/lta/2026/976)) **`§ 345, stk. 12`**
   - **Target state (BST):** § 345 ABSENT from law (total §=135; nearby: )
   - **Verbatim excerpt:** `Reaktioner givet i henhold til denne lovs § 27, stk. 2, jf. § 345, stk. 12, nr. 4, i lov om finansiel virksomhed, eller af Finanstilsynet efter de`
2. **Pensionsloven** ([`A20260097029`](https://www.retsinformation.dk/eli/lta/2026/970)) at **§ 32 a, stk. 3** cites **Pensionsloven** ([`A20260097029`](https://www.retsinformation.dk/eli/lta/2026/970)) **`§ 27 a`**
   - **Target state (BST):** § 27 a ABSENT from law (total §=169; nearby: § 25, § 26, § 26 a, § 26 b, § 26 c, § 26 d)
   - **Verbatim excerpt:** `rsstøtte til erhvervsfiskere. 3) Hjælp efter §§ 27 a og 27 b og efterlevelseshjælp efter § 85 a i lov om aktiv socialpolitik.`
3. **Pensionsloven** ([`A20260097029`](https://www.retsinformation.dk/eli/lta/2026/970)) at **§ 32 a, stk. 3** cites **Pensionsloven** ([`A20260097029`](https://www.retsinformation.dk/eli/lta/2026/970)) **`§ 27 b`**
   - **Target state (BST):** § 27 b ABSENT from law (total §=169; nearby: § 25, § 26, § 26 a, § 26 b, § 26 c, § 26 d)
   - **Verbatim excerpt:** `rsstøtte til erhvervsfiskere. 3) Hjælp efter §§ 27 a og 27 b og efterlevelseshjælp efter § 85 a i lov om aktiv socialpolitik.`
4. **Jordforureningsloven** ([`A20260096429`](https://www.retsinformation.dk/eli/lta/2026/964)) at **§ 94, stk. 4** cites **Jordforureningsloven** ([`A20260096429`](https://www.retsinformation.dk/eli/lta/2026/964)) **`§ 90`**
   - **Target state (BST):** § 90 ABSENT from law (total §=125; nearby: § 88, § 89)
   - **Verbatim excerpt:** `83 a, stk. 4-6, som affattet ved denne lovs § 90, nr. 6, hvis pantet er stiftet efter den 1. januar 2000.`
5. **Udlændingeloven** ([`A20260095329`](https://www.retsinformation.dk/eli/lta/2026/953)) at **§ 62 x, stk. 2** cites **Udlændingeloven** ([`A20260095329`](https://www.retsinformation.dk/eli/lta/2026/953)) **`§ 91`**
   - **Target state (BST):** § 91 ABSENT from law (total §=270; nearby: )
   - **Verbatim excerpt:** `, § 32, stk. 1, nr. 1-3 og 5-8, og stk. 2-5, §§ 33, 34, 37, 40, 91, 92, 94, 95, 99, 107-109, 125-129 og 139, § 140, stk. 1, nr. 1 og 2, og stk. 2 og 4, § 141, stk. 1, § 142, stk. 1`
6. **Udlændingeloven** ([`A20260095329`](https://www.retsinformation.dk/eli/lta/2026/953)) at **§ 62 x, stk. 2** cites **Udlændingeloven** ([`A20260095329`](https://www.retsinformation.dk/eli/lta/2026/953)) **`§ 92`**
   - **Target state (BST):** § 92 ABSENT from law (total §=270; nearby: )
   - **Verbatim excerpt:** `, § 32, stk. 1, nr. 1-3 og 5-8, og stk. 2-5, §§ 33, 34, 37, 40, 91, 92, 94, 95, 99, 107-109, 125-129 og 139, § 140, stk. 1, nr. 1 og 2, og stk. 2 og 4, § 141, stk. 1, § 142, stk. 1`
7. **Gammelførtidspensionloven** ([`A20260089729`](https://www.retsinformation.dk/eli/lta/2026/897)) at **§ 45, stk. 7** cites **Gammelførtidspensionloven** ([`A20260089729`](https://www.retsinformation.dk/eli/lta/2026/897)) **`§ 107`**
   - **Target state (BST):** § 107 ABSENT from law (total §=96; nearby: )
   - **Verbatim excerpt:** `hjem eller har ophold i et bofællesskab, jf. § 107, stk. 1 i lov om social service, 3) udbetaling af pension til pe`
8. **Gammelførtidspensionloven** ([`A20260089729`](https://www.retsinformation.dk/eli/lta/2026/897)) at **§ 25, stk. 3** cites **Gammelførtidspensionloven** ([`A20260089729`](https://www.retsinformation.dk/eli/lta/2026/897)) **`§ 27 a`**
   - **Target state (BST):** § 27 a ABSENT from law (total §=96; nearby: § 25, § 26, § 27, § 28, § 28 a, § 29)
   - **Verbatim excerpt:** `af pension, jf. § 30, stk. 1. 6) Hjælp efter §§ 27 a og 27 b og efterlevelseshjælp efter § 85 a i lov om aktiv socialpolitik.`
9. **Folketingsvalgloven** ([`A20260080529`](https://www.retsinformation.dk/eli/lta/2026/805)) at **§ 119 e, stk. 8** cites **Folketingsvalgloven** ([`A20260080529`](https://www.retsinformation.dk/eli/lta/2026/805)) **`§ 6 a, stk. 1`**
   - **Target state (BST):** § 6 a ABSENT from law (total §=158; nearby: § 4, § 5, § 6, § 7, § 8)
   - **Verbatim excerpt:** `ke, i det omfang der udbetales vederlag, jf. § 6 a, stk. 1 og 2, eller eftervederlag, jf. § 6 c i lov om vederlag og pension m.v`
10. **Folketingsvalgloven** ([`A20260080529`](https://www.retsinformation.dk/eli/lta/2026/805)) at **§ 119 e, stk. 8** cites **Folketingsvalgloven** ([`A20260080529`](https://www.retsinformation.dk/eli/lta/2026/805)) **`§ 6 a, stk. 2`**
   - **Target state (BST):** § 6 a ABSENT from law (total §=158; nearby: § 4, § 5, § 6, § 7, § 8)
   - **Verbatim excerpt:** `ke, i det omfang der udbetales vederlag, jf. § 6 a, stk. 1 og 2, eller eftervederlag, jf. § 6 c i lov om vederlag og pension m.v`
11. **LOV nr 804 af 24/09/2026** ([`A20260080430`](https://www.retsinformation.dk/eli/lta/2026/804)) at **§ 10, stk. 2** cites **LOV nr 804 af 24/09/2026** ([`A20260080430`](https://www.retsinformation.dk/eli/lta/2026/804)) **`§ 72`**
   - **Target state (BST):** § 72 ABSENT from law (total §=20; nearby: )
   - **Verbatim excerpt:** `af denne lov, for så vidt angår følgende: 1) § 72 om Arbejdstilsynets opgaver og indsamling, behandling, samkøring`
12. **LOV nr 804 af 24/09/2026** ([`A20260080430`](https://www.retsinformation.dk/eli/lta/2026/804)) at **§ 10, stk. 2** cites **LOV nr 804 af 24/09/2026** ([`A20260080430`](https://www.retsinformation.dk/eli/lta/2026/804)) **`§ 79`**
   - **Target state (BST):** § 79 ABSENT from law (total §=20; nearby: )
   - **Verbatim excerpt:** `amkøring og videregivelse af oplysninger. 2) § 79 om myndigheders og personers tavshedspligt, herunder Arbejdstils`
13. **Aktivloven** ([`A20260079329`](https://www.retsinformation.dk/eli/lta/2026/793)) at **§ 117 a** cites **Aktivloven** ([`A20260079329`](https://www.retsinformation.dk/eli/lta/2026/793)) **`§ 87`**
   - **Target state (BST):** § 87 ABSENT from law (total §=176; nearby: § 85, § 85 a, § 86, § 88, § 89)
   - **Verbatim excerpt:** `tter forslag for Folketinget til revision af §§ 86 og 87 inden udgangen af folketingsåret 1998-99.`
14. **Aktivloven** ([`A20260079329`](https://www.retsinformation.dk/eli/lta/2026/793)) at **§ 111** cites **Aktivloven** ([`A20260079329`](https://www.retsinformation.dk/eli/lta/2026/793)) **`§ 51, stk. 2`**
   - **Target state (BST):** § 51 ABSENT from law (total §=176; nearby: )
   - **Verbatim excerpt:** `alministeren tidspunktet for ikrafttræden af § 16, stk. 2, nr. 2 og 3, § 51, stk. 2, samt §§ 60-62 og 70.`
15. **Arbejdsskadesikringsloven** ([`A20260066729`](https://www.retsinformation.dk/eli/lta/2026/667)) at **§ 71, stk. 2** cites **Arbejdsskadesikringsloven** ([`A20260066729`](https://www.retsinformation.dk/eli/lta/2026/667)) **`§ 345`**
   - **Target state (BST):** § 345 ABSENT from law (total §=152; nearby: )
   - **Verbatim excerpt:** `inden for bestyrelsens kompetenceområde, jf. § 345, stk. 7 i lov om finansiel virksomhed.`
16. **Arbejdsskadesikringsloven** ([`A20260066729`](https://www.retsinformation.dk/eli/lta/2026/667)) at **§ 17 a, stk. 4** cites **Arbejdsskadesikringsloven** ([`A20260066729`](https://www.retsinformation.dk/eli/lta/2026/667)) **`§ 77 a, stk. 3`**
   - **Target state (BST):** § 77 a ABSENT from law (total §=152; nearby: § 75, § 76, § 76 a, § 76 b, § 76 c, § 76 d)
   - **Verbatim excerpt:** `de ret til ledighedsydelse i en periode, jf. § 76, § 77 a, stk. 3 og 4, og § 77 b, stk. 1, jf. dog § 77 b, stk. 2, i lov om aktiv socialpolitik, medføre f`
17. **LBK nr 644 af 03/07/2026** ([`A20260064429`](https://www.retsinformation.dk/eli/lta/2026/644)) at **§ 77, stk. 8** cites **LBK nr 644 af 03/07/2026** ([`A20260064429`](https://www.retsinformation.dk/eli/lta/2026/644)) **`§ 78`**
   - **Target state (BST):** § 78 ABSENT from law (total §=81; nearby: § 76, § 77, § 79, § 80)
   - **Verbatim excerpt:** `. stk. 1-7, reguleres efter denne lovs § 29. § 78. De bekendtgørelser, som er udstedt i medfør af anordning nr. 27`
18. **LBK nr 644 af 03/07/2026** ([`A20260064429`](https://www.retsinformation.dk/eli/lta/2026/644)) at **§ 76, stk. 5** cites **LBK nr 644 af 03/07/2026** ([`A20260064429`](https://www.retsinformation.dk/eli/lta/2026/644)) **`§ 82`**
   - **Target state (BST):** § 82 ABSENT from law (total §=81; nearby: § 80)
   - **Verbatim excerpt:** `32, stk. 1, 2. pkt., og stk. 2, 2. pkt., og § 82 i anordning nr. 991 af 3. oktober 2008 ved tilkendelse og udbeta`
19. **LBK nr 642 af 01/07/2026** ([`A20260064229`](https://www.retsinformation.dk/eli/lta/2026/642)) at **§ 90** cites **LBK nr 642 af 01/07/2026** ([`A20260064229`](https://www.retsinformation.dk/eli/lta/2026/642)) **`§ 83 b`**
   - **Target state (BST):** § 83 b ABSENT from law (total §=223; nearby: § 81, § 82, § 83, § 84, § 85)
   - **Verbatim excerpt:** `r: 1) § 83 om personlig og praktisk hjælp og § 83 b om madservice. 2) § 84, stk. 1, om afløsning og aflastning. 3) §`
20. **LBK nr 642 af 01/07/2026** ([`A20260064229`](https://www.retsinformation.dk/eli/lta/2026/642)) at **§ 90** cites **LBK nr 642 af 01/07/2026** ([`A20260064229`](https://www.retsinformation.dk/eli/lta/2026/642)) **`§ 113 b`**
   - **Target state (BST):** § 113 b ABSENT from law (total §=223; nearby: § 111, § 112, § 113, § 114, § 115)
   - **Verbatim excerpt:** `hjælpemidler. 5) § 113 om forbrugsgoder. 6) § 113 b om midlertidige hjælpemidler og forbrugsgoder. 7) § 114 om bilst`

## 2. Internal References to Explicitly Repealed Subsections (`repealed_stk`) (10 total, showing up to 2)

1. **Boligbyggeriloven** ([`A20110090329`](https://www.retsinformation.dk/eli/lta/2011/903)) at **§ 75, stk. 1** cites **Boligbyggeriloven** ([`A20110090329`](https://www.retsinformation.dk/eli/lta/2011/903)) **`§ 67, stk. 1`**
   - **Target state (BST):** § 67 status=active, maxStk=10, repealedStks=[1, 2, 3, 4, 5, 6, 8, 9]
   - **Verbatim excerpt:** `boerindflydelse i ungdomsboliger som nævnt i § 67, stk. 1.`
2. **Boligbyggeriloven** ([`A20110090329`](https://www.retsinformation.dk/eli/lta/2011/903)) at **§ 67, stk. 7** cites **Boligbyggeriloven** ([`A20110090329`](https://www.retsinformation.dk/eli/lta/2011/903)) **`§ 67, stk. 6`**
   - **Target state (BST):** § 67 status=active, maxStk=10, repealedStks=[1, 2, 3, 4, 5, 6, 8, 9]
   - **Verbatim excerpt:** `te retningslinjer for formen og indholdet af de i stk. 6 nævnte vedtægter. Socialministeren kan endvidere fastsætte almin`

## 3. Internal References to Out-of-Range Subsections (`stk_out_of_range`) (232 total, showing up to 20)

1. **Straffuldbyrdelsesloven** ([`A20260098229`](https://www.retsinformation.dk/eli/lta/2026/982)) at **§ 75 a, stk. 1** cites **Straffuldbyrdelsesloven** ([`A20260098229`](https://www.retsinformation.dk/eli/lta/2026/982)) **`§ 23 a, stk. 5`**
   - **Target state (BST):** § 23 a status=active, maxStk=3, repealedStks=[]
   - **Verbatim excerpt:** `2 eller 4, eller regler udstedt i medfør af § 23 a, stk. 5, skal udsendes straks.`
2. **Udlændingeloven** ([`A20260095329`](https://www.retsinformation.dk/eli/lta/2026/953)) at **§ 62 x, stk. 2** cites **Udlændingeloven** ([`A20260095329`](https://www.retsinformation.dk/eli/lta/2026/953)) **`§ 5, stk. 3`**
   - **Target state (BST):** § 5 status=active, maxStk=2, repealedStks=[]
   - **Verbatim excerpt:** `imødekommes i indkvarteringssystemet, finder § 2, § 5, stk. 3 og 4, § 6, § 8, stk. 1-3, kapitel 3, § 32, stk. 1, nr. 1-3 og 5-8, og stk. 2-5, §§ 33, 34`
3. **Udlændingeloven** ([`A20260095329`](https://www.retsinformation.dk/eli/lta/2026/953)) at **§ 62 x, stk. 2** cites **Udlændingeloven** ([`A20260095329`](https://www.retsinformation.dk/eli/lta/2026/953)) **`§ 5, stk. 4`**
   - **Target state (BST):** § 5 status=active, maxStk=2, repealedStks=[]
   - **Verbatim excerpt:** `imødekommes i indkvarteringssystemet, finder § 2, § 5, stk. 3 og 4, § 6, § 8, stk. 1-3, kapitel 3, § 32, stk. 1, nr. 1-3 og 5-8, og stk. 2-5, §§ 33, 34`
4. **Aktieavancebeskatningsloven** ([`A20260084929`](https://www.retsinformation.dk/eli/lta/2026/849)) at **§ 46, stk. 7** cites **Aktieavancebeskatningsloven** ([`A20260084929`](https://www.retsinformation.dk/eli/lta/2026/849)) **`§ 6, stk. 3`**
   - **Target state (BST):** § 6 status=active, maxStk=1, repealedStks=[]
   - **Verbatim excerpt:** `For personer, for hvem § 6, stk. 3, sidste pkt., stk. 4 eller stk. 7, i lovbekendtgørelse nr. 865 af 22. oktober`
5. **Aktieavancebeskatningsloven** ([`A20260084929`](https://www.retsinformation.dk/eli/lta/2026/849)) at **§ 43, stk. 3** cites **Aktieavancebeskatningsloven** ([`A20260084929`](https://www.retsinformation.dk/eli/lta/2026/849)) **`§ 8, stk. 3`**
   - **Target state (BST):** § 8 status=active, maxStk=1, repealedStks=[]
   - **Verbatim excerpt:** `tab som nævnt i aktieavancebeskatningslovens § 8, stk. 3, jf. § 43, stk. 1, og § 9 A, stk. 3, i lovbekendtgørelse nr. 171 af 6. marts 2009, fra indkomstårene`
6. **Miljøbeskyttelsesloven** ([`A20260084229`](https://www.retsinformation.dk/eli/lta/2026/842)) at **§ 79 b, stk. 1** cites **Miljøbeskyttelsesloven** ([`A20260084229`](https://www.retsinformation.dk/eli/lta/2026/842)) **`§ 17, stk. 14`**
   - **Target state (BST):** § 17 status=active, maxStk=5, repealedStks=[]
   - **Verbatim excerpt:** `disse regler samt regler udstedt i medfør af §§ 7 og 7 a og § 17, stk. 3, 14) indsendelse af dokumentation for overholdelse af krav fastsat i`
7. **LBK nr 808 af 22/09/2026** ([`A20260080829`](https://www.retsinformation.dk/eli/lta/2026/808)) at **§ 104, stk. 2** cites **LBK nr 808 af 22/09/2026** ([`A20260080829`](https://www.retsinformation.dk/eli/lta/2026/808)) **`§ 109, stk. 2`**
   - **Target state (BST):** § 109 status=active, maxStk=1, repealedStks=[]
   - **Verbatim excerpt:** `9, ophæves med den undtagelse, der følger af § 109, stk. 2.`
8. **Folketingsvalgloven** ([`A20260080529`](https://www.retsinformation.dk/eli/lta/2026/805)) at **§ 109, stk. 5** cites **Folketingsvalgloven** ([`A20260080529`](https://www.retsinformation.dk/eli/lta/2026/805)) **`§ 1, stk. 2`**
   - **Target state (BST):** § 1 status=active, maxStk=1, repealedStks=[]
   - **Verbatim excerpt:** `ke, i det omfang der udbetales vederlag, jf. § 1, stk. 1 og 2, eller eftervederlag, jf. § 3, i lov om vederlag og pension m.v.`
9. **LBK nr 705 af 13/08/2026** ([`A20260070529`](https://www.retsinformation.dk/eli/lta/2026/705)) at **§ 9, stk. 5** cites **LBK nr 705 af 13/08/2026** ([`A20260070529`](https://www.retsinformation.dk/eli/lta/2026/705)) **`§ 3, stk. 6`**
   - **Target state (BST):** § 3 status=active, maxStk=4, repealedStks=[]
   - **Verbatim excerpt:** `medlem af en faglig organisation, jf. lovens § 3, stk. 6. Indbringes sagen for Arbejdsretten, finder § 13, stk. 1, anvend`
10. **LBK nr 705 af 13/08/2026** ([`A20260070529`](https://www.retsinformation.dk/eli/lta/2026/705)) at **§ 9, stk. 1** cites **LBK nr 705 af 13/08/2026** ([`A20260070529`](https://www.retsinformation.dk/eli/lta/2026/705)) **`§ 3, stk. 7`**
   - **Target state (BST):** § 3 status=active, maxStk=4, repealedStks=[]
   - **Verbatim excerpt:** `. anførte betingelser er opfyldt, jf. lovens § 3, stk. 7, 10) hvorvidt de anførte betingelser i ferielovens § 3, stk. 3-5`
11. **LBK nr 644 af 03/07/2026** ([`A20260064429`](https://www.retsinformation.dk/eli/lta/2026/644)) at **§ 76, stk. 5** cites **LBK nr 644 af 03/07/2026** ([`A20260064429`](https://www.retsinformation.dk/eli/lta/2026/644)) **`§ 22, stk. 7`**
   - **Target state (BST):** § 22 status=active, maxStk=5, repealedStks=[]
   - **Verbatim excerpt:** `t., og stk. 2, 2. pkt., og § 79 i stedet for § 22, stk. 7, 2. pkt., og stk. 8, § 25, stk. 4, § 32, stk. 1, 2. pkt., og stk. 2, 2. p`
12. **Elforsyningsloven** ([`A20260054429`](https://www.retsinformation.dk/eli/lta/2026/544)) at **§ 72 f, stk. 1** cites **Elforsyningsloven** ([`A20260054429`](https://www.retsinformation.dk/eli/lta/2026/544)) **`§ 6 c, stk. 7`**
   - **Target state (BST):** § 6 c status=active, maxStk=2, repealedStks=[]
   - **Verbatim excerpt:** `aftagenumre, der aftager elektricitet efter § 6 c, stk. 7, eller § 72 e, stk. 5, fastsættes en pris svarende til en udpeget elektricitetsmarkeds`
13. **LBK nr 468 af 26/04/2026** ([`A20260046829`](https://www.retsinformation.dk/eli/lta/2026/468)) at **§ 8, stk. 7** cites **LBK nr 468 af 26/04/2026** ([`A20260046829`](https://www.retsinformation.dk/eli/lta/2026/468)) **`§ 95, stk. 3`**
   - **Target state (BST):** § 95 status=active, maxStk=2, repealedStks=[]
   - **Verbatim excerpt:** `iviteter, der er nævnt i stk. 3 og 4, finder §§ 45-48, § 95, stk. 1-4 og 7, §§ 98 og 106 og regler udstedt i medfør heraf samt kapitel 22-27 i lov om fon`
14. **LBK nr 468 af 26/04/2026** ([`A20260046829`](https://www.retsinformation.dk/eli/lta/2026/468)) at **§ 8, stk. 7** cites **LBK nr 468 af 26/04/2026** ([`A20260046829`](https://www.retsinformation.dk/eli/lta/2026/468)) **`§ 95, stk. 4`**
   - **Target state (BST):** § 95 status=active, maxStk=2, repealedStks=[]
   - **Verbatim excerpt:** `iviteter, der er nævnt i stk. 3 og 4, finder §§ 45-48, § 95, stk. 1-4 og 7, §§ 98 og 106 og regler udstedt i medfør heraf samt kapitel 22-27 i lov om fon`
15. **LBK nr 467 af 26/04/2026** ([`A20260046729`](https://www.retsinformation.dk/eli/lta/2026/467)) at **§ 272, stk. 3** cites **LBK nr 467 af 26/04/2026** ([`A20260046729`](https://www.retsinformation.dk/eli/lta/2026/467)) **`§ 232, stk. 6`**
   - **Target state (BST):** § 232 status=active, maxStk=2, repealedStks=[]
   - **Verbatim excerpt:** `§ 13, stk. 1 og 2, § 42, stk. 1, 43, stk. 1, § 67, stk. 1-4, §§ 78, 88 og 94, § 95, stk. 2, nr. 3 og 4, §§ 104, 120-124, 128 og 129, § 137, stk. 1 og 2, § 145, stk. 2, § 148, § 150`
16. **LBK nr 467 af 26/04/2026** ([`A20260046729`](https://www.retsinformation.dk/eli/lta/2026/467)) at **§ 266, stk. 1** cites **LBK nr 467 af 26/04/2026** ([`A20260046729`](https://www.retsinformation.dk/eli/lta/2026/467)) **`§ 80, stk. 6`**
   - **Target state (BST):** § 80 status=active, maxStk=4, repealedStks=[]
   - **Verbatim excerpt:** `r. 1 og 2, § 79, stk. 1, 1. pkt., og stk. 2, § 80, stk. 1, 3, 4 og 6, § 83, stk. 1 og 2, § 84, 1. og 2. pkt., § 85, stk. 1 og 2, § 87, § 89, stk. 1 og 2, § 90, stk. 1, 1. pkt., og `
17. **Varmeforsyningsloven** ([`A20260046529`](https://www.retsinformation.dk/eli/lta/2026/465)) at **§ 23 l, stk. 8** cites **Varmeforsyningsloven** ([`A20260046529`](https://www.retsinformation.dk/eli/lta/2026/465)) **`§ 35, stk. 5`**
   - **Target state (BST):** § 35 status=active, maxStk=3, repealedStks=[]
   - **Verbatim excerpt:** `synet har godkendt eller fastsat i medfør af § 35, stk. 5, jf. stk. 1 eller stk. 9, 2. pkt., i lov om gasforsyning, og som`
18. **LBK nr 463 af 26/04/2026** ([`A20260046329`](https://www.retsinformation.dk/eli/lta/2026/463)) at **§ 54** cites **LBK nr 463 af 26/04/2026** ([`A20260046329`](https://www.retsinformation.dk/eli/lta/2026/463)) **`§ 50, stk. 3`**
   - **Target state (BST):** § 50 status=active, maxStk=2, repealedStks=[]
   - **Verbatim excerpt:** `vervågning af volumengrænsen fastsat i enten § 50, stk. 3, eller § 51, stk. 3.`
19. **LBK nr 461 af 26/04/2026** ([`A20260046129`](https://www.retsinformation.dk/eli/lta/2026/461)) at **§ 9, stk. 1** cites **LBK nr 461 af 26/04/2026** ([`A20260046129`](https://www.retsinformation.dk/eli/lta/2026/461)) **`§ 13, stk. 2`**
   - **Target state (BST):** § 13 status=active, maxStk=1, repealedStks=[]
   - **Verbatim excerpt:** `iel virksomhed. 4) Fondsmæglerselskaber, jf. § 13, stk. 2, jf. stk. 1, i lov om fondsmæglerselskaber og investeringsservic`
20. **LBK nr 461 af 26/04/2026** ([`A20260046129`](https://www.retsinformation.dk/eli/lta/2026/461)) at **§ 312, stk. 1** cites **LBK nr 461 af 26/04/2026** ([`A20260046129`](https://www.retsinformation.dk/eli/lta/2026/461)) **`§ 164, stk. 4`**
   - **Target state (BST):** § 164 status=active, maxStk=3, repealedStks=[]
   - **Verbatim excerpt:** `§ 153, stk. 1, 2. pkt., og stk. 4, 2. pkt., § 154, stk. 5, § 155, stk. 4 og 6, § 164, stk. 1-4, § 166, stk. 1, 2, 4 og 9, § 176, stk. 9 og 10, § 177, stk. 5 og 6, § 180, stk. 4, § `

## 4. Internal References to Repealed Paragraphs (`repealed_para`) (223 total, showing up to 20)

1. **LBK nr 1053 af 05/11/2026** ([`A20260105329`](https://www.retsinformation.dk/eli/lta/2026/1053)) at **§ 30, stk. 1** cites **LBK nr 1053 af 05/11/2026** ([`A20260105329`](https://www.retsinformation.dk/eli/lta/2026/1053)) **`§ 16`**
   - **Target state (BST):** § 16 status=repealed, maxStk=0, repealedStks=[]
   - **Verbatim excerpt:** `Loven træder i kraft den 1. oktober 1997. §§ 6, 15 og 16 træder dog i kraft dagen efter bekendtgørelsen i Lovtidende.`
2. **Pensionsloven** ([`A20260097029`](https://www.retsinformation.dk/eli/lta/2026/970)) at **§ 63, stk. 1** cites **Pensionsloven** ([`A20260097029`](https://www.retsinformation.dk/eli/lta/2026/970)) **`§ 65`**
   - **Target state (BST):** § 65 status=repealed, maxStk=0, repealedStks=[]
   - **Verbatim excerpt:** `n træder i kraft den 1. oktober 1984. Lovens § 65 har dog virkning fra den 1. januar 1984, mens førtidsbeløbet eft`
3. **Pensionsloven** ([`A20260097029`](https://www.retsinformation.dk/eli/lta/2026/970)) at **§ 3, stk. 5** cites **Pensionsloven** ([`A20260097029`](https://www.retsinformation.dk/eli/lta/2026/970)) **`§ 69`**
   - **Target state (BST):** § 69 status=repealed, maxStk=0, repealedStks=[]
   - **Verbatim excerpt:** `iorpensionens pensionstillæg og tillæg efter §§ 14 og 69, engangsbeløb efter § 15 d, stk. 4, og tillæg efter §§ 15 f og 1`
4. **Udlændingeloven** ([`A20260095329`](https://www.retsinformation.dk/eli/lta/2026/953)) at **§ 62 æ** cites **Udlændingeloven** ([`A20260095329`](https://www.retsinformation.dk/eli/lta/2026/953)) **`§ 11 c, stk. 1`**
   - **Target state (BST):** § 11 c status=repealed, maxStk=0, repealedStks=[]
   - **Verbatim excerpt:** `§ 11 c, stk. 1, nr. 1, og stk. 2-4, og kapitel 9 og 10 i lov om retssikkerhed og admin`
5. **Udlændingeloven** ([`A20260095329`](https://www.retsinformation.dk/eli/lta/2026/953)) at **§ 48, stk. 2** cites **Udlændingeloven** ([`A20260095329`](https://www.retsinformation.dk/eli/lta/2026/953)) **`§ 37 k`**
   - **Target state (BST):** § 37 k status=repealed, maxStk=0, repealedStks=[]
   - **Verbatim excerpt:** `sen ikke kan indbringes for domstolene efter §§ 37, 37 c-37 e eller 37 k.`
6. **Gammelførtidspensionloven** ([`A20260089729`](https://www.retsinformation.dk/eli/lta/2026/897)) at **§ 38, stk. 6** cites **Gammelførtidspensionloven** ([`A20260089729`](https://www.retsinformation.dk/eli/lta/2026/897)) **`§ 45 f`**
   - **Target state (BST):** § 45 f status=repealed, maxStk=0, repealedStks=[]
   - **Verbatim excerpt:** `tes af eller ophører med at være omfattet af §§ 45 d eller 45 f. Omregning efter § 45 g sker med virkning fra 3-månedersperioden`
7. **Gammelførtidspensionloven** ([`A20260089729`](https://www.retsinformation.dk/eli/lta/2026/897)) at **§ 38, stk. 2** cites **Gammelførtidspensionloven** ([`A20260089729`](https://www.retsinformation.dk/eli/lta/2026/897)) **`§ 45 f`**
   - **Target state (BST):** § 45 f status=repealed, maxStk=0, repealedStks=[]
   - **Verbatim excerpt:** `tes af eller ophører med at være omfattet af §§ 45 d, 45 f eller 45 g. 5) Der sker en ændring i det beløb, som pensionen højst må udgø`
8. **Aktieavancebeskatningsloven** ([`A20260084929`](https://www.retsinformation.dk/eli/lta/2026/849)) at **§ 43, stk. 3** cites **Aktieavancebeskatningsloven** ([`A20260084929`](https://www.retsinformation.dk/eli/lta/2026/849)) **`§ 9 a, stk. 3`**
   - **Target state (BST):** § 9 a status=repealed, maxStk=0, repealedStks=[]
   - **Verbatim excerpt:** `tab som nævnt i aktieavancebeskatningslovens § 8, stk. 3, jf. § 43, stk. 1, og § 9 A, stk. 3, i lovbekendtgørelse nr. 171 af 6. marts 2009, fra indkomstårene`
9. **LBK nr 808 af 22/09/2026** ([`A20260080829`](https://www.retsinformation.dk/eli/lta/2026/808)) at **§ 85 d, stk. 6** cites **LBK nr 808 af 22/09/2026** ([`A20260080829`](https://www.retsinformation.dk/eli/lta/2026/808)) **`§ 17, stk. 3`**
   - **Target state (BST):** § 17 status=repealed, maxStk=0, repealedStks=[]
   - **Verbatim excerpt:** `ssen ikke bidrag rettidigt, finder reglerne i§ 17, stk. 3-5, og regler udstedt i medfør af § 17, stk. 8, i lov om Arbejdsmar`
10. **LBK nr 808 af 22/09/2026** ([`A20260080829`](https://www.retsinformation.dk/eli/lta/2026/808)) at **§ 85 d, stk. 6** cites **LBK nr 808 af 22/09/2026** ([`A20260080829`](https://www.retsinformation.dk/eli/lta/2026/808)) **`§ 17, stk. 4`**
   - **Target state (BST):** § 17 status=repealed, maxStk=0, repealedStks=[]
   - **Verbatim excerpt:** `ssen ikke bidrag rettidigt, finder reglerne i§ 17, stk. 3-5, og regler udstedt i medfør af § 17, stk. 8, i lov om Arbejdsmar`
11. **Aktivloven** ([`A20260079329`](https://www.retsinformation.dk/eli/lta/2026/793)) at **§ 20, stk. 1** cites **Aktivloven** ([`A20260079329`](https://www.retsinformation.dk/eli/lta/2026/793)) **`§ 23`**
   - **Target state (BST):** § 23 status=repealed, maxStk=0, repealedStks=[]
   - **Verbatim excerpt:** `shjælp eller kontanthjælp for juni 2025, jf. §§ 23 eller 25 i lov om aktiv socialpolitik, jf. lovbekendtgørelse nr. 808 af 2`
12. **Aktivloven** ([`A20260079329`](https://www.retsinformation.dk/eli/lta/2026/793)) at **§ 20, stk. 1** cites **Aktivloven** ([`A20260079329`](https://www.retsinformation.dk/eli/lta/2026/793)) **`§ 25`**
   - **Target state (BST):** § 25 status=repealed, maxStk=0, repealedStks=[]
   - **Verbatim excerpt:** `shjælp eller kontanthjælp for juni 2025, jf. §§ 23 eller 25 i lov om aktiv socialpolitik, jf. lovbekendtgørelse nr. 808 af 2`
13. **Serviceloven** ([`A20260064129`](https://www.retsinformation.dk/eli/lta/2026/641)) at **§ 189, stk. 3** cites **Serviceloven** ([`A20260064129`](https://www.retsinformation.dk/eli/lta/2026/641)) **`§ 194`**
   - **Target state (BST):** § 194 status=repealed, maxStk=0, repealedStks=[]
   - **Verbatim excerpt:** `Bestemmelserne i §§ 6 og 194 træder i kraft den 1. januar 2006. Bestemmelserne i §§ 190 og 19`
14. **Elforsyningsloven** ([`A20260054429`](https://www.retsinformation.dk/eli/lta/2026/544)) at **§ 96** cites **Elforsyningsloven** ([`A20260054429`](https://www.retsinformation.dk/eli/lta/2026/544)) **`§ 95`**
   - **Target state (BST):** § 95 status=repealed, maxStk=0, repealedStks=[]
   - **Verbatim excerpt:** `at regler, der er fastsat i henhold til de i §§ 94 og 95 nævnte love forbliver i kraft, indtil de afløses af regler fasts`
15. **Elforsyningsloven** ([`A20260054429`](https://www.retsinformation.dk/eli/lta/2026/544)) at **§ 58, stk. 1** cites **Elforsyningsloven** ([`A20260054429`](https://www.retsinformation.dk/eli/lta/2026/544)) **`§ 57`**
   - **Target state (BST):** § 57 status=repealed, maxStk=0, repealedStks=[]
   - **Verbatim excerpt:** `lproduktionsanlæg, som har været omfattet af § 57 som affattet ved § 1, nr. 12, i lov nr. 495 af 9. juni 2004.`
16. **Integrationsloven** ([`A20260045329`](https://www.retsinformation.dk/eli/lta/2026/453)) at **§ 34** cites **Integrationsloven** ([`A20260045329`](https://www.retsinformation.dk/eli/lta/2026/453)) **`§ 30, stk. 2`**
   - **Target state (BST):** § 30 status=repealed, maxStk=0, repealedStks=[]
   - **Verbatim excerpt:** `get ansvaret for udlændingen, jf. denne lovs § 4 eller § 30, stk. 2, i lov om midlertidig opholdstilladelse til personer, der er for`
17. **Integrationsloven** ([`A20260045329`](https://www.retsinformation.dk/eli/lta/2026/453)) at **§ 19, stk. 2** cites **Integrationsloven** ([`A20260045329`](https://www.retsinformation.dk/eli/lta/2026/453)) **`§ 30, stk. 2`**
   - **Target state (BST):** § 30 status=repealed, maxStk=0, repealedStks=[]
   - **Verbatim excerpt:** `ansvaret for den pågældende, jf. denne lovs § 4, stk. 2, eller § 30, stk. 2, i lov om midlertidig opholdstilladelse til personer, der er for`
18. **Arbejdsmiljøloven** ([`A20260044229`](https://www.retsinformation.dk/eli/lta/2026/442)) at **§ 88, stk. 1** cites **Arbejdsmiljøloven** ([`A20260044229`](https://www.retsinformation.dk/eli/lta/2026/442)) **`§ 13`**
   - **Target state (BST):** § 13 status=repealed, maxStk=0, repealedStks=[]
   - **Verbatim excerpt:** `Loven træder i kraft den 1. juli 1977. § 13 træder i kraft den 1. maj 1978.`
19. **LBK nr 432 af 16/04/2026** ([`A20260043229`](https://www.retsinformation.dk/eli/lta/2026/432)) at **§ 8, stk. 2** cites **LBK nr 432 af 16/04/2026** ([`A20260043229`](https://www.retsinformation.dk/eli/lta/2026/432)) **`§ 94`**
   - **Target state (BST):** § 94 status=repealed, maxStk=0, repealedStks=[]
   - **Verbatim excerpt:** `f investeringsservice og -aktiviteter finder § 28, § 30, stk. 4, §§ 45-48, 67 og 94, § 95, stk. 1-5 og 7, §§ 96, 108 og 243 og regler udstedt i medfør heraf samt kapitel 22-27 i lo`
20. **LBK nr 432 af 16/04/2026** ([`A20260043229`](https://www.retsinformation.dk/eli/lta/2026/432)) at **§ 8, stk. 2** cites **LBK nr 432 af 16/04/2026** ([`A20260043229`](https://www.retsinformation.dk/eli/lta/2026/432)) **`§ 95, stk. 1`**
   - **Target state (BST):** § 95 status=repealed, maxStk=0, repealedStks=[]
   - **Verbatim excerpt:** `f investeringsservice og -aktiviteter finder § 28, § 30, stk. 4, §§ 45-48, 67 og 94, § 95, stk. 1-5 og 7, §§ 96, 108 og 243 og regler udstedt i medfør heraf samt kapitel 22-27 i lo`

## 5. Cross-Law External References to Non-Existent Paragraphs (`missing_para`) (329 total, showing up to 20)

1. **LOV nr 1072 af 28/11/2026** ([`A20260107230`](https://www.retsinformation.dk/eli/lta/2026/1072)) at **§ 6, stk. 4** cites **Pensionsloven** ([`A20260097029`](https://www.retsinformation.dk/eli/lta/2026/970)) **`§ 43 c`**
   - **Target state (BST):** § 43 c ABSENT from law (total §=169; nearby: § 41, § 41 a, § 42, § 43, § 43 a, § 43 b)
   - **Verbatim excerpt:** `en lovgivning til en førtidspensionist efter § 43 c i lov om social pension.`
2. **LOV nr 1072 af 28/11/2026** ([`A20260107230`](https://www.retsinformation.dk/eli/lta/2026/1072)) at **§ 6, stk. 2** cites **Pensionsloven** ([`A20260097029`](https://www.retsinformation.dk/eli/lta/2026/970)) **`§ 43 c, stk. 1`**
   - **Target state (BST):** § 43 c ABSENT from law (total §=169; nearby: § 41, § 41 a, § 42, § 43, § 43 a, § 43 b)
   - **Verbatim excerpt:** `ten har pligt til at møde til samtalen efter § 43 c, stk. 1, i lov om social pension. § 43 c, stk. 2, og § 43 d i lov om soc`
3. **Straffuldbyrdelsesloven** ([`A20260098229`](https://www.retsinformation.dk/eli/lta/2026/982)) at **§ 78 g, stk. 1** cites **Hjemrejseloven** ([`A20240101429`](https://www.retsinformation.dk/eli/lta/2024/1014)) **`§ 23 a, stk. 5`**
   - **Target state (BST):** § 23 a ABSENT from law (total §=37; nearby: § 21, § 21 a, § 21 b, § 22, § 23, § 24)
   - **Verbatim excerpt:** `f regler udstedt i medfør af hjemrejselovens § 23 a, stk. 5, efter bestemmelserne i dette kapitel skal udstå straffen under`
4. **LBK nr 975 af 05/11/2026** ([`A20260097529`](https://www.retsinformation.dk/eli/lta/2026/975)) at **§ 12 i, stk. 1** cites **Straffeloven** ([`A20250129429`](https://www.retsinformation.dk/eli/lta/2025/1294)) **`§ 241 a`**
   - **Target state (BST):** § 241 a ABSENT from law (total §=429; nearby: § 239, § 240, § 241, § 242, § 243)
   - **Verbatim excerpt:** `5, §§ 110 d eller 110 f-114 j, kapitel 13 a, §§ 125 a eller 180, § 183, stk. 1 eller 2, §§ 183 a, 191 eller 192 a, § 192 b, stk. 1-3, § 210, stk. 1 eller 3, §§ 216, 218 eller 219, `
5. **Pensionsloven** ([`A20260097029`](https://www.retsinformation.dk/eli/lta/2026/970)) at **§ 46 h, stk. 2** cites **Straffeloven** ([`A20250129429`](https://www.retsinformation.dk/eli/lta/2025/1294)) **`§ 241 a`**
   - **Target state (BST):** § 241 a ABSENT from law (total §=429; nearby: § 239, § 240, § 241, § 242, § 243)
   - **Verbatim excerpt:** `5, §§ 110 d eller 110 f-114 j, kapitel 13 a, §§ 125 a eller 180, § 183, stk. 1 eller 2, §§ 183 a, 191 eller 192 a, § 192 b, stk. 1-3, § 210, stk. 1 eller 3, §§ 216, 218 eller 219, `
6. **Pensionsloven** ([`A20260097029`](https://www.retsinformation.dk/eli/lta/2026/970)) at **§ 46 h, stk. 1** cites **Straffeloven** ([`A20250129429`](https://www.retsinformation.dk/eli/lta/2025/1294)) **`§ 241 a`**
   - **Target state (BST):** § 241 a ABSENT from law (total §=429; nearby: § 239, § 240, § 241, § 242, § 243)
   - **Verbatim excerpt:** `5, §§ 110 d eller 110 f-114 j, kapitel 13 a, §§ 125 a eller 180, § 183, stk. 1 eller 2, §§ 183 a, 191 eller 192 a, § 192 b, stk. 1-3, § 210, stk. 1 eller 3, §§ 216, 218 eller 219, `
7. **Udlændingeloven** ([`A20260095329`](https://www.retsinformation.dk/eli/lta/2026/953)) at **§ 62 l, stk. 1** cites **Serviceloven** ([`A20260064129`](https://www.retsinformation.dk/eli/lta/2026/641)) **`§ 66, stk. 1`**
   - **Target state (BST):** § 66 ABSENT from law (total §=232; nearby: )
   - **Verbatim excerpt:** `42 a, stk. 5, eller et anbringelsessted, jf. § 66, stk. 1, i lov om social service, for at eftersøge og medtage en uledsag`
8. **Udlændingeloven** ([`A20260095329`](https://www.retsinformation.dk/eli/lta/2026/953)) at **§ 44 a, stk. 11** cites **LBK nr 808 af 22/09/2026** ([`A20260080829`](https://www.retsinformation.dk/eli/lta/2026/808)) **`§ 9 l, stk. 4`**
   - **Target state (BST):** § 9 l ABSENT from law (total §=205; nearby: § 7, § 8, § 9, § 10, § 11)
   - **Verbatim excerpt:** `elsen for Arbejdsmarked og Rekruttering, jf. § 9 l, stk. 4, i lov om arbejdsløshedsforsikring m.v., til brug for styrelsens`
9. **Gældsinddrivelsesloven** ([`A20260094029`](https://www.retsinformation.dk/eli/lta/2026/940)) at **§ 12 c, stk. 1** cites **Retsplejeloven** ([`A20250129829`](https://www.retsinformation.dk/eli/lta/2025/1298)) **`§ 12 a, stk. 1`**
   - **Target state (BST):** § 12 a ABSENT from law (total §=1361; nearby: § 10, § 11, § 12, § 13, § 14)
   - **Verbatim excerpt:** `493, stk. 1, indtræder afgiftspligten efter § 12 a, stk. 1, når restanceinddrivelsesmyndighedens pantefoged træffer bestemm`
10. **Gammelførtidspensionloven** ([`A20260089729`](https://www.retsinformation.dk/eli/lta/2026/897)) at **§ 45 h, stk. 1** cites **Straffeloven** ([`A20250129429`](https://www.retsinformation.dk/eli/lta/2025/1294)) **`§ 241 a`**
   - **Target state (BST):** § 241 a ABSENT from law (total §=429; nearby: § 239, § 240, § 241, § 242, § 243)
   - **Verbatim excerpt:** `5, §§ 110 d eller 110 f-114 j, kapitel 13 a, §§ 125 a eller 180, § 183, stk. 1 eller 2, §§ 183 a, 191 eller 192 a, § 192 b, stk. 1-3, § 210, stk. 1 eller 3, §§ 216, 218 eller 219, `
11. **Gammelførtidspensionloven** ([`A20260089729`](https://www.retsinformation.dk/eli/lta/2026/897)) at **§ 13** cites **Pensionsloven** ([`A20260097029`](https://www.retsinformation.dk/eli/lta/2026/970)) **`§ 45 h, stk. 1`**
   - **Target state (BST):** § 45 h ABSENT from law (total §=169; nearby: § 43, § 43 a, § 43 b, § 44, § 45, § 46)
   - **Verbatim excerpt:** `eren fra 18 år til folkepensionsalderen, jf. § 1 a og § 45 h, stk. 1, i lov om social pension, i form af 1) højeste førtidspension, d`
12. **Sundhedsloven** ([`A20260089629`](https://www.retsinformation.dk/eli/lta/2026/896)) at **§ 48 e, stk. 2** cites **Databeskyttelsesloven** ([`A20240028929`](https://www.retsinformation.dk/eli/lta/2024/289)) **`§ 42 d`**
   - **Target state (BST):** § 42 d ABSENT from law (total §=48; nearby: § 40, § 41, § 42, § 43, § 44)
   - **Verbatim excerpt:** `skyttelseslovens § 10, stk. 1, og reglerne i §§ 42 d og 46-48 d.`
13. **Aktieavancebeskatningsloven** ([`A20260084929`](https://www.retsinformation.dk/eli/lta/2026/849)) at **§ 19 b, stk. 6** cites **Selskabsskatteloven** ([`A20260098429`](https://www.retsinformation.dk/eli/lta/2026/984)) **`§ 19 c`**
   - **Target state (BST):** § 19 c ABSENT from law (total §=112; nearby: § 17, § 17 a, § 17 b, § 18, § 19, § 20)
   - **Verbatim excerpt:** `og selskabsskattelovens § 5 F, og reglerne i § 19 C finder anvendelse. Hvis anbringelsesgrænsen ikke er overholdt, s`
14. **Aktieavancebeskatningsloven** ([`A20260084929`](https://www.retsinformation.dk/eli/lta/2026/849)) at **§ 19 b, stk. 5** cites **Selskabsskatteloven** ([`A20260098429`](https://www.retsinformation.dk/eli/lta/2026/984)) **`§ 19 c`**
   - **Target state (BST):** § 19 c ABSENT from law (total §=112; nearby: § 17, § 17 a, § 17 b, § 18, § 19, § 20)
   - **Verbatim excerpt:** `og selskabsskattelovens § 5 F, og reglerne i § 19 C finder anvendelse.`
15. **Miljøbeskyttelsesloven** ([`A20260084229`](https://www.retsinformation.dk/eli/lta/2026/842)) at **§ 111 b, stk. 1** cites **Færdselsloven** ([`A20260011829`](https://www.retsinformation.dk/eli/lta/2026/118)) **`§ 15 b, stk. 4`**
   - **Target state (BST):** § 15 b ABSENT from law (total §=244; nearby: § 13, § 14, § 15, § 16, § 17)
   - **Verbatim excerpt:** `lovens § 65 eller regler fastsat i medfør af § 15 b, stk. 4 og 8, eller § 15 g, stk. 3, og 2) affaldstransporter, der foretages i strid med lovgivninge`
16. **Miljøbeskyttelsesloven** ([`A20260084229`](https://www.retsinformation.dk/eli/lta/2026/842)) at **§ 111 b, stk. 1** cites **Færdselsloven** ([`A20260011829`](https://www.retsinformation.dk/eli/lta/2026/118)) **`§ 15 b, stk. 8`**
   - **Target state (BST):** § 15 b ABSENT from law (total §=244; nearby: § 13, § 14, § 15, § 16, § 17)
   - **Verbatim excerpt:** `lovens § 65 eller regler fastsat i medfør af § 15 b, stk. 4 og 8, eller § 15 g, stk. 3, og 2) affaldstransporter, der foretages i strid med lovgivninge`
17. **LBK nr 808 af 22/09/2026** ([`A20260080829`](https://www.retsinformation.dk/eli/lta/2026/808)) at **§ 87 b, stk. 1** cites **Straffeloven** ([`A20250129429`](https://www.retsinformation.dk/eli/lta/2025/1294)) **`§ 241 a`**
   - **Target state (BST):** § 241 a ABSENT from law (total §=429; nearby: § 239, § 240, § 241, § 242, § 243)
   - **Verbatim excerpt:** `5, §§ 110 d eller 110 f-114 j, kapitel 13 a, §§ 125 a eller 180, § 183, stk. 1 eller 2, §§ 183 a, 191 eller 192 a, § 192 b, stk. 1-3, § 210, stk. 1 eller 3, §§ 216, 218 eller 219, `
18. **LBK nr 807 af 22/09/2026** ([`A20260080729`](https://www.retsinformation.dk/eli/lta/2026/807)) at **§ 22 b, stk. 1** cites **Straffeloven** ([`A20250129429`](https://www.retsinformation.dk/eli/lta/2025/1294)) **`§ 241 a`**
   - **Target state (BST):** § 241 a ABSENT from law (total §=429; nearby: § 239, § 240, § 241, § 242, § 243)
   - **Verbatim excerpt:** `5, §§ 110 d eller 110 f-114 j, kapitel 13 a, §§ 125 a eller 180, § 183, stk. 1 eller 2, §§ 183 a, 191 eller 192 a, § 192 b, stk. 1-3, § 210, stk. 1 eller 3, §§ 216, 218 eller 219, `
19. **Folketingsvalgloven** ([`A20260080529`](https://www.retsinformation.dk/eli/lta/2026/805)) at **§ 106, stk. 2** cites **Straffeloven** ([`A20250129429`](https://www.retsinformation.dk/eli/lta/2025/1294)) **`§ 12 c`**
   - **Target state (BST):** § 12 c ABSENT from law (total §=429; nearby: § 10, § 10 a, § 10 b, § 11, § 12, § 13)
   - **Verbatim excerpt:** `straffelovens 5. kapitel for overtrædelse af § 12 c, § 32 a, § 51, stk. 2, § 62, stk. 2, § 99, stk. 1, jf. § 51, stk. 2, og § 100, stk. 1, jf. § 62, stk. 2.`
20. **Folketingsvalgloven** ([`A20260080529`](https://www.retsinformation.dk/eli/lta/2026/805)) at **§ 106, stk. 2** cites **Straffeloven** ([`A20250129429`](https://www.retsinformation.dk/eli/lta/2025/1294)) **`§ 32 a`**
   - **Target state (BST):** § 32 a ABSENT from law (total §=429; nearby: § 30, § 31, § 32, § 33, § 34)
   - **Verbatim excerpt:** `straffelovens 5. kapitel for overtrædelse af § 12 c, § 32 a, § 51, stk. 2, § 62, stk. 2, § 99, stk. 1, jf. § 51, stk. 2, og § 100, stk. 1, jf. § 62, stk. 2.`

## 6. Cross-Law External References to Repealed Paragraphs (`repealed_para`) (216 total, showing up to 20)

1. **ATP-loven** ([`A20260097629`](https://www.retsinformation.dk/eli/lta/2026/976)) at **§ 27 g, stk. 1** cites **LBK nr 432 af 16/04/2026** ([`A20260043229`](https://www.retsinformation.dk/eli/lta/2026/432)) **`§ 27, stk. 2`**
   - **Target state (BST):** § 27 status=repealed, maxStk=0, repealedStks=[]
   - **Verbatim excerpt:** `eside. Tilsynsreaktioner givet i henhold til § 27, stk. 2, jf. § 345, stk. 12, nr. 6, i lov om finansiel virksomhed, og Finanstilsynets beslutninger`
2. **LBK nr 968 af 19/10/2026** ([`A20260096829`](https://www.retsinformation.dk/eli/lta/2026/968)) at **§ 56, stk. 2** cites **Sundhedsloven** ([`A20260089629`](https://www.retsinformation.dk/eli/lta/2026/896)) **`§ 157, stk. 1`**
   - **Target state (BST):** § 157 status=repealed, maxStk=0, repealedStks=[]
   - **Verbatim excerpt:** `geres medicinoplysninger, jf. sundhedslovens § 157, stk. 1, når det er nødvendigt til brug for styrelsens behandling af biv`
3. **Gammelførtidspensionloven** ([`A20260089729`](https://www.retsinformation.dk/eli/lta/2026/897)) at **§ 57, stk. 3** cites **Ligningsloven** ([`A20250150029`](https://www.retsinformation.dk/eli/lta/2025/1500)) **`§ 28 a`**
   - **Target state (BST):** § 28 a status=repealed, maxStk=0, repealedStks=[]
   - **Verbatim excerpt:** `ngsloven, herunder reglerne i ligningslovens §§ 28 A-C, fortsat anvendelse.`
4. **Aktieavancebeskatningsloven** ([`A20260084929`](https://www.retsinformation.dk/eli/lta/2026/849)) at **§ 46, stk. 5** cites **Ligningsloven** ([`A20250150029`](https://www.retsinformation.dk/eli/lta/2025/1500)) **`§ 7 a`**
   - **Target state (BST):** § 7 a status=repealed, maxStk=0, repealedStks=[]
   - **Verbatim excerpt:** `om var godkendt i henhold til ligningslovens § 7 A, og som i henhold hertil var båndlagt den 19. maj 1993, kan pers`
5. **Aktieavancebeskatningsloven** ([`A20260084929`](https://www.retsinformation.dk/eli/lta/2026/849)) at **§ 33, stk. 1** cites **Ligningsloven** ([`A20250150029`](https://www.retsinformation.dk/eli/lta/2025/1500)) **`§ 19`**
   - **Target state (BST):** § 19 status=repealed, maxStk=0, repealedStks=[]
   - **Verbatim excerpt:** `ns § 16 C, eller et investeringsselskab, jf. § 19, skifter skattemæssig status, uden at selskabet m.v. opløses, sk`
6. **Aktivloven** ([`A20260079329`](https://www.retsinformation.dk/eli/lta/2026/793)) at **§ 94, stk. 2** cites **Integrationsloven** ([`A20260045329`](https://www.retsinformation.dk/eli/lta/2026/453)) **`§ 25 a`**
   - **Target state (BST):** § 25 a status=repealed, maxStk=0, repealedStks=[]
   - **Verbatim excerpt:** `fter integrationsloven og engangsbeløb efter § 25 a.`
7. **Aktivloven** ([`A20260079329`](https://www.retsinformation.dk/eli/lta/2026/793)) at **§ 93, stk. 3** cites **Integrationsloven** ([`A20260045329`](https://www.retsinformation.dk/eli/lta/2026/453)) **`§ 25 a`**
   - **Target state (BST):** § 25 a status=repealed, maxStk=0, repealedStks=[]
   - **Verbatim excerpt:** `fter integrationsloven og engangsbeløb efter § 25 a.`
8. **LBK nr 658 af 18/06/2026** ([`A20260065829`](https://www.retsinformation.dk/eli/lta/2026/658)) at **§ 1, stk. 2** cites **Folkeskoleloven** ([`A20260087029`](https://www.retsinformation.dk/eli/lta/2026/870)) **`§ 22 a, stk. 1`**
   - **Target state (BST):** § 22 a status=repealed, maxStk=0, repealedStks=[]
   - **Verbatim excerpt:** `fordrevet fra Ukraine, jf. folkeskolelovens § 22 a, stk. 1. Institutioner med ledig kapacitet skal efter anmodning fra komm`
9. **LBK nr 642 af 01/07/2026** ([`A20260064229`](https://www.retsinformation.dk/eli/lta/2026/642)) at **§ 13, stk. 6** cites **Serviceloven** ([`A20260064129`](https://www.retsinformation.dk/eli/lta/2026/641)) **`§ 194, stk. 2`**
   - **Target state (BST):** § 194 status=repealed, maxStk=0, repealedStks=[]
   - **Verbatim excerpt:** `or hjemmet, hvis det er aftalt i henhold til § 194, stk. 2, i lov om social service.`
10. **Elforsyningsloven** ([`A20260054429`](https://www.retsinformation.dk/eli/lta/2026/544)) at **§ 27 c, stk. 4** cites **VE-loven** ([`A20240103129`](https://www.retsinformation.dk/eli/lta/2024/1031)) **`§ 44, stk. 2`**
   - **Target state (BST):** § 44 status=repealed, maxStk=0, repealedStks=[]
   - **Verbatim excerpt:** `og fra et VE-elproduktionsanlæg omfattet af § 43 f, stk. 1, § 43 g, stk. 1, § 44, stk. 2, og § 47 i lov om fremme af vedvarende energi.`
11. **LBK nr 468 af 26/04/2026** ([`A20260046829`](https://www.retsinformation.dk/eli/lta/2026/468)) at **§ 66 b, stk. 1** cites **LBK nr 432 af 16/04/2026** ([`A20260043229`](https://www.retsinformation.dk/eli/lta/2026/432)) **`§ 160, stk. 2`**
   - **Target state (BST):** § 160 status=repealed, maxStk=0, repealedStks=[]
   - **Verbatim excerpt:** `elser, hvormed der er indgået en aftale, jf. § 160, stk. 2, i lov om finansiel virksomhed, hvordan kapitalforvalterens inve`
12. **LBK nr 468 af 26/04/2026** ([`A20260046829`](https://www.retsinformation.dk/eli/lta/2026/468)) at **§ 171, stk. 1** cites **LBK nr 432 af 16/04/2026** ([`A20260043229`](https://www.retsinformation.dk/eli/lta/2026/432)) **`§ 156`**
   - **Target state (BST):** § 156 status=repealed, maxStk=0, repealedStks=[]
   - **Verbatim excerpt:** `s hjemmeside. Reaktioner givet i henhold til § 156, jf. § 345, stk. 12, nr. 6, i lov om finansiel virksomhed, og Finanstilsynets beslutninger`
13. **LBK nr 467 af 26/04/2026** ([`A20260046729`](https://www.retsinformation.dk/eli/lta/2026/467)) at **§ 50, stk. 4** cites **LBK nr 432 af 16/04/2026** ([`A20260043229`](https://www.retsinformation.dk/eli/lta/2026/432)) **`§ 160, stk. 2`**
   - **Target state (BST):** § 160 status=repealed, maxStk=0, repealedStks=[]
   - **Verbatim excerpt:** `n aftale om skønsmæssig porteføljepleje, jf. § 160, stk. 2, i lov om finansiel virksomhed, Arbejdsmarkeds Tillægspension el`
14. **LBK nr 467 af 26/04/2026** ([`A20260046729`](https://www.retsinformation.dk/eli/lta/2026/467)) at **§ 50, stk. 1** cites **LBK nr 432 af 16/04/2026** ([`A20260043229`](https://www.retsinformation.dk/eli/lta/2026/432)) **`§ 160, stk. 2`**
   - **Target state (BST):** § 160 status=repealed, maxStk=0, repealedStks=[]
   - **Verbatim excerpt:** `er indgået en kapitalforvaltningsaftale, jf. § 160, stk. 2, i lov om finansiel virksomhed, hvordan fondsmæglerselskabets in`
15. **LBK nr 461 af 26/04/2026** ([`A20260046129`](https://www.retsinformation.dk/eli/lta/2026/461)) at **§ 330, stk. 3** cites **LBK nr 432 af 16/04/2026** ([`A20260043229`](https://www.retsinformation.dk/eli/lta/2026/432)) **`§ 29`**
   - **Target state (BST):** § 29 status=repealed, maxStk=0, repealedStks=[]
   - **Verbatim excerpt:** `lovens ikrafttræden havde hverv i medfør af §§ 28, 29, 34 og 35 i lov om finansiel virksomhed, jf. lovbekendtgørelse nr. 660 af`
16. **LBK nr 461 af 26/04/2026** ([`A20260046129`](https://www.retsinformation.dk/eli/lta/2026/461)) at **§ 330, stk. 3** cites **LBK nr 432 af 16/04/2026** ([`A20260043229`](https://www.retsinformation.dk/eli/lta/2026/432)) **`§ 34`**
   - **Target state (BST):** § 34 status=repealed, maxStk=0, repealedStks=[]
   - **Verbatim excerpt:** `lovens ikrafttræden havde hverv i medfør af §§ 28, 29, 34 og 35 i lov om finansiel virksomhed, jf. lovbekendtgørelse nr. 660 af`
17. **LBK nr 445 af 17/04/2026** ([`A20260044529`](https://www.retsinformation.dk/eli/lta/2026/445)) at **§ 176, stk. 1** cites **LBK nr 432 af 16/04/2026** ([`A20260043229`](https://www.retsinformation.dk/eli/lta/2026/432)) **`§ 162`**
   - **Target state (BST):** § 162 status=repealed, maxStk=0, repealedStks=[]
   - **Verbatim excerpt:** `s hjemmeside. Reaktioner givet i henhold til § 162, jf. § 345, stk. 12, nr. 6, i lov om finansiel virksomhed, og Finanstilsynets beslutninger`
18. **Ungdomsskoleloven** ([`A20260044129`](https://www.retsinformation.dk/eli/lta/2026/441)) at **§ 5, stk. 1** cites **Færdselsloven** ([`A20260011829`](https://www.retsinformation.dk/eli/lta/2026/118)) **`§ 124 d, stk. 2`**
   - **Target state (BST):** § 124 d status=repealed, maxStk=0, repealedStks=[]
   - **Verbatim excerpt:** `eden, jf. dog § 3, stk. 4, og færdselslovens § 124 d, stk. 2 og 3.`
19. **Ungdomsskoleloven** ([`A20260044129`](https://www.retsinformation.dk/eli/lta/2026/441)) at **§ 5, stk. 1** cites **Færdselsloven** ([`A20260011829`](https://www.retsinformation.dk/eli/lta/2026/118)) **`§ 124 d, stk. 3`**
   - **Target state (BST):** § 124 d status=repealed, maxStk=0, repealedStks=[]
   - **Verbatim excerpt:** `eden, jf. dog § 3, stk. 4, og færdselslovens § 124 d, stk. 2 og 3.`
20. **Hvidvaskloven** ([`A20260043329`](https://www.retsinformation.dk/eli/lta/2026/433)) at **§ 56, stk. 3** cites **LBK nr 432 af 16/04/2026** ([`A20260043229`](https://www.retsinformation.dk/eli/lta/2026/432)) **`§ 222`**
   - **Target state (BST):** § 222 status=repealed, maxStk=0, repealedStks=[]
   - **Verbatim excerpt:** `vedrører en fond eller forening omfattet af §§ 207, 214, 214 a eller 222 i lov om finansiel virksomhed. Videregivelse efter 1. pkt. kan k`

## 7. Cross-Law External References to Repealed Subsections (`repealed_stk`) (0 total, showing up to 0)

_No entries in this category._

## 8. Cross-Law External References to Out-of-Range Subsections (`stk_out_of_range`) (132 total, showing up to 20)

1. **Selskabsskatteloven** ([`A20260098429`](https://www.retsinformation.dk/eli/lta/2026/984)) at **§ 35 o** cites **Ejendomsavancebeskatningsloven** ([`A20190013229`](https://www.retsinformation.dk/eli/lta/2019/132)) **`§ 4, stk. 9`**
   - **Target state (BST):** § 4 status=active, maxStk=8, repealedStks=[]
   - **Verbatim excerpt:** `incipperne i ejendomsavancebeskatningslovens § 4, stk. 4-9, tilsvarende anvendelse. Ved nettogæld forstås den del af anlægg`
2. **Straffuldbyrdelsesloven** ([`A20260098229`](https://www.retsinformation.dk/eli/lta/2026/982)) at **§ 112** cites **Retsplejeloven** ([`A20250129829`](https://www.retsinformation.dk/eli/lta/2025/1298)) **`§ 55, stk. 6`**
   - **Target state (BST):** § 55 status=active, maxStk=1, repealedStks=[]
   - **Verbatim excerpt:** `retsplejelovens § 998, 2) en afgørelse efter § 55, stk. 6, om tilbageholdelse af brev, såfremt afgørelsen er begrundet i h`
3. **LBK nr 975 af 05/11/2026** ([`A20260097529`](https://www.retsinformation.dk/eli/lta/2026/975)) at **§ 12 i, stk. 1** cites **Straffeloven** ([`A20250129429`](https://www.retsinformation.dk/eli/lta/2025/1294)) **`§ 249, stk. 2`**
   - **Target state (BST):** § 249 status=active, maxStk=1, repealedStks=[]
   - **Verbatim excerpt:** `5, §§ 110 d eller 110 f-114 j, kapitel 13 a, §§ 125 a eller 180, § 183, stk. 1 eller 2, §§ 183 a, 191 eller 192 a, § 192 b, stk. 1-3, § 210, stk. 1 eller 3, §§ 216, 218 eller 219, `
4. **Pensionsloven** ([`A20260097029`](https://www.retsinformation.dk/eli/lta/2026/970)) at **§ 46 h, stk. 2** cites **Straffeloven** ([`A20250129429`](https://www.retsinformation.dk/eli/lta/2025/1294)) **`§ 249, stk. 2`**
   - **Target state (BST):** § 249 status=active, maxStk=1, repealedStks=[]
   - **Verbatim excerpt:** `5, §§ 110 d eller 110 f-114 j, kapitel 13 a, §§ 125 a eller 180, § 183, stk. 1 eller 2, §§ 183 a, 191 eller 192 a, § 192 b, stk. 1-3, § 210, stk. 1 eller 3, §§ 216, 218 eller 219, `
5. **Pensionsloven** ([`A20260097029`](https://www.retsinformation.dk/eli/lta/2026/970)) at **§ 46 h, stk. 1** cites **Straffeloven** ([`A20250129429`](https://www.retsinformation.dk/eli/lta/2025/1294)) **`§ 249, stk. 2`**
   - **Target state (BST):** § 249 status=active, maxStk=1, repealedStks=[]
   - **Verbatim excerpt:** `5, §§ 110 d eller 110 f-114 j, kapitel 13 a, §§ 125 a eller 180, § 183, stk. 1 eller 2, §§ 183 a, 191 eller 192 a, § 192 b, stk. 1-3, § 210, stk. 1 eller 3, §§ 216, 218 eller 219, `
6. **Jordforureningsloven** ([`A20260096429`](https://www.retsinformation.dk/eli/lta/2026/964)) at **§ 75, stk. 2** cites **Vejloven** ([`A20240043529`](https://www.retsinformation.dk/eli/lta/2024/435)) **`§ 51, stk. 4`**
   - **Target state (BST):** § 51 status=active, maxStk=3, repealedStks=[]
   - **Verbatim excerpt:** `eje. Bestemmelserne i lov om offentlige veje § 51, stk. 1 og 3-7, §§ 52-56 samt §§ 58 a-66 finder tilsvarende anvendelse, idet det dog er regionsrådet, der`
7. **Jordforureningsloven** ([`A20260096429`](https://www.retsinformation.dk/eli/lta/2026/964)) at **§ 75, stk. 2** cites **Vejloven** ([`A20240043529`](https://www.retsinformation.dk/eli/lta/2024/435)) **`§ 51, stk. 5`**
   - **Target state (BST):** § 51 status=active, maxStk=3, repealedStks=[]
   - **Verbatim excerpt:** `eje. Bestemmelserne i lov om offentlige veje § 51, stk. 1 og 3-7, §§ 52-56 samt §§ 58 a-66 finder tilsvarende anvendelse, idet det dog er regionsrådet, der`
8. **Gammelførtidspensionloven** ([`A20260089729`](https://www.retsinformation.dk/eli/lta/2026/897)) at **§ 45 h, stk. 1** cites **Straffeloven** ([`A20250129429`](https://www.retsinformation.dk/eli/lta/2025/1294)) **`§ 249, stk. 2`**
   - **Target state (BST):** § 249 status=active, maxStk=1, repealedStks=[]
   - **Verbatim excerpt:** `5, §§ 110 d eller 110 f-114 j, kapitel 13 a, §§ 125 a eller 180, § 183, stk. 1 eller 2, §§ 183 a, 191 eller 192 a, § 192 b, stk. 1-3, § 210, stk. 1 eller 3, §§ 216, 218 eller 219, `
9. **LBK nr 808 af 22/09/2026** ([`A20260080829`](https://www.retsinformation.dk/eli/lta/2026/808)) at **§ 87 b, stk. 1** cites **Straffeloven** ([`A20250129429`](https://www.retsinformation.dk/eli/lta/2025/1294)) **`§ 249, stk. 2`**
   - **Target state (BST):** § 249 status=active, maxStk=1, repealedStks=[]
   - **Verbatim excerpt:** `5, §§ 110 d eller 110 f-114 j, kapitel 13 a, §§ 125 a eller 180, § 183, stk. 1 eller 2, §§ 183 a, 191 eller 192 a, § 192 b, stk. 1-3, § 210, stk. 1 eller 3, §§ 216, 218 eller 219, `
10. **LBK nr 807 af 22/09/2026** ([`A20260080729`](https://www.retsinformation.dk/eli/lta/2026/807)) at **§ 22 b, stk. 1** cites **Straffeloven** ([`A20250129429`](https://www.retsinformation.dk/eli/lta/2025/1294)) **`§ 249, stk. 2`**
   - **Target state (BST):** § 249 status=active, maxStk=1, repealedStks=[]
   - **Verbatim excerpt:** `5, §§ 110 d eller 110 f-114 j, kapitel 13 a, §§ 125 a eller 180, § 183, stk. 1 eller 2, §§ 183 a, 191 eller 192 a, § 192 b, stk. 1-3, § 210, stk. 1 eller 3, §§ 216, 218 eller 219, `
11. **LOV nr 804 af 24/09/2026** ([`A20260080430`](https://www.retsinformation.dk/eli/lta/2026/804)) at **§ 16, stk. 5** cites **Arbejdsmiljøloven** ([`A20260044229`](https://www.retsinformation.dk/eli/lta/2026/442)) **`§ 72, stk. 13`**
   - **Target state (BST):** § 72 status=active, maxStk=12, repealedStks=[]
   - **Verbatim excerpt:** `eller afløses af regler udstedt i medfør af § 72, stk. 13, i lov om arbejdsmiljø, jf. denne lovs § 17, nr. 2.`
12. **Aktivloven** ([`A20260079329`](https://www.retsinformation.dk/eli/lta/2026/793)) at **§ 91, stk. 1** cites **Integrationsloven** ([`A20260045329`](https://www.retsinformation.dk/eli/lta/2026/453)) **`§ 11, stk. 2`**
   - **Target state (BST):** § 11 status=active, maxStk=1, repealedStks=[]
   - **Verbatim excerpt:** `4 d, stk. 4, i denne lov, integrationslovens § 49, stk. 2, eller § 11, stk. 2, i lov om retssikkerhed og administration på det sociale område,`
13. **Aktivloven** ([`A20260079329`](https://www.retsinformation.dk/eli/lta/2026/793)) at **§ 10 h, stk. 1** cites **Straffeloven** ([`A20250129429`](https://www.retsinformation.dk/eli/lta/2025/1294)) **`§ 249, stk. 2`**
   - **Target state (BST):** § 249 status=active, maxStk=1, repealedStks=[]
   - **Verbatim excerpt:** `5, §§ 110 d eller 110 f-114 j, kapitel 13 a, §§ 125 a eller 180, § 183, stk. 1 eller 2, §§ 183 a, 191 eller 192 a, § 192 b, stk. 1-3, § 210, stk. 1 eller 3, §§ 216, 218 eller 219, `
14. **Erhvervsvirksomhedsloven** ([`A20260063929`](https://www.retsinformation.dk/eli/lta/2026/639)) at **§ 23, stk. 1** cites **Straffeloven** ([`A20250129429`](https://www.retsinformation.dk/eli/lta/2025/1294)) **`§ 2, stk. 3`**
   - **Target state (BST):** § 2 status=active, maxStk=1, repealedStks=[]
   - **Verbatim excerpt:** `efter straffeloven, straffes overtrædelse af § 2, stk. 3, 2. pkt., § 6, stk. 3, stk. 4, 2. pkt., og stk. 6-8, § 8, § 10, stk. 1, 4 og 5`
15. **Erhvervsvirksomhedsloven** ([`A20260063929`](https://www.retsinformation.dk/eli/lta/2026/639)) at **§ 23, stk. 1** cites **Straffeloven** ([`A20250129429`](https://www.retsinformation.dk/eli/lta/2025/1294)) **`§ 10, stk. 4`**
   - **Target state (BST):** § 10 status=active, maxStk=2, repealedStks=[]
   - **Verbatim excerpt:** `, § 6, stk. 3, stk. 4, 2. pkt., og stk. 6-8, § 8, § 10, stk. 1, 4 og 5, §§ 11, 12, 15 a og 15 c, § 15 g, stk. 3-6, § 18 a, stk. 1, nr. 1 og 2, § 19 c, § 19 d og § 19 l, stk. 3, med`
16. **LBK nr 468 af 26/04/2026** ([`A20260046829`](https://www.retsinformation.dk/eli/lta/2026/468)) at **§ 164, stk. 1** cites **Markedsføringsloven** ([`A20240142029`](https://www.retsinformation.dk/eli/lta/2024/1420)) **`§ 22, stk. 2`**
   - **Target state (BST):** § 22 status=active, maxStk=1, repealedStks=[]
   - **Verbatim excerpt:** `lbagesøgning af uretmæssigt opkrævede beløb. § 20, § 22, stk. 2, § 23, stk. 1, § 27, stk. 1, og § 28 i markedsføringsloven finder tilsvarende anvendelse på sager, so`
17. **LBK nr 467 af 26/04/2026** ([`A20260046729`](https://www.retsinformation.dk/eli/lta/2026/467)) at **§ 255, stk. 1** cites **LBK nr 464 af 01/05/2026** ([`A20260046429`](https://www.retsinformation.dk/eli/lta/2026/464)) **`§ 217, stk. 2`**
   - **Target state (BST):** § 217 status=active, maxStk=1, repealedStks=[]
   - **Verbatim excerpt:** `år kendskab til gennem opgaveløsningen efter § 217, stk. 1-5 og 8, i lov om kapitalmarkeder.`
18. **LBK nr 467 af 26/04/2026** ([`A20260046729`](https://www.retsinformation.dk/eli/lta/2026/467)) at **§ 255, stk. 1** cites **LBK nr 464 af 01/05/2026** ([`A20260046429`](https://www.retsinformation.dk/eli/lta/2026/464)) **`§ 217, stk. 3`**
   - **Target state (BST):** § 217 status=active, maxStk=1, repealedStks=[]
   - **Verbatim excerpt:** `år kendskab til gennem opgaveløsningen efter § 217, stk. 1-5 og 8, i lov om kapitalmarkeder.`
19. **Arbejdsmiljøloven** ([`A20260044229`](https://www.retsinformation.dk/eli/lta/2026/442)) at **§ 86** cites **Straffeloven** ([`A20250129429`](https://www.retsinformation.dk/eli/lta/2025/1294)) **`§ 83, stk. 3`**
   - **Target state (BST):** § 83 status=active, maxStk=1, repealedStks=[]
   - **Verbatim excerpt:** `r efter reglerne i straffelovens 5. kapitel. § 83, stk. 3, finder tilsvarende anvendelse.`
20. **LBK nr 432 af 16/04/2026** ([`A20260043229`](https://www.retsinformation.dk/eli/lta/2026/432)) at **§ 106 d, stk. 3** cites **LBK nr 445 af 17/04/2026** ([`A20260044529`](https://www.retsinformation.dk/eli/lta/2026/445)) **`§ 106, stk. 3`**
   - **Target state (BST):** § 106 status=active, maxStk=1, repealedStks=[]
   - **Verbatim excerpt:** `ens kreditorer. 5) Tredjemand skal overholde § 101, stk. 1, § 106, stk. 3, og § 106 c, stk. 1 og 3, samt § 5, stk. 2-4, i lov om investeringsforeninger m.v.`
