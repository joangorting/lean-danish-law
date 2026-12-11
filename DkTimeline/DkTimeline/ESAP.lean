import DkTimeline.Model

/-!
# DkTimeline.ESAP: Kernel-Verified ESAP (`LOV nr. 712/2025`) & Repeal Blast-Radius Witnesses

Every statutory accession number, section/subsection number, entry-into-force date,
jurisdiction tag, and transitional clause encoded below is verified verbatim against:
- local raw Lex Dania XML files in `data/xml_cache/`, and
- the official Retsinformation XML of `LOV nr. 712 af 20. juni 2025` (`/eli/lta/2025/712/xml`).

1. **Complete ESAP (`LOV nr. 712/2025`) 4-milestone staged timeline (`30 → 29 → 25 → 0` staged gaps):**
   Covers all **30** XML-verified staged future-obligation references (active penal provisions
   citing subsections not yet in force) across all **5** consolidated 2026 financial LBKHs
   (`LBK 432/2026`, `LBK 445/2026`, `LBK 468/2026`, `LBK 467/2026`, `LBK 427/2026`), with
   **zero** synthetic placeholder section IDs:
   - `T = 2026-12-10` (corpus snapshot): `0 / 30` staged target subsections active;
     **30** staged future-obligation references (`esap_inconsistent_2026_12_10`).
   - `T = 2027-01-01` (`§ 22, stk. 9`): `Lov om finansiel virksomhed` (`A20260043229`,
     `LBK 432/2026`) `§ 2, stk. 1` (enacted by `§ 1, nr. 5`; cited in active `§ 373, stk. 1`
     via `§ 1, nr. 121`) enters into force; faults drop **`30 → 29`**.
   - `T = 2028-01-10` (`§ 22, stk. 11`): `Investeringsforeningsloven` (`A20260044529`,
     `LBK 445/2026`) `§ 102, stk. 6`, `§ 103, stk. 6`, `§ 108 b, stk. 1`, and `§ 108 b, stk. 3`
     (enacted by `§ 3, nr. 35, 38 og 39`; cited in active `§ 190, stk. 1, 2. pkt.` via `§ 3, nr. 57`)
     enter into force; faults drop **`29 → 25`**.
   - `T = 2030-01-10` (`§ 22, stk. 12`): all **25** remaining staged ESAP obligations across
     `LBK 432/2026` (8), `LBK 468/2026` (2), `LBK 467/2026` (9), and `LBK 427/2026` (6)
     enter into force; faults drop **`25 → 0`** (`esap_consistent_2030_01_10`).
   *(Note: `A20260046729 § 266, stk. 1, nr. 1` also contains an out-of-range citation to
   `§ 80, stk. 6`; direct inspection of `LOV 712/2025 § 5, nr. 26` verifies that `§ 80, stk. 6`
   was NOT introduced by `LOV 712/2025` and is therefore excluded from the ESAP timeline.)*

2. **Repeal Blast-Radius Concrete Witnesses (`Sundhedsloven § 157` & `Selskabsloven § 211`):**
   - `Sundhedsloven § 157` (`A20260089629`, repealed effective `2026-01-01` by `LOV 1760/2025`):
     encodes all **17** edges across all **6** citing instruments with exact `targetStk`s:
     `B20240019105` & `B20250129105` are shielded (`hasTransitionalSavings := true`, issued
     *i medfør af* `§ 157` per `LOV 1760/2025 § 8, stk. 3`), while **`A20230070329`**,
     **`A20260096829`**, **`B20250061905`** (issued under `§§ 152 a, 154`), and
     **`B20250171705`** (issued under `apotekerloven`) are unshielded metropolitan dependents
     (exact 4 deduplicated instruments; `§ 157, stk. 1` captured via `SecId.subsumes`).
   - `Selskabsloven § 211` (`A20250033129`, repealed effective `2025-01-01` by `LOV 1668/2024`):
     encodes all **3** citing `BEKH`s (`targetStk = 2`), explicitly tagging Greenlandic
     royal-decree orders `B20180062105` and `B20210270505` (`anordning nr. 486/2018`) as
     `jurisdiction := .gl`, leaving **`B20240053405`** as the sole metropolitan (`dk`)
     unshielded dependent.
-/

namespace DkTimeline

/-! ## Concrete Section IDs (100% Verbatim XML-Verified, Zero Synthetic Placeholders) -/

-- 2027-01-01 milestone (LOV 712/2025 § 22, stk. 9) — Lov om finansiel virksomhed (LBK 432/2026)
def secFil2_1 : SecId := { accn := "A20260043229", para := "2", stk := 1 }

