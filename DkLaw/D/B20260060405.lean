import DkLaw.Basic

namespace DkLaw.D.B20260060405
open DkLaw

def law : Law :=
  ⟨"B20260060405", "/eli/lta/2026/604", "BEKH",
   "Bekendtgørelse om indretning af skurvogne og lignende", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 2, []⟩ (.node .leaf "17" ⟨"active", 6, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 6, []⟩ (.node .leaf "5" ⟨"active", 4, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "17", 1⟩, ⟨"§ 4, stk. 2", "17", 2⟩, ⟨"§ 5, stk. 3", "17", 0⟩, ⟨"§ 5, stk. 3", "18", 0⟩, ⟨"§ 5, stk. 4", "17", 1⟩, ⟨"§ 5, stk. 4", "17", 4⟩, ⟨"§ 5, stk. 4", "18", 0⟩, ⟨"§ 5, stk. 4", "17", 5⟩, ⟨"§ 13", "2", 0⟩, ⟨"§ 13", "10", 0⟩, ⟨"§ 14", "2", 0⟩, ⟨"§ 14", "10", 0⟩, ⟨"§ 17, stk. 1", "3", 2⟩, ⟨"§ 17, stk. 1", "5", 0⟩, ⟨"§ 17, stk. 1", "5", 4⟩, ⟨"§ 17, stk. 2", "4", 2⟩, ⟨"§ 17, stk. 3", "5", 3⟩, ⟨"§ 17, stk. 4", "5", 4⟩, ⟨"§ 17, stk. 5", "5", 4⟩, ⟨"§ 17, stk. 6", "6", 2⟩, ⟨"§ 18", "5", 3⟩, ⟨"§ 18", "5", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260060405
