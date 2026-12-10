import DkLaw.Basic

namespace DkLaw.D.B20250147405
open DkLaw

def law : Law :=
  ⟨"B20250147405", "/eli/lta/2025/1474", "BEKH",
   "Bekendtgørelse om mælkeprodukter m.v.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 5, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 6, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "16" ⟨"active", 6, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 3, []⟩ .leaf) "18" ⟨"active", 6, []⟩ (.node .leaf "19" ⟨"active", 1, []⟩ .leaf)) "2" ⟨"active", 4, []⟩ (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node .leaf "22" ⟨"active", 1, []⟩ .leaf)))) "23" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 1, []⟩ .leaf) "25" ⟨"active", 8, []⟩ (.node .leaf "26" ⟨"active", 3, []⟩ .leaf)) "27" ⟨"active", 1, []⟩ (.node (.node .leaf "28" ⟨"active", 3, []⟩ .leaf) "29" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 4, []⟩ .leaf))) "30" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 3, []⟩ (.node .leaf "6" ⟨"active", 5, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 5, []⟩ .leaf) "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "3", 2⟩, ⟨"§ 1, stk. 2", "3", 3⟩, ⟨"§ 1, stk. 2", "3", 4⟩, ⟨"§ 1, stk. 2", "11", 2⟩, ⟨"§ 1, stk. 2", "15", 0⟩, ⟨"§ 6, stk. 1", "8", 1⟩, ⟨"§ 6, stk. 1", "6", 2⟩, ⟨"§ 6, stk. 1", "6", 3⟩, ⟨"§ 6, stk. 4", "8", 1⟩, ⟨"§ 6, stk. 4", "6", 2⟩, ⟨"§ 6, stk. 4", "6", 3⟩, ⟨"§ 7", "3", 4⟩, ⟨"§ 8, stk. 1", "6", 2⟩, ⟨"§ 8, stk. 1", "6", 3⟩, ⟨"§ 8, stk. 1", "6", 4⟩, ⟨"§ 8, stk. 2", "6", 2⟩, ⟨"§ 8, stk. 2", "6", 3⟩, ⟨"§ 8, stk. 2", "6", 4⟩, ⟨"§ 12, stk. 3", "12", 1⟩, ⟨"§ 12, stk. 3", "12", 2⟩, ⟨"§ 14, stk. 3", "14", 2⟩, ⟨"§ 14, stk. 5", "12", 1⟩, ⟨"§ 14, stk. 5", "12", 2⟩, ⟨"§ 14, stk. 5", "12", 3⟩, ⟨"§ 14, stk. 6", "12", 1⟩, ⟨"§ 14, stk. 6", "12", 2⟩, ⟨"§ 14, stk. 6", "12", 3⟩, ⟨"§ 16, stk. 4", "16", 1⟩, ⟨"§ 16, stk. 4", "16", 2⟩, ⟨"§ 18, stk. 3", "17", 0⟩, ⟨"§ 18, stk. 4", "18", 3⟩, ⟨"§ 18, stk. 6", "17", 0⟩, ⟨"§ 24", "25", 0⟩, ⟨"§ 25, stk. 4", "25", 3⟩, ⟨"§ 25, stk. 5", "2", 3⟩, ⟨"§ 28, stk. 1", "3", 2⟩, ⟨"§ 28, stk. 1", "3", 3⟩, ⟨"§ 28, stk. 1", "3", 4⟩, ⟨"§ 28, stk. 1", "5", 0⟩, ⟨"§ 28, stk. 1", "7", 0⟩, ⟨"§ 28, stk. 1", "8", 1⟩, ⟨"§ 28, stk. 1", "8", 2⟩, ⟨"§ 28, stk. 1", "8", 3⟩, ⟨"§ 28, stk. 1", "8", 5⟩, ⟨"§ 28, stk. 1", "10", 0⟩, ⟨"§ 28, stk. 1", "11", 1⟩, ⟨"§ 28, stk. 1", "13", 0⟩, ⟨"§ 28, stk. 1", "14", 1⟩, ⟨"§ 28, stk. 1", "14", 4⟩, ⟨"§ 28, stk. 1", "14", 5⟩, ⟨"§ 28, stk. 1", "15", 0⟩, ⟨"§ 28, stk. 1", "16", 0⟩, ⟨"§ 28, stk. 1", "18", 0⟩, ⟨"§ 28, stk. 1", "20", 0⟩, ⟨"§ 28, stk. 1", "22", 0⟩, ⟨"§ 28, stk. 1", "24", 0⟩, ⟨"§ 28, stk. 1", "25", 0⟩, ⟨"§ 28, stk. 1", "26", 1⟩, ⟨"§ 28, stk. 1", "14", 2⟩, ⟨"§ 29, stk. 1", "20", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250147405
