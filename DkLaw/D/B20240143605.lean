import DkLaw.Basic

namespace DkLaw.D.B20240143605
open DkLaw

def law : Law :=
  ⟨"B20240143605", "/eli/lta/2024/1436", "BEKH",
   "Bekendtgørelse om tilskud til skolemælk i skoleåret 2025-2026", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 5, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 3, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "16" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 3, []⟩ (.node .leaf "19" ⟨"active", 1, []⟩ .leaf)) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "20" ⟨"active", 3, []⟩ .leaf) "21" ⟨"active", 2, []⟩ .leaf))) "22" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "23" ⟨"active", 3, []⟩ .leaf) "24" ⟨"active", 1, []⟩ (.node .leaf "25" ⟨"active", 1, []⟩ .leaf)) "26" ⟨"active", 2, []⟩ (.node (.node .leaf "27" ⟨"active", 2, []⟩ .leaf) "28" ⟨"active", 2, []⟩ (.node .leaf "29" ⟨"active", 1, []⟩ .leaf))) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 3, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 2", "3", 1⟩, ⟨"§ 8, stk. 2", "14", 2⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 9", "12", 0⟩, ⟨"§ 12, stk. 1", "9", 0⟩, ⟨"§ 12, stk. 4", "3", 1⟩, ⟨"§ 12, stk. 5", "21", 2⟩, ⟨"§ 14, stk. 1", "3", 1⟩, ⟨"§ 14, stk. 1", "21", 2⟩, ⟨"§ 14, stk. 3", "14", 2⟩, ⟨"§ 15", "3", 1⟩, ⟨"§ 15", "5", 1⟩, ⟨"§ 16", "13", 0⟩, ⟨"§ 16", "8", 0⟩, ⟨"§ 16", "9", 0⟩, ⟨"§ 16", "11", 0⟩, ⟨"§ 16", "12", 0⟩, ⟨"§ 17", "3", 1⟩, ⟨"§ 17", "14", 0⟩, ⟨"§ 17", "14", 2⟩, ⟨"§ 17", "12", 4⟩, ⟨"§ 17", "9", 0⟩, ⟨"§ 17", "11", 0⟩, ⟨"§ 23, stk. 1", "21", 1⟩, ⟨"§ 23, stk. 2", "16", 0⟩, ⟨"§ 23, stk. 2", "17", 0⟩, ⟨"§ 23, stk. 3", "3", 1⟩, ⟨"§ 24", "9", 0⟩, ⟨"§ 24", "11", 0⟩, ⟨"§ 24", "12", 0⟩, ⟨"§ 24", "12", 5⟩, ⟨"§ 24", "14", 0⟩, ⟨"§ 24", "3", 1⟩, ⟨"§ 25", "23", 0⟩, ⟨"§ 25", "24", 0⟩, ⟨"§ 26, stk. 1", "21", 2⟩, ⟨"§ 27, stk. 1", "21", 2⟩, ⟨"§ 28, stk. 1", "6", 0⟩, ⟨"§ 28, stk. 1", "21", 1⟩, ⟨"§ 28, stk. 1", "24", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240143605