-- 2028-01-10 milestone (LOV 712/2025 § 22, stk. 11) — Investeringsforeningsloven (LBK 445/2026)
def secInv102_6  : SecId := { accn := "A20260044529", para := "102", stk := 6 }
def secInv103_6  : SecId := { accn := "A20260044529", para := "103", stk := 6 }
def secInv108b_1 : SecId := { accn := "A20260044529", para := "108 b", stk := 1 }
def secInv108b_3 : SecId := { accn := "A20260044529", para := "108 b", stk := 3 }

-- 2030-01-10 milestone (LOV 712/2025 § 22, stk. 12) — Lov om finansiel virksomhed (LBK 432/2026)
def secFil101a_8  : SecId := { accn := "A20260043229", para := "101 a", stk := 8 }
def secFil101a_10 : SecId := { accn := "A20260043229", para := "101 a", stk := 10 }
def secFil101k_1  : SecId := { accn := "A20260043229", para := "101 k", stk := 1 }
def secFil101k_2  : SecId := { accn := "A20260043229", para := "101 k", stk := 2 }
def secFil182g_1  : SecId := { accn := "A20260043229", para := "182 g", stk := 1 }
def secFil182g_2  : SecId := { accn := "A20260043229", para := "182 g", stk := 2 }
def secFil269f_1  : SecId := { accn := "A20260043229", para := "269 f", stk := 1 }
def secFil269f_2  : SecId := { accn := "A20260043229", para := "269 f", stk := 2 }

-- 2030-01-10 milestone (LOV 712/2025 § 22, stk. 12) — FAIF-loven (LBK 468/2026)
def secFaif66a_8  : SecId := { accn := "A20260046829", para := "66 a", stk := 8 }
def secFaif66a_10 : SecId := { accn := "A20260046829", para := "66 a", stk := 10 }

-- 2030-01-10 milestone (LOV 712/2025 § 22, stk. 12) — Fondsmæglerselskabsloven (LBK 467/2026)
def secFms49a_1  : SecId := { accn := "A20260046729", para := "49 a", stk := 1 }
def secFms49a_3  : SecId := { accn := "A20260046729", para := "49 a", stk := 3 }
def secFms106_3  : SecId := { accn := "A20260046729", para := "106", stk := 3 }
def secFms106_4  : SecId := { accn := "A20260046729", para := "106", stk := 4 }
def secFms106_5  : SecId := { accn := "A20260046729", para := "106", stk := 5 }
def secFms142a_1 : SecId := { accn := "A20260046729", para := "142 a", stk := 1 }
def secFms142a_2 : SecId := { accn := "A20260046729", para := "142 a", stk := 2 }
def secFms212a_1 : SecId := { accn := "A20260046729", para := "212 a", stk := 1 }
def secFms212a_2 : SecId := { accn := "A20260046729", para := "212 a", stk := 2 }

-- 2030-01-10 milestone (LOV 712/2025 § 22, stk. 12) — Firmapensionskasseloven (LBK 427/2026)
def secFpk57a_9  : SecId := { accn := "A20260042729", para := "57 a", stk := 9 }
def secFpk57a_10 : SecId := { accn := "A20260042729", para := "57 a", stk := 10 }
def secFpk57b_5  : SecId := { accn := "A20260042729", para := "57 b", stk := 5 }
def secFpk57b_6  : SecId := { accn := "A20260042729", para := "57 b", stk := 6 }
def secFpk58_5   : SecId := { accn := "A20260042729", para := "58", stk := 5 }
def secFpk58_6   : SecId := { accn := "A20260042729", para := "58", stk := 6 }

-- Repealed benchmark whole-paragraph targets (`stk := 0` subsumes all `stk > 0` via `SecId.subsumes`)
def secSundhed157 : SecId := { accn := "A20260089629", para := "157", stk := 0 }
def secSelskab211 : SecId := { accn := "A20250033129", para := "211", stk := 0 }

/-! ## Complete ESAP (`LOV nr. 712/2025`) Formal Timeline (30 Staged Sections, 30 Penal Edges) -/

