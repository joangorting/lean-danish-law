import DkTimeline.Model
import DkTimeline.ESAP

-- Exhaustive `#print axioms` check across EVERY theorem in `DkTimeline.Model` and `DkTimeline.ESAP`

-- Model.lean theorems
#print axioms DkTimeline.SecId.subsumes_refl
#print axioms DkTimeline.SecId.subsumes_whole_para
#print axioms DkTimeline.sectionRepealedAtBool_eq_true_iff
#print axioms DkTimeline.mem_dedupGo
#print axioms DkTimeline.mem_dedup
#print axioms DkTimeline.nodup_dedupGo
#print axioms DkTimeline.nodup_dedup
#print axioms DkTimeline.no_premature_penal_activation
#print axioms DkTimeline.sectionActiveAt_false_of_all_future
#print axioms DkTimeline.premature_penal_detected_before_target_entry
#print axioms DkTimeline.premature_penal_resolves_after_target_entry
#print axioms DkTimeline.blast_radius_empty_when_not_repealed
#print axioms DkTimeline.blast_radius_empty_when_active
#print axioms DkTimeline.blast_radius_iff
#print axioms DkTimeline.blast_radius_complete
#print axioms DkTimeline.blast_radius_sound
#print axioms DkTimeline.blast_radius_instruments_nodup
#print axioms DkTimeline.blast_radius_instruments_complete
#print axioms DkTimeline.transitional_savings_shields_edge
#print axioms DkTimeline.territorial_order_excluded_from_metropolitan_blast_radius
#print axioms DkTimeline.blast_radius_subset_state_active_edges

-- ESAP.lean theorems
#print axioms DkTimeline.esap_active_sections_2026_12_10
#print axioms DkTimeline.esap_faults_2026_12_10
#print axioms DkTimeline.esap_active_sections_2027_01_01
#print axioms DkTimeline.esap_faults_2027_01_01
#print axioms DkTimeline.esap_active_sections_2028_01_10
#print axioms DkTimeline.esap_faults_2028_01_10
#print axioms DkTimeline.esap_active_sections_2030_01_10
#print axioms DkTimeline.esap_faults_2030_01_10
#print axioms DkTimeline.esap_consistent_2030_01_10
#print axioms DkTimeline.esap_inconsistent_2026_12_10
#print axioms DkTimeline.sundhedsloven_157_blast_radius
#print axioms DkTimeline.sundhedsloven_157_pre_repeal_empty
#print axioms DkTimeline.selskabsloven_211_blast_radius
