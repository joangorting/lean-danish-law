import DkLaw.Basic

namespace DkLaw.D.B20260121505
open DkLaw

def law : Law :=
  ⟨"B20260121505", "/eli/lta/2026/1215", "BEKH",
   "Bekendtgørelse om kompensation til kommuner som taber uforholdsmæssigt ved fastfrysning af den kommunale medfinansiering for 2025 i 2026", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 6, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 2, stk. 4", "2", 3⟩, ⟨"§ 2, stk. 5", "2", 4⟩, ⟨"§ 2, stk. 5", "2", 1⟩, ⟨"§ 2, stk. 6", "2", 5⟩, ⟨"§ 3, stk. 1", "2", 6⟩, ⟨"§ 3, stk. 2", "2", 6⟩, ⟨"§ 3, stk. 3", "2", 6⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260121505
