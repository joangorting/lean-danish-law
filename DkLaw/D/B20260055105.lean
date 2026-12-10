import DkLaw.Basic

namespace DkLaw.D.B20260055105
open DkLaw

def law : Law :=
  ⟨"B20260055105", "/eli/lta/2026/551", "BEKH",
   "Bekendtgørelse om godkendelse af kørelærere", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 3, []⟩ .leaf))) "16" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 3, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node .leaf "19" ⟨"active", 2, []⟩ .leaf)) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 4, []⟩ (.node .leaf "22" ⟨"active", 1, []⟩ .leaf)))) "23" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 3, []⟩ .leaf) "25" ⟨"active", 2, []⟩ (.node .leaf "26" ⟨"active", 3, []⟩ .leaf)) "27" ⟨"active", 3, []⟩ (.node (.node .leaf "28" ⟨"active", 2, []⟩ .leaf) "29" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 3, []⟩ .leaf))) "30" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "31" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 2", "4", 0⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 7, stk. 2", "8", 2⟩, ⟨"§ 7, stk. 2", "17", 2⟩, ⟨"§ 8, stk. 2", "17", 2⟩, ⟨"§ 10, stk. 3", "16", 0⟩, ⟨"§ 12, stk. 2", "4", 0⟩, ⟨"§ 12, stk. 2", "6", 0⟩, ⟨"§ 15, stk. 1", "1", 0⟩, ⟨"§ 18", "15", 0⟩, ⟨"§ 18", "16", 0⟩, ⟨"§ 21, stk. 1", "1", 1⟩, ⟨"§ 21, stk. 2", "1", 1⟩, ⟨"§ 21, stk. 3", "1", 1⟩, ⟨"§ 22", "1", 1⟩, ⟨"§ 25, stk. 1", "24", 0⟩, ⟨"§ 26, stk. 2", "26", 1⟩, ⟨"§ 27, stk. 2", "27", 1⟩, ⟨"§ 27, stk. 3", "27", 1⟩, ⟨"§ 28, stk. 2", "28", 1⟩, ⟨"§ 29", "25", 2⟩, ⟨"§ 29", "26", 0⟩, ⟨"§ 31", "6", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260055105
