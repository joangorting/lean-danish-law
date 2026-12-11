import DkRules

/-!
# Exhaustive Axiom Audit for DkRules (Track 3 — Phase C)

Prints the exact axiom dependencies of EVERY SINGLE theorem in `DkRules` (100% coverage).
All theorems MUST depend ONLY on standard Lean 4 axioms (`[propext, Classical.choice, Quot.sound]`,
or the empty set `[]`), with ZERO `sorryAx` and ZERO `Lean.ofReduceBool` (`native_decide`).
-/

-- Indexation (§ 20) (16 theorems)
#print axioms DkRules.Indexation.reguleringstal2026_eq
#print axioms DkRules.Indexation.reguleringstalFor?_2026
#print axioms DkRules.Indexation.reguleringstalFor?_out_of_range
#print axioms DkRules.Indexation.reguleringstal2025_eq
#print axioms DkRules.Indexation.reguleringstal2024_eq
#print axioms DkRules.Indexation.regulate20_dvd_100
#print axioms DkRules.Indexation.regulate20_mono_base
#print axioms DkRules.Indexation.regulate20_mono_reg
#print axioms DkRules.Indexation.personfradrag2026_eq
#print axioms DkRules.Indexation.kapitalGr2026_eq
#print axioms DkRules.Indexation.mellemskatGr2026_eq
#print axioms DkRules.Indexation.topskatGr2026_eq
#print axioms DkRules.Indexation.boerneAftrapGr2026_eq
#print axioms DkRules.Indexation.toptopskatGr2026_eq
#print axioms DkRules.Indexation.aktieGr2026_eq
#print axioms DkRules.Indexation.bracket_ordering_2026

-- Personskatteloven (2026 & Married § 10, stk. 2 & Capital § 19, stk. 2) (25 theorems)
#print axioms DkRules.Personskat.sub_step
#print axioms DkRules.Personskat.bracket_step
#print axioms DkRules.Personskat.totalPersonalTax_zero
#print axioms DkRules.Personskat.effMellemPersBps_skatteloft
#print axioms DkRules.Personskat.effMellemKapBps_skatteloft
#print axioms DkRules.Personskat.skatteloft_binds_iff_2026
#print axioms DkRules.Personskat.totalPersonalTax_step
#print axioms DkRules.Personskat.totalPersonalTax_mono
#print axioms DkRules.Personskat.marginalTaxRateBps_mono
#print axioms DkRules.Personskat.marginalTaxRate_region1
#print axioms DkRules.Personskat.marginalTaxRate_region2
#print axioms DkRules.Personskat.marginalTaxRate_region3
#print axioms DkRules.Personskat.marginalTaxRate_region4
#print axioms DkRules.Personskat.marginalTaxRate_region5
#print axioms DkRules.Personskat.marginalTaxRate_bounds_general
#print axioms DkRules.Personskat.marginalTaxRate_2026_bounds
#print axioms DkRules.Personskat.personskat_no_cliff_2026
#print axioms DkRules.Personskat.kapitalMellemskatNet_zero_of_le
#print axioms DkRules.Personskat.kapitalMellemskatNet_mono_k
#print axioms DkRules.Personskat.kapitalMellemskatNet_step_k_le
#print axioms DkRules.Personskat.totalCapitalMarginalRate_2026_le_4200
#print axioms DkRules.Personskat.marriedCoupleTax_le_unmarried
#print axioms DkRules.Personskat.marriedCoupleTax_eq_unmarried_of_both_ge
#print axioms DkRules.Personskat.marriedCoupleTax_step_left
#print axioms DkRules.Personskat.marriedCoupleTax_secondary_earner_first_krone

