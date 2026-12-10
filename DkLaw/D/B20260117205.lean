import DkLaw.Basic

namespace DkLaw.D.B20260117205
open DkLaw

def law : Law :=
  ⟨"B20260117205", "/eli/lta/2026/1172", "BEKH",
   "Bekendtgørelse om national individuel godkendelse af nye motorkøretøjer og påhængskøretøjer dertil", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "17" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "20" ⟨"active", 1, []⟩ .leaf)) "21" ⟨"active", 2, []⟩ (.node (.node .leaf "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node .leaf "24" ⟨"active", 1, []⟩ .leaf)))) "25" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "26" ⟨"active", 1, []⟩ .leaf) "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 2, []⟩ (.node .leaf "29" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "30" ⟨"active", 1, []⟩ .leaf) "31" ⟨"active", 1, []⟩ (.node .leaf "32" ⟨"active", 1, []⟩ .leaf))) "33" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "34" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 7, stk. 2", "4", 2⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 11", "5", 0⟩, ⟨"§ 13", "5", 0⟩, ⟨"§ 13", "14", 0⟩, ⟨"§ 14", "15", 0⟩, ⟨"§ 14", "16", 0⟩, ⟨"§ 14", "5", 0⟩, ⟨"§ 14", "7", 2⟩, ⟨"§ 14", "8", 0⟩, ⟨"§ 17, stk. 1", "12", 0⟩, ⟨"§ 17, stk. 2", "16", 0⟩, ⟨"§ 18", "14", 0⟩, ⟨"§ 18", "16", 0⟩, ⟨"§ 18", "17", 0⟩, ⟨"§ 19, stk. 1", "13", 0⟩, ⟨"§ 20", "10", 0⟩, ⟨"§ 20", "13", 0⟩, ⟨"§ 20", "16", 0⟩, ⟨"§ 21, stk. 1", "7", 2⟩, ⟨"§ 21, stk. 1", "8", 0⟩, ⟨"§ 21, stk. 1", "10", 0⟩, ⟨"§ 21, stk. 1", "13", 0⟩, ⟨"§ 21, stk. 1", "16", 0⟩, ⟨"§ 21, stk. 2", "21", 1⟩, ⟨"§ 23", "21", 1⟩, ⟨"§ 24", "21", 1⟩, ⟨"§ 30", "4", 1⟩, ⟨"§ 30", "6", 0⟩, ⟨"§ 30", "9", 1⟩, ⟨"§ 30", "10", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260117205