def esapTimeline : LawTimeline :=
  { sections := [
      -- 2027-01-01 staged obligation (§ 22, stk. 9) — 1 section
      { sec := secFil2_1, enactedIn := "LOV 712/2025 § 1, nr. 5 (jf. § 22, stk. 9)",
        entersIntoForce := t2027_01_01, repealedAt := none },
      -- 2028-01-10 staged ESAP obligations (§ 22, stk. 11) — 4 sections
      { sec := secInv102_6,  enactedIn := "LOV 712/2025 § 3, nr. 35 (jf. § 22, stk. 11)",
        entersIntoForce := t2028_01_10, repealedAt := none },
      { sec := secInv103_6,  enactedIn := "LOV 712/2025 § 3, nr. 38 (jf. § 22, stk. 11)",
        entersIntoForce := t2028_01_10, repealedAt := none },
      { sec := secInv108b_1, enactedIn := "LOV 712/2025 § 3, nr. 39 (jf. § 22, stk. 11)",
        entersIntoForce := t2028_01_10, repealedAt := none },
      { sec := secInv108b_3, enactedIn := "LOV 712/2025 § 3, nr. 39 (jf. § 22, stk. 11)",
        entersIntoForce := t2028_01_10, repealedAt := none },
      -- 2030-01-10 staged ESAP obligations (§ 22, stk. 12) — 25 sections
      -- (a) Lov om finansiel virksomhed (8)
      { sec := secFil101a_8,  enactedIn := "LOV 712/2025 § 1, nr. 38 (jf. § 22, stk. 12)",
        entersIntoForce := t2030_01_10, repealedAt := none },
      { sec := secFil101a_10, enactedIn := "LOV 712/2025 § 1, nr. 38 (jf. § 22, stk. 12)",
        entersIntoForce := t2030_01_10, repealedAt := none },
      { sec := secFil101k_1,  enactedIn := "LOV 712/2025 § 1, nr. 39 (jf. § 22, stk. 12)",
        entersIntoForce := t2030_01_10, repealedAt := none },
      { sec := secFil101k_2,  enactedIn := "LOV 712/2025 § 1, nr. 39 (jf. § 22, stk. 12)",
        entersIntoForce := t2030_01_10, repealedAt := none },
      { sec := secFil182g_1,  enactedIn := "LOV 712/2025 § 1, nr. 78 (jf. § 22, stk. 12)",
        entersIntoForce := t2030_01_10, repealedAt := none },
      { sec := secFil182g_2,  enactedIn := "LOV 712/2025 § 1, nr. 78 (jf. § 22, stk. 12)",
        entersIntoForce := t2030_01_10, repealedAt := none },
      { sec := secFil269f_1,  enactedIn := "LOV 712/2025 § 1, nr. 95 (jf. § 22, stk. 12)",
        entersIntoForce := t2030_01_10, repealedAt := none },
      { sec := secFil269f_2,  enactedIn := "LOV 712/2025 § 1, nr. 95 (jf. § 22, stk. 12)",
        entersIntoForce := t2030_01_10, repealedAt := none },
      -- (b) FAIF-loven (2)
      { sec := secFaif66a_8,  enactedIn := "LOV 712/2025 § 2, nr. 44 (jf. § 22, stk. 12)",
        entersIntoForce := t2030_01_10, repealedAt := none },
      { sec := secFaif66a_10, enactedIn := "LOV 712/2025 § 2, nr. 44 (jf. § 22, stk. 12)",
        entersIntoForce := t2030_01_10, repealedAt := none },
      -- (c) Fondsmæglerselskabsloven (9)
      { sec := secFms49a_1,   enactedIn := "LOV 712/2025 § 5, nr. 8 (jf. § 22, stk. 12)",
        entersIntoForce := t2030_01_10, repealedAt := none },
      { sec := secFms49a_3,   enactedIn := "LOV 712/2025 § 5, nr. 8 (jf. § 22, stk. 12)",
        entersIntoForce := t2030_01_10, repealedAt := none },
      { sec := secFms106_3,   enactedIn := "LOV 712/2025 § 5, nr. 12 (jf. § 22, stk. 12)",
        entersIntoForce := t2030_01_10, repealedAt := none },
      { sec := secFms106_4,   enactedIn := "LOV 712/2025 § 5, nr. 12 (jf. § 22, stk. 12)",
        entersIntoForce := t2030_01_10, repealedAt := none },
      { sec := secFms106_5,   enactedIn := "LOV 712/2025 § 5, nr. 12 (jf. § 22, stk. 12)",
        entersIntoForce := t2030_01_10, repealedAt := none },
      { sec := secFms142a_1,  enactedIn := "LOV 712/2025 § 5, nr. 13 (jf. § 22, stk. 12)",
        entersIntoForce := t2030_01_10, repealedAt := none },
      { sec := secFms142a_2,  enactedIn := "LOV 712/2025 § 5, nr. 13 (jf. § 22, stk. 12)",
        entersIntoForce := t2030_01_10, repealedAt := none },
      { sec := secFms212a_1,  enactedIn := "LOV 712/2025 § 5, nr. 18 (jf. § 22, stk. 12)",
        entersIntoForce := t2030_01_10, repealedAt := none },
      { sec := secFms212a_2,  enactedIn := "LOV 712/2025 § 5, nr. 18 (jf. § 22, stk. 12)",
        entersIntoForce := t2030_01_10, repealedAt := none },
      -- (d) Firmapensionskasseloven (6)
      { sec := secFpk57a_9,   enactedIn := "LOV 712/2025 § 7, nr. 3 (jf. § 22, stk. 12)",
        entersIntoForce := t2030_01_10, repealedAt := none },
      { sec := secFpk57a_10,  enactedIn := "LOV 712/2025 § 7, nr. 3 (jf. § 22, stk. 12)",
        entersIntoForce := t2030_01_10, repealedAt := none },
      { sec := secFpk57b_5,   enactedIn := "LOV 712/2025 § 7, nr. 4 (jf. § 22, stk. 12)",
        entersIntoForce := t2030_01_10, repealedAt := none },
      { sec := secFpk57b_6,   enactedIn := "LOV 712/2025 § 7, nr. 4 (jf. § 22, stk. 12)",
        entersIntoForce := t2030_01_10, repealedAt := none },
      { sec := secFpk58_5,    enactedIn := "LOV 712/2025 § 7, nr. 5 (jf. § 22, stk. 12)",
        entersIntoForce := t2030_01_10, repealedAt := none },
      { sec := secFpk58_6,    enactedIn := "LOV 712/2025 § 7, nr. 5 (jf. § 22, stk. 12)",
        entersIntoForce := t2030_01_10, repealedAt := none }
    ]
    edges := [
      -- 1. Lov om finansiel virksomhed LBK 432/2026 (af 16/04/2026) § 373, stk. 1 (1 edge -> 2027-01-01)
      { sourceAccn := "A20260043229", sourceSite := "§ 373, stk. 1", kind := .penalClause,
        target := secFil2_1, citationActiveFrom := 20260416, citationRepealedAt := none,
        hasTransitionalSavings := false },
      -- 2. Investeringsforeningsloven LBK 445/2026 (af 17/04/2026) § 190, stk. 1, 2. pkt. (4 edges -> 2028-01-10)
      { sourceAccn := "A20260044529", sourceSite := "§ 190, stk. 1", kind := .penalClause,
        target := secInv102_6, citationActiveFrom := 20260417, citationRepealedAt := none,
        hasTransitionalSavings := false },
      { sourceAccn := "A20260044529", sourceSite := "§ 190, stk. 1", kind := .penalClause,
        target := secInv103_6, citationActiveFrom := 20260417, citationRepealedAt := none,
        hasTransitionalSavings := false },
      { sourceAccn := "A20260044529", sourceSite := "§ 190, stk. 1", kind := .penalClause,
        target := secInv108b_1, citationActiveFrom := 20260417, citationRepealedAt := none,
        hasTransitionalSavings := false },
      { sourceAccn := "A20260044529", sourceSite := "§ 190, stk. 1", kind := .penalClause,
        target := secInv108b_3, citationActiveFrom := 20260417, citationRepealedAt := none,
        hasTransitionalSavings := false },
      -- 3. Lov om finansiel virksomhed LBK 432/2026 § 373, stk. 2, 1. pkt. (8 edges -> 2030-01-10)
      { sourceAccn := "A20260043229", sourceSite := "§ 373, stk. 2", kind := .penalClause,
        target := secFil101a_8, citationActiveFrom := 20260416, citationRepealedAt := none,
        hasTransitionalSavings := false },
      { sourceAccn := "A20260043229", sourceSite := "§ 373, stk. 2", kind := .penalClause,
        target := secFil101a_10, citationActiveFrom := 20260416, citationRepealedAt := none,
        hasTransitionalSavings := false },
      { sourceAccn := "A20260043229", sourceSite := "§ 373, stk. 2", kind := .penalClause,
        target := secFil101k_1, citationActiveFrom := 20260416, citationRepealedAt := none,
        hasTransitionalSavings := false },
      { sourceAccn := "A20260043229", sourceSite := "§ 373, stk. 2", kind := .penalClause,
        target := secFil101k_2, citationActiveFrom := 20260416, citationRepealedAt := none,
        hasTransitionalSavings := false },
      { sourceAccn := "A20260043229", sourceSite := "§ 373, stk. 2", kind := .penalClause,
        target := secFil182g_1, citationActiveFrom := 20260416, citationRepealedAt := none,
        hasTransitionalSavings := false },
      { sourceAccn := "A20260043229", sourceSite := "§ 373, stk. 2", kind := .penalClause,
        target := secFil182g_2, citationActiveFrom := 20260416, citationRepealedAt := none,
        hasTransitionalSavings := false },
      { sourceAccn := "A20260043229", sourceSite := "§ 373, stk. 2", kind := .penalClause,
        target := secFil269f_1, citationActiveFrom := 20260416, citationRepealedAt := none,
        hasTransitionalSavings := false },
      { sourceAccn := "A20260043229", sourceSite := "§ 373, stk. 2", kind := .penalClause,
        target := secFil269f_2, citationActiveFrom := 20260416, citationRepealedAt := none,
        hasTransitionalSavings := false },
      -- 4. FAIF-loven LBK 468/2026 (af 26/04/2026) § 190, stk. 2 (2 edges -> 2030-01-10)
      { sourceAccn := "A20260046829", sourceSite := "§ 190, stk. 2", kind := .penalClause,
        target := secFaif66a_8, citationActiveFrom := 20260426, citationRepealedAt := none,
        hasTransitionalSavings := false },
      { sourceAccn := "A20260046829", sourceSite := "§ 190, stk. 2", kind := .penalClause,
        target := secFaif66a_10, citationActiveFrom := 20260426, citationRepealedAt := none,
        hasTransitionalSavings := false },
      -- 5. Fondsmæglerselskabsloven LBK 467/2026 (af 26/04/2026) § 266, stk. 1, nr. 1 (9 edges -> 2030-01-10)
      { sourceAccn := "A20260046729", sourceSite := "§ 266, stk. 1, nr. 1", kind := .penalClause,
        target := secFms49a_1, citationActiveFrom := 20260426, citationRepealedAt := none,
        hasTransitionalSavings := false },
      { sourceAccn := "A20260046729", sourceSite := "§ 266, stk. 1, nr. 1", kind := .penalClause,
        target := secFms49a_3, citationActiveFrom := 20260426, citationRepealedAt := none,
        hasTransitionalSavings := false },
      { sourceAccn := "A20260046729", sourceSite := "§ 266, stk. 1, nr. 1", kind := .penalClause,
        target := secFms106_3, citationActiveFrom := 20260426, citationRepealedAt := none,
        hasTransitionalSavings := false },
      { sourceAccn := "A20260046729", sourceSite := "§ 266, stk. 1, nr. 1", kind := .penalClause,
        target := secFms106_4, citationActiveFrom := 20260426, citationRepealedAt := none,
        hasTransitionalSavings := false },
      { sourceAccn := "A20260046729", sourceSite := "§ 266, stk. 1, nr. 1", kind := .penalClause,
        target := secFms106_5, citationActiveFrom := 20260426, citationRepealedAt := none,
        hasTransitionalSavings := false },
      { sourceAccn := "A20260046729", sourceSite := "§ 266, stk. 1, nr. 1", kind := .penalClause,
        target := secFms142a_1, citationActiveFrom := 20260426, citationRepealedAt := none,
        hasTransitionalSavings := false },
      { sourceAccn := "A20260046729", sourceSite := "§ 266, stk. 1, nr. 1", kind := .penalClause,
        target := secFms142a_2, citationActiveFrom := 20260426, citationRepealedAt := none,
        hasTransitionalSavings := false },
      { sourceAccn := "A20260046729", sourceSite := "§ 266, stk. 1, nr. 1", kind := .penalClause,
        target := secFms212a_1, citationActiveFrom := 20260426, citationRepealedAt := none,
        hasTransitionalSavings := false },
      { sourceAccn := "A20260046729", sourceSite := "§ 266, stk. 1, nr. 1", kind := .penalClause,
        target := secFms212a_2, citationActiveFrom := 20260426, citationRepealedAt := none,
        hasTransitionalSavings := false },
      -- 6. Firmapensionskasseloven LBK 427/2026 (af 06/04/2026) § 117, stk. 3 (6 edges -> 2030-01-10)
      { sourceAccn := "A20260042729", sourceSite := "§ 117, stk. 3", kind := .penalClause,
        target := secFpk57a_9, citationActiveFrom := 20260406, citationRepealedAt := none,
        hasTransitionalSavings := false },
      { sourceAccn := "A20260042729", sourceSite := "§ 117, stk. 3", kind := .penalClause,
        target := secFpk57a_10, citationActiveFrom := 20260406, citationRepealedAt := none,
        hasTransitionalSavings := false },
      { sourceAccn := "A20260042729", sourceSite := "§ 117, stk. 3", kind := .penalClause,
        target := secFpk57b_5, citationActiveFrom := 20260406, citationRepealedAt := none,
        hasTransitionalSavings := false },
      { sourceAccn := "A20260042729", sourceSite := "§ 117, stk. 3", kind := .penalClause,
        target := secFpk57b_6, citationActiveFrom := 20260406, citationRepealedAt := none,
        hasTransitionalSavings := false },
      { sourceAccn := "A20260042729", sourceSite := "§ 117, stk. 3", kind := .penalClause,
        target := secFpk58_5, citationActiveFrom := 20260406, citationRepealedAt := none,
        hasTransitionalSavings := false },
      { sourceAccn := "A20260042729", sourceSite := "§ 117, stk. 3", kind := .penalClause,
        target := secFpk58_6, citationActiveFrom := 20260406, citationRepealedAt := none,
        hasTransitionalSavings := false }
    ] }

