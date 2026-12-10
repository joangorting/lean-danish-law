import DkLaw.Basic

namespace DkLaw.D.B20240022805
open DkLaw

def law : Law :=
  ⟨"B20240022805", "/eli/lta/2024/228", "BEKH",
   "Bekendtgørelse om ansøgningspuljen til handicaporganisationer og -foreninger på det sociale område (ULHAN)", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 4, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 3, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 2, []⟩ (.node .leaf "21" ⟨"active", 1, []⟩ .leaf)) "22" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "23" ⟨"active", 3, []⟩ .leaf) "24" ⟨"active", 3, []⟩ .leaf) "25" ⟨"active", 3, []⟩ (.node .leaf "26" ⟨"active", 2, []⟩ .leaf)))) "27" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 5, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "30" ⟨"active", 1, []⟩ .leaf)) "31" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "32" ⟨"active", 6, []⟩ .leaf) "33" ⟨"active", 2, []⟩ .leaf) "34" ⟨"active", 1, []⟩ (.node .leaf "35" ⟨"active", 3, []⟩ .leaf))) "36" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "37" ⟨"active", 2, []⟩ .leaf) "38" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 4, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 5, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "7", 0⟩, ⟨"§ 3, stk. 2", "6", 1⟩, ⟨"§ 3, stk. 2", "6", 2⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 7", "6", 0⟩, ⟨"§ 7", "8", 0⟩, ⟨"§ 8, stk. 2", "6", 1⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 8, stk. 4", "8", 2⟩, ⟨"§ 8, stk. 5", "8", 2⟩, ⟨"§ 14", "15", 0⟩, ⟨"§ 14", "16", 0⟩, ⟨"§ 15, stk. 1", "8", 2⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 20, stk. 2", "34", 1⟩, ⟨"§ 25, stk. 2", "24", 1⟩, ⟨"§ 25, stk. 2", "24", 2⟩, ⟨"§ 27, stk. 1", "28", 0⟩, ⟨"§ 27, stk. 1", "32", 0⟩, ⟨"§ 29, stk. 3", "23", 0⟩, ⟨"§ 29, stk. 3", "24", 0⟩, ⟨"§ 35, stk. 1", "34", 0⟩, ⟨"§ 35, stk. 3", "35", 1⟩, ⟨"§ 36", "33", 0⟩, ⟨"§ 36", "35", 0⟩, ⟨"§ 36", "25", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240022805
