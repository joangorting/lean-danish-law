import DkLaw.Basic

namespace DkLaw.D.B20240049805
open DkLaw

def law : Law :=
  ⟨"B20240049805", "/eli/lta/2024/498", "BEKH",
   "Bekendtgørelse om anvendelse af trykbærende udstyr", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 5, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 3, []⟩ .leaf))) "18" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "20" ⟨"active", 1, []⟩ (.node .leaf "21" ⟨"active", 1, []⟩ .leaf)) "22" ⟨"active", 2, []⟩ (.node (.node .leaf "23" ⟨"active", 4, []⟩ .leaf) "24" ⟨"active", 2, []⟩ (.node .leaf "25" ⟨"active", 2, []⟩ .leaf)))) "26" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 4, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "30" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "31" ⟨"active", 2, []⟩ .leaf) "32" ⟨"active", 1, []⟩ .leaf) "33" ⟨"active", 1, []⟩ (.node .leaf "34" ⟨"active", 1, []⟩ .leaf))) "35" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "36" ⟨"active", 3, []⟩ .leaf) "37" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 8, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 9, stk. 1", "20", 0⟩, ⟨"§ 11, stk. 1", "23", 0⟩, ⟨"§ 11, stk. 4", "11", 3⟩, ⟨"§ 11, stk. 5", "12", 0⟩, ⟨"§ 12", "23", 0⟩, ⟨"§ 13", "11", 0⟩, ⟨"§ 13", "12", 0⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 16", "2", 2⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 21", "16", 0⟩, ⟨"§ 25, stk. 2", "23", 1⟩, ⟨"§ 26", "23", 1⟩, ⟨"§ 28", "17", 3⟩, ⟨"§ 29, stk. 4", "29", 3⟩, ⟨"§ 36, stk. 1", "4", 0⟩, ⟨"§ 36, stk. 1", "5", 0⟩, ⟨"§ 36, stk. 1", "7", 0⟩, ⟨"§ 36, stk. 1", "28", 0⟩, ⟨"§ 36, stk. 1", "29", 0⟩, ⟨"§ 36, stk. 1", "30", 0⟩, ⟨"§ 36, stk. 1", "33", 0⟩, ⟨"§ 36, stk. 2", "36", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240049805