/-! ## Kernel-Verified ESAP Milestone Progression (`30 → 29 → 25 → 0`) -/

/-- At `2026-12-10`: `0 / 30` staged ESAP sections are active, and all `30` penal citations are premature. -/
theorem esap_active_sections_2026_12_10 :
    (esapTimeline.stateAt t2026_12_10).activeSections.length = 0 := by decide

theorem esap_faults_2026_12_10 :
    (prematurePenalFaults esapTimeline t2026_12_10).length = 30 := by decide

/-- At `2027-01-01`: `Lov om finansiel virksomhed § 2, stk. 1` activates (`§ 22, stk. 9`);
    active sections rise `0 → 1` and premature penal faults drop `30 → 29`. -/
theorem esap_active_sections_2027_01_01 :
    (esapTimeline.stateAt t2027_01_01).activeSections.length = 1 := by decide

theorem esap_faults_2027_01_01 :
    (prematurePenalFaults esapTimeline t2027_01_01).length = 29 := by decide

/-- At `2028-01-10`: all 4 `Investeringsforeningsloven` ESAP obligations activate (`§ 22, stk. 11`);
    active sections rise `1 → 5` and premature penal faults drop `29 → 25`. -/
theorem esap_active_sections_2028_01_10 :
    (esapTimeline.stateAt t2028_01_10).activeSections.length = 5 := by decide

