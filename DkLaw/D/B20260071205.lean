import DkLaw.Basic

namespace DkLaw.D.B20260071205
open DkLaw

def law : Law :=
  ⟨"B20260071205", "/eli/lta/2026/712", "BEKH",
   "Bekendtgørelse om tilskud til restaurering af søer", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 2, []⟩ .leaf))) "18" ⟨"active", 6, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "20" ⟨"active", 2, []⟩ (.node .leaf "21" ⟨"active", 2, []⟩ .leaf)) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "24" ⟨"active", 3, []⟩ (.node .leaf "25" ⟨"active", 3, []⟩ .leaf)))) "26" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "27" ⟨"active", 2, []⟩ .leaf) "28" ⟨"active", 4, []⟩ .leaf) "29" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "30" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "31" ⟨"active", 2, []⟩ .leaf) "32" ⟨"active", 1, []⟩ .leaf) "33" ⟨"active", 1, []⟩ (.node .leaf "34" ⟨"active", 2, []⟩ .leaf))) "35" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "36" ⟨"active", 1, []⟩ .leaf) "37" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 6", "10", 0⟩, ⟨"§ 7", "11", 0⟩, ⟨"§ 7", "13", 0⟩, ⟨"§ 7", "15", 0⟩, ⟨"§ 8", "11", 2⟩, ⟨"§ 8", "13", 2⟩, ⟨"§ 8", "15", 2⟩, ⟨"§ 11, stk. 1", "13", 0⟩, ⟨"§ 13, stk. 1", "11", 0⟩, ⟨"§ 14, stk. 1", "24", 2⟩, ⟨"§ 15, stk. 1", "4", 1⟩, ⟨"§ 18, stk. 1", "19", 0⟩, ⟨"§ 18, stk. 4", "2", 0⟩, ⟨"§ 18, stk. 6", "13", 1⟩, ⟨"§ 22", "1", 0⟩, ⟨"§ 22", "11", 0⟩, ⟨"§ 22", "13", 0⟩, ⟨"§ 22", "15", 0⟩, ⟨"§ 22", "17", 0⟩, ⟨"§ 22", "6", 0⟩, ⟨"§ 23", "28", 2⟩, ⟨"§ 24, stk. 2", "12", 0⟩, ⟨"§ 24, stk. 2", "14", 1⟩, ⟨"§ 24, stk. 2", "16", 0⟩, ⟨"§ 28, stk. 1", "1", 0⟩, ⟨"§ 28, stk. 4", "28", 3⟩, ⟨"§ 33", "23", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260071205
