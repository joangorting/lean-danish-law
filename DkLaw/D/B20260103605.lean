import DkLaw.Basic

namespace DkLaw.D.B20260103605
open DkLaw

def law : Law :=
  ⟨"B20260103605", "/eli/lta/2026/1036", "BEKH",
   "Bekendtgørelse om tilladelser til at anvende radiofrekvenser", "Tilladelsesbekendtgørelsen",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 10, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 6, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node .leaf "8" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "4", 6⟩, ⟨"§ 1, stk. 6", "1", 5⟩, ⟨"§ 1, stk. 7", "1", 5⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 4, stk. 6", "4", 4⟩, ⟨"§ 4, stk. 6", "4", 5⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 7, stk. 1", "5", 1⟩, ⟨"§ 7, stk. 1", "6", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260103605
