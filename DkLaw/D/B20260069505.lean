import DkLaw.Basic

namespace DkLaw.D.B20260069505
open DkLaw

def law : Law :=
  ⟨"B20260069505", "/eli/lta/2026/695", "BEKH",
   "Bekendtgørelse om ret til hurtig behandling af let til moderat depression eller angst for personer mellem 18 og 24 år", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 3, []⟩ (.node .leaf "2" ⟨"active", 3, []⟩ .leaf))) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 5, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 4", "1", 0⟩, ⟨"§ 6, stk. 1", "1", 0⟩, ⟨"§ 6, stk. 2", "3", 0⟩, ⟨"§ 6, stk. 2", "7", 0⟩, ⟨"§ 6, stk. 2", "9", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 5", "6", 2⟩, ⟨"§ 7", "5", 0⟩, ⟨"§ 13", "10", 0⟩, ⟨"§ 13", "12", 0⟩, ⟨"§ 14, stk. 2", "3", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260069505
