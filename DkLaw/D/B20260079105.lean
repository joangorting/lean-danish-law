import DkLaw.Basic

namespace DkLaw.D.B20260079105
open DkLaw

def law : Law :=
  ⟨"B20260079105", "/eli/lta/2026/791", "BEKH",
   "Bekendtgørelse om forretningsorden for Konkurrencerådet", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 5, []⟩ .leaf)) "12" ⟨"active", 6, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 3, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 3, []⟩ .leaf) "18" ⟨"active", 6, []⟩ (.node (.node .leaf "19" ⟨"active", 5, []⟩ .leaf) "2" ⟨"active", 4, []⟩ .leaf))) "20" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 4, []⟩ (.node .leaf "23" ⟨"active", 1, []⟩ .leaf)) "24" ⟨"active", 1, []⟩ (.node (.node .leaf "25" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 5, []⟩ .leaf) "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 3", "22", 0⟩, ⟨"§ 2, stk. 4", "2", 3⟩, ⟨"§ 3, stk. 1", "7", 0⟩, ⟨"§ 5, stk. 2", "6", 1⟩, ⟨"§ 5, stk. 2", "3", 1⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 4", "3", 1⟩, ⟨"§ 7, stk. 1", "3", 1⟩, ⟨"§ 8, stk. 3", "3", 1⟩, ⟨"§ 12, stk. 2", "11", 1⟩, ⟨"§ 12, stk. 2", "19", 1⟩, ⟨"§ 12, stk. 2", "16", 1⟩, ⟨"§ 12, stk. 5", "4", 0⟩, ⟨"§ 13, stk. 2", "17", 1⟩, ⟨"§ 14, stk. 2", "3", 1⟩, ⟨"§ 17, stk. 1", "19", 0⟩, ⟨"§ 18, stk. 1", "18", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260079105