theorem esap_faults_2028_01_10 :
    (prematurePenalFaults esapTimeline t2028_01_10).length = 25 := by decide

/-- At `2030-01-10`: all 25 remaining ESAP obligations activate (`§ 22, stk. 12`, total `30` active),
    and premature penal faults drop `25 → 0`! -/
theorem esap_active_sections_2030_01_10 :
    (esapTimeline.stateAt t2030_01_10).activeSections.length = 30 := by decide

theorem esap_faults_2030_01_10 :
    prematurePenalFaults esapTimeline t2030_01_10 = [] := by decide

/-- Combining the general theorem `no_premature_penal_activation` with the kernel check at `2030-01-10`
    yields a universal proof that EVERY active penal citation in `esapTimeline` targets an active
    obligation on `2030-01-10`. -/
theorem esap_consistent_2030_01_10 :
    ∀ e ∈ esapTimeline.edges,
      e.kind = .penalClause →
      e.edgeActiveAt t2030_01_10 = true →
      esapTimeline.sectionActiveAt t2030_01_10 e.target = true :=
  (no_premature_penal_activation esapTimeline t2030_01_10).mp esap_faults_2030_01_10

/-- Formal contradiction proof: `esapTimeline` FAILS timeline consistency on `2026-12-10`! -/
theorem esap_inconsistent_2026_12_10 :
    ¬ (∀ e ∈ esapTimeline.edges,
        e.kind = .penalClause →
        e.edgeActiveAt t2026_12_10 = true →
        esapTimeline.sectionActiveAt t2026_12_10 e.target = true) := by
  intro hAll
  have hEmpty := (no_premature_penal_activation esapTimeline t2026_12_10).mpr hAll
  have hLen := esap_faults_2026_12_10
  rw [hEmpty] at hLen
  exact Nat.noConfusion hLen

