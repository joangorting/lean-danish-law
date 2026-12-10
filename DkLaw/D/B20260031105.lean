import DkLaw.Basic

namespace DkLaw.D.B20260031105
open DkLaw

def law : Law :=
  ⟨"B20260031105", "/eli/lta/2026/311", "BEKH",
   "Bekendtgørelse om akkreditering af videregående uddannelsesinstitutioner og godkendelse af videregående uddannelser", "Akkrediteringsbekendtgørelsen",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 3, []⟩ (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 4, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "17" ⟨"active", 6, []⟩ (.node (.node (.node (.node .leaf "18" ⟨"active", 3, []⟩ .leaf) "19" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "20" ⟨"active", 1, []⟩ .leaf)) "21" ⟨"active", 5, []⟩ (.node (.node .leaf "22" ⟨"active", 2, []⟩ .leaf) "23" ⟨"active", 3, []⟩ (.node .leaf "24" ⟨"active", 5, []⟩ .leaf)))) "25" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "26" ⟨"active", 6, []⟩ .leaf) "27" ⟨"active", 2, []⟩ .leaf) "28" ⟨"active", 3, []⟩ (.node .leaf "29" ⟨"active", 4, []⟩ .leaf)) "3" ⟨"active", 3, []⟩ (.node (.node .leaf "30" ⟨"active", 2, []⟩ .leaf) "31" ⟨"active", 1, []⟩ (.node .leaf "32" ⟨"active", 4, []⟩ .leaf))) "33" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "34" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 4, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 12, stk. 1", "26", 1⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 17, stk. 2", "16", 1⟩, ⟨"§ 17, stk. 3", "16", 1⟩, ⟨"§ 17, stk. 4", "16", 1⟩, ⟨"§ 17, stk. 5", "16", 1⟩, ⟨"§ 19, stk. 1", "18", 1⟩, ⟨"§ 19, stk. 1", "26", 4⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 19, stk. 3", "19", 2⟩, ⟨"§ 20", "18", 1⟩, ⟨"§ 21, stk. 3", "21", 1⟩, ⟨"§ 21, stk. 5", "21", 1⟩, ⟨"§ 23, stk. 1", "24", 0⟩, ⟨"§ 23, stk. 3", "23", 2⟩, ⟨"§ 24, stk. 3", "24", 1⟩, ⟨"§ 24, stk. 5", "24", 1⟩, ⟨"§ 25, stk. 1", "23", 0⟩, ⟨"§ 26, stk. 1", "27", 0⟩, ⟨"§ 26, stk. 2", "16", 1⟩, ⟨"§ 26, stk. 3", "26", 1⟩, ⟨"§ 26, stk. 5", "26", 1⟩, ⟨"§ 26, stk. 6", "26", 1⟩, ⟨"§ 27, stk. 1", "26", 1⟩, ⟨"§ 29, stk. 4", "16", 0⟩, ⟨"§ 29, stk. 4", "17", 0⟩, ⟨"§ 29, stk. 4", "26", 0⟩, ⟨"§ 32, stk. 1", "32", 2⟩, ⟨"§ 32, stk. 1", "32", 3⟩, ⟨"§ 32, stk. 1", "32", 4⟩, ⟨"§ 32, stk. 4", "13", 0⟩, ⟨"§ 32, stk. 4", "14", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260031105
