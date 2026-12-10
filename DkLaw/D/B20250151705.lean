import DkLaw.Basic

namespace DkLaw.D.B20250151705
open DkLaw

def law : Law :=
  ⟨"B20250151705", "/eli/lta/2025/1517", "BEKH",
   "Bekendtgørelse om psykisk arbejdsmiljø til søs i handelsskibe (Arbejdsmiljø i skibe)", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 4, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 4", "3", 3⟩, ⟨"§ 4", "4", 3⟩, ⟨"§ 5, stk. 1", "3", 3⟩, ⟨"§ 6", "3", 3⟩, ⟨"§ 8, stk. 1", "2", 0⟩, ⟨"§ 8, stk. 1", "6", 0⟩, ⟨"§ 9, stk. 2", "3", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 4", "§ 4, stk. 3", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250151705