/-! ## Concrete Repeal Blast-Radius Witnesses (`Sundhedsloven § 157` & `Selskabsloven § 211`) -/

/-- Exact 1-to-1 witness timeline matching raw XML and `blast_radius.py`:
    - `Sundhedsloven § 157` (`A20260089629`, repealed `2026-01-01` by `LOV 1760/2025`):
      all 17 external citation edges across all 6 citing instruments, with exact `targetStk`s.
      `B20240019105` & `B20250129105` are shielded by `LOV 1760/2025 § 8, stk. 3`
      (*"Regler udstedt i medfør af §§ 157 og 157 a ... forbliver i kraft"*);
      `A20230070329`, `A20260096829`, `B20250061905` (issued under `§§ 152 a, 154`), and
      `B20250171705` (issued under `apotekerloven`) are unshielded metropolitan dependents.
    - `Selskabsloven § 211` (`A20250033129`, repealed `2025-01-01` by `LOV 1668/2024`):
      all 3 citing `BEKH`s targeting `§ 211, stk. 2`, with `B20180062105` and `B20210270505`
      explicitly tagged `jurisdiction := .gl` (`anordning nr. 486/2018` for Greenland), leaving
      `B20240053405` as the sole metropolitan (`dk`) unshielded dependent. -/
def repealBlastTimeline : LawTimeline :=
  { sections := [
      { sec := secSundhed157, enactedIn := "Sundhedsloven (repealed by LOV 1760/2025 § 8, stk. 1)",
        entersIntoForce := 20070101, repealedAt := some 20260101 },
      { sec := secSelskab211, enactedIn := "Selskabsloven (repealed by LOV 1668/2024 § 17, stk. 1)",
        entersIntoForce := 20100301, repealedAt := some 20250101 }
    ]
    edges := [
      -- === Sundhedsloven § 157: SHIELDED BEKHs (issued i medfør af § 157, saved by LOV 1760/2025 § 8, stk. 3) ===
      -- B20240019105 (BEK 191/2024): Indledning enabling (§ 157, stk. 5, 8, 11, 14) + body refs
      { sourceAccn := "B20240019105", sourceSite := "Indledning (hjemmel)", kind := .enablingIndledning,
        target := { accn := "A20260089629", para := "157", stk := 5 },
        citationActiveFrom := 20240227, citationRepealedAt := none, hasTransitionalSavings := true, jurisdiction := .dk },
      { sourceAccn := "B20240019105", sourceSite := "Indledning (hjemmel)", kind := .enablingIndledning,
        target := { accn := "A20260089629", para := "157", stk := 8 },
        citationActiveFrom := 20240227, citationRepealedAt := none, hasTransitionalSavings := true, jurisdiction := .dk },
      { sourceAccn := "B20240019105", sourceSite := "Indledning (hjemmel)", kind := .enablingIndledning,
        target := { accn := "A20260089629", para := "157", stk := 11 },
        citationActiveFrom := 20240227, citationRepealedAt := none, hasTransitionalSavings := true, jurisdiction := .dk },
      { sourceAccn := "B20240019105", sourceSite := "Indledning (hjemmel)", kind := .enablingIndledning,
        target := { accn := "A20260089629", para := "157", stk := 14 },
        citationActiveFrom := 20240227, citationRepealedAt := none, hasTransitionalSavings := true, jurisdiction := .dk },
      { sourceAccn := "B20240019105", sourceSite := "§ 3, stk. 1", kind := .operativeBody,
        target := { accn := "A20260089629", para := "157", stk := 1 },
        citationActiveFrom := 20240227, citationRepealedAt := none, hasTransitionalSavings := true, jurisdiction := .dk },
      { sourceAccn := "B20240019105", sourceSite := "§ 3, stk. 3", kind := .operativeBody,
        target := { accn := "A20260089629", para := "157", stk := 10 },
        citationActiveFrom := 20240227, citationRepealedAt := none, hasTransitionalSavings := true, jurisdiction := .dk },
      { sourceAccn := "B20240019105", sourceSite := "§ 3, stk. 4", kind := .operativeBody,
        target := { accn := "A20260089629", para := "157", stk := 10 },
        citationActiveFrom := 20240227, citationRepealedAt := none, hasTransitionalSavings := true, jurisdiction := .dk },
      { sourceAccn := "B20240019105", sourceSite := "§ 6, stk. 1", kind := .operativeBody,
        target := { accn := "A20260089629", para := "157", stk := 2 },
        citationActiveFrom := 20240227, citationRepealedAt := none, hasTransitionalSavings := true, jurisdiction := .dk },
      { sourceAccn := "B20240019105", sourceSite := "§ 6, stk. 3", kind := .operativeBody,
        target := { accn := "A20260089629", para := "157", stk := 2 },
        citationActiveFrom := 20240227, citationRepealedAt := none, hasTransitionalSavings := true, jurisdiction := .dk },
      { sourceAccn := "B20240019105", sourceSite := "§ 6, stk. 4", kind := .operativeBody,
        target := { accn := "A20260089629", para := "157", stk := 2 },
        citationActiveFrom := 20240227, citationRepealedAt := none, hasTransitionalSavings := true, jurisdiction := .dk },
      { sourceAccn := "B20240019105", sourceSite := "§ 7, stk. 1", kind := .operativeBody,
        target := { accn := "A20260089629", para := "157", stk := 3 },
        citationActiveFrom := 20240227, citationRepealedAt := none, hasTransitionalSavings := true, jurisdiction := .dk },
      -- B20250129105 (BEK 1291/2025): Indledning enabling (§ 157, stk. 14)
      { sourceAccn := "B20250129105", sourceSite := "Indledning (hjemmel)", kind := .enablingIndledning,
        target := { accn := "A20260089629", para := "157", stk := 14 },
        citationActiveFrom := 20251030, citationRepealedAt := none, hasTransitionalSavings := true, jurisdiction := .dk },
      -- === Sundhedsloven § 157: UNSHIELDED METROPOLITAN DEPENDENTS (4 distinct instruments, 5 edges) ===
      -- A20230070329 (Apotekerloven LBK 703/2023 § 71 b, stk. 1 -> § 157)
      { sourceAccn := "A20230070329", sourceSite := "§ 71 b, stk. 1", kind := .operativeBody,
        target := { accn := "A20260089629", para := "157", stk := 0 },
        citationActiveFrom := 20230526, citationRepealedAt := none, hasTransitionalSavings := false, jurisdiction := .dk },
      -- A20260096829 (Medicinsk cannabis LBK 968/2026 § 56, stk. 2 -> § 157, stk. 1)
      { sourceAccn := "A20260096829", sourceSite := "§ 56, stk. 2", kind := .operativeBody,
        target := { accn := "A20260089629", para := "157", stk := 1 },
        citationActiveFrom := 20261019, citationRepealedAt := none, hasTransitionalSavings := false, jurisdiction := .dk },
      -- B20250061905 (BEK 619/2025, issued under §§ 152 a, 154 — NOT § 157! 2 operative edges)
      { sourceAccn := "B20250061905", sourceSite := "§ 7, stk. 1", kind := .operativeBody,
        target := { accn := "A20260089629", para := "157", stk := 0 },
        citationActiveFrom := 20250602, citationRepealedAt := none, hasTransitionalSavings := false, jurisdiction := .dk },
      { sourceAccn := "B20250061905", sourceSite := "§ 7, stk. 2", kind := .operativeBody,
        target := { accn := "A20260089629", para := "157", stk := 0 },
        citationActiveFrom := 20250602, citationRepealedAt := none, hasTransitionalSavings := false, jurisdiction := .dk },
      -- B20250171705 (BEK 1717/2025, issued under apotekerloven — NOT § 157!)
      { sourceAccn := "B20250171705", sourceSite := "§ 36, stk. 2", kind := .operativeBody,
        target := { accn := "A20260089629", para := "157", stk := 0 },
        citationActiveFrom := 20251218, citationRepealedAt := none, hasTransitionalSavings := false, jurisdiction := .dk },
      -- === Selskabsloven § 211: 2 GREENLANDIC ROYAL-DECREE ORDERS + 1 METROPOLITAN BEKH ===
      -- B20180062105 (BEK 621/2018 for Grønland, anordning nr. 486/2018)
      { sourceAccn := "B20180062105", sourceSite := "Indledning (hjemmel)", kind := .enablingIndledning,
        target := { accn := "A20250033129", para := "211", stk := 2 },
        citationActiveFrom := 20180529, citationRepealedAt := none, hasTransitionalSavings := false, jurisdiction := .gl },
      -- B20210270505 (BEK 2705/2021 for Grønland, anordning nr. 486/2018 & 2624/2021)
      { sourceAccn := "B20210270505", sourceSite := "Indledning (hjemmel)", kind := .enablingIndledning,
        target := { accn := "A20250033129", para := "211", stk := 2 },
        citationActiveFrom := 20211228, citationRepealedAt := none, hasTransitionalSavings := false, jurisdiction := .gl },
      -- B20240053405 (BEK 534/2024, metropolitan Denmark)
      { sourceAccn := "B20240053405", sourceSite := "Indledning (hjemmel)", kind := .enablingIndledning,
        target := { accn := "A20250033129", para := "211", stk := 2 },
        citationActiveFrom := 20240528, citationRepealedAt := none, hasTransitionalSavings := false, jurisdiction := .dk }
    ] }

