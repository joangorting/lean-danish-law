import DkLaw.Basic

namespace DkLaw.D.B20260052805
open DkLaw

def law : Law :=
  ⟨"B20260052805", "/eli/lta/2026/528", "BEKH",
   "Bekendtgørelse om ret til efterløn for medlemmer, der har haft forsikrings- eller beskæftigelsesperioder i udlandet, i Grønland eller på Færøerne", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 4, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf))) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 3, []⟩ (.node .leaf "6" ⟨"active", 3, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "4", 0⟩, ⟨"§ 1", "8", 0⟩, ⟨"§ 2", "9", 0⟩, ⟨"§ 2", "11", 0⟩, ⟨"§ 3", "8", 0⟩, ⟨"§ 3", "9", 0⟩, ⟨"§ 3", "12", 0⟩, ⟨"§ 3", "13", 0⟩, ⟨"§ 5, stk. 1", "7", 0⟩, ⟨"§ 6, stk. 1", "7", 0⟩, ⟨"§ 9", "10", 0⟩, ⟨"§ 9", "11", 0⟩, ⟨"§ 13, stk. 1", "7", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260052805
