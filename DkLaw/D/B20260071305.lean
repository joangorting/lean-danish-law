import DkLaw.Basic

namespace DkLaw.D.B20260071305
open DkLaw

def law : Law :=
  ⟨"B20260071305", "/eli/lta/2026/713", "BEKH",
   "Bekendtgørelse om nationalt tilskud til kommunale projekter vedrørende vandløbsrestaurering", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 6, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 4, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 4, []⟩ (.node .leaf "15" ⟨"active", 3, []⟩ .leaf))) "16" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 2, []⟩ (.node .leaf "19" ⟨"active", 5, []⟩ .leaf)) "2" ⟨"active", 3, []⟩ (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node .leaf "22" ⟨"active", 2, []⟩ .leaf)))) "23" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 3, []⟩ .leaf) "25" ⟨"active", 1, []⟩ (.node .leaf "26" ⟨"active", 2, []⟩ .leaf)) "27" ⟨"active", 2, []⟩ (.node (.node .leaf "28" ⟨"active", 3, []⟩ .leaf) "29" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))) "30" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 5, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "4", 0⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 5, stk. 5", "5", 1⟩, ⟨"§ 5, stk. 5", "5", 2⟩, ⟨"§ 6, stk. 1", "18", 0⟩, ⟨"§ 6, stk. 1", "5", 1⟩, ⟨"§ 6, stk. 2", "5", 1⟩, ⟨"§ 9, stk. 1", "4", 0⟩, ⟨"§ 10, stk. 1", "11", 0⟩, ⟨"§ 10, stk. 1", "12", 0⟩, ⟨"§ 10, stk. 2", "11", 2⟩, ⟨"§ 10, stk. 2", "12", 2⟩, ⟨"§ 10, stk. 3", "11", 0⟩, ⟨"§ 10, stk. 3", "12", 0⟩, ⟨"§ 10, stk. 3", "11", 2⟩, ⟨"§ 10, stk. 3", "12", 2⟩, ⟨"§ 11, stk. 1", "10", 3⟩, ⟨"§ 11, stk. 1", "11", 2⟩, ⟨"§ 11, stk. 1", "12", 0⟩, ⟨"§ 11, stk. 1", "1", 0⟩, ⟨"§ 11, stk. 2", "1", 0⟩, ⟨"§ 12, stk. 1", "1", 0⟩, ⟨"§ 12, stk. 1", "10", 3⟩, ⟨"§ 12, stk. 1", "12", 2⟩, ⟨"§ 12, stk. 2", "1", 0⟩, ⟨"§ 12, stk. 4", "1", 0⟩, ⟨"§ 13", "19", 5⟩, ⟨"§ 14, stk. 3", "2", 0⟩, ⟨"§ 16", "9", 0⟩, ⟨"§ 16", "6", 0⟩, ⟨"§ 20", "3", 0⟩, ⟨"§ 23", "24", 0⟩, ⟨"§ 23", "22", 0⟩, ⟨"§ 24, stk. 1", "22", 0⟩, ⟨"§ 24, stk. 2", "1", 0⟩, ⟨"§ 24, stk. 2", "15", 1⟩, ⟨"§ 24, stk. 3", "24", 1⟩, ⟨"§ 25", "13", 0⟩, ⟨"§ 27, stk. 1", "13", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260071305