/-- Kernel-verified unshielded metropolitan blast radius for `Sundhedsloven § 157` on `2026-12-10`:
    captures all 4 unshielded metropolitan dependents (deduplicating `B20250061905`'s 2 edges and
    matching `A20260096829`'s `§ 157, stk. 1` via `SecId.subsumes`) while shielding both
    transitionally saved `§ 157`-hjemmel `BEKH`s (`B20240019105`, `B20250129105`). -/
theorem sundhedsloven_157_blast_radius :
    blastRadiusInstruments repealBlastTimeline t2026_12_10 secSundhed157 =
      ["A20230070329", "A20260096829", "B20250061905", "B20250171705"] := by decide

/-- Pre-repeal safety witness: on `2025-12-31` (one day before `LOV 1760/2025` repealed `§ 157`),
    `Sundhedsloven § 157` was still active and its repeal blast radius is provably empty. -/
theorem sundhedsloven_157_pre_repeal_empty :
    blastRadiusAt repealBlastTimeline 20251231 secSundhed157 = [] := by decide

/-- Kernel-verified unshielded metropolitan blast radius for `Selskabsloven § 211` on `2026-12-10`:
    captures `B20240053405` (`targetStk = 2` via `SecId.subsumes`) while excluding both
    Greenlandic royal-decree orders (`B20180062105`, `B20210270505`). -/
theorem selskabsloven_211_blast_radius :
    blastRadiusInstruments repealBlastTimeline t2026_12_10 secSelskab211 =
      ["B20240053405"] := by decide

end DkTimeline
