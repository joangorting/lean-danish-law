import DkLaw.Basic

namespace DkLaw.D.B20260059705
open DkLaw

def law : Law :=
  ⟨"B20260059705", "/eli/lta/2026/597", "BEKH",
   "Bekendtgørelse om begrænsninger i anvendelsen af lov om arbejdsmiljø på arbejde, som udføres i den ansattes hjem", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "2", 0⟩, ⟨"§ 1", "5", 0⟩, ⟨"§ 2", "3", 0⟩, ⟨"§ 2", "4", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 6", "3", 1⟩, ⟨"§ 6", "4", 2⟩, ⟨"§ 6", "4", 3⟩, ⟨"§ 8, stk. 1", "3", 0⟩, ⟨"§ 8, stk. 1", "4", 2⟩, ⟨"§ 8, stk. 1", "4", 3⟩, ⟨"§ 8, stk. 2", "3", 0⟩, ⟨"§ 8, stk. 2", "4", 2⟩, ⟨"§ 8, stk. 2", "4", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260059705