-- Børne- og ungeydelse (§ 1, § 1 a, § 4, § 5) (19 theorems)
#print axioms DkRules.Boerneydelse.mod24_eliminates_split_rounding_anomaly
#print axioms DkRules.Boerneydelse.mod12_not_mod24_monthly_split_anomaly
#print axioms DkRules.Boerneydelse.mod12_not_mod24_quarterly_split_anomaly
#print axioms DkRules.Boerneydelse.base2011_age3to6_quarterly_split_anomaly
#print axioms DkRules.Boerneydelse.ungeydelse_2025_monthly_split_anomaly
#print axioms DkRules.Boerneydelse.boerneydelse_2026_all_dvd_24
#print axioms DkRules.Boerneydelse.netBenefitExact_le_gross
#print axioms DkRules.Boerneydelse.netBenefitExact_antitone
#print axioms DkRules.Boerneydelse.netBenefitExact_zero_iff
#print axioms DkRules.Boerneydelse.netBenefitExact_zero_of_ge
#print axioms DkRules.Boerneydelse.marginal_phaseout_le_200
#print axioms DkRules.Boerneydelse.marginal_phaseout_zero_below
#print axioms DkRules.Boerneydelse.marginal_phaseout_zero_above
#print axioms DkRules.Boerneydelse.marginal_phaseout_exact_active
#print axioms DkRules.Boerneydelse.boerneydelse_exhausted_before_toptopskat_2026
#print axioms DkRules.Boerneydelse.netBenefitWithAldersopsparing_zero
#print axioms DkRules.Boerneydelse.netBenefitWithAldersopsparing_mono_aldersopsparing
#print axioms DkRules.Boerneydelse.childAnnual2026_le_21480
#print axioms DkRules.Boerneydelse.grossAnnual2026_shared_three_le_32632

-- Boligstøtte (§§ 12, 14, 21, 22, 23, 24, 33, 72) (23 theorems)
#print axioms DkRules.Boligstoette.sikringIncomeThreshold_under30_comparison
#print axioms DkRules.Boligstoette.boligsikringPreCliff_le_max
#print axioms DkRules.Boligstoette.boligydelsePreCliff_le_max
#print axioms DkRules.Boligstoette.round12_dvd_12
#print axioms DkRules.Boligstoette.boligsikringFinal_dvd_12
#print axioms DkRules.Boligstoette.boligydelseFinal_dvd_12
#print axioms DkRules.Boligstoette.boligsikringPreCliff_antitone
#print axioms DkRules.Boligstoette.boligydelsePreCliff_antitone
#print axioms DkRules.Boligstoette.round12_mono
#print axioms DkRules.Boligstoette.applySection33_mono
#print axioms DkRules.Boligstoette.boligsikringFinal_antitone
#print axioms DkRules.Boligstoette.boligydelseFinal_antitone
#print axioms DkRules.Boligstoette.boligsikringPreCliff_marginal_le_1800
#print axioms DkRules.Boligstoette.boligydelsePreCliff_marginal_le_2250
#print axioms DkRules.Boligstoette.exists_section33_cliff_step
#print axioms DkRules.Boligstoette.section33_cliff_exists_any_rounding
#print axioms DkRules.Boligstoette.exists_mod12_minicliff_step
#print axioms DkRules.Boligstoette.boligsikring2026_zero_of_ge_687000
#print axioms DkRules.Boligstoette.boligydelse2026_zero_of_ge_850478
#print axioms DkRules.Boligstoette.boligsikring2026_section33_cliff_nearest
#print axioms DkRules.Boligstoette.boligydelse2026_section33_cliff_nearest
#print axioms DkRules.Boligstoette.boligsikring2003Base_section33_cliff_nearest
#print axioms DkRules.Boligstoette.boligydelse2003Base_section33_cliff_nearest

-- Combined Individual, Triple-Statute & Household EMTR (13 theorems)
#print axioms DkRules.CombinedEMTR.emtrTaxChild_2026_piecewise_bounds
#print axioms DkRules.CombinedEMTR.emtrTaxChild_2026_non_overlap
#print axioms DkRules.CombinedEMTR.disposableTaxChild_strictly_increasing_2026
#print axioms DkRules.CombinedEMTR.emtrTaxBolig_precliff_bounds_2026
#print axioms DkRules.CombinedEMTR.combined_boligsikring_exists_cliff_any_year_any_rounding
#print axioms DkRules.CombinedEMTR.combined_boligsikring_section33_cliff_2026
#print axioms DkRules.CombinedEMTR.combined_boligydelse_section33_cliff_2026
#print axioms DkRules.CombinedEMTR.combined_boligsikring_section24_minicliff_2026
#print axioms DkRules.CombinedEMTR.emtrTripleSikring_2026_sharp_ceiling
#print axioms DkRules.CombinedEMTR.emtrTripleYdelse_2026_sharp_ceiling
#print axioms DkRules.CombinedEMTR.couple_three_children_2026_no_toptopskat_overlap
#print axioms DkRules.CombinedEMTR.marriedCouple_tax_boligsikring_first_krone_wedge_2026
#print axioms DkRules.CombinedEMTR.marriedCouple_joint_boligsikring_cliff_at_zero_earner_2026
