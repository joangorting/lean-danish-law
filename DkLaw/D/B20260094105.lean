import DkLaw.Basic

namespace DkLaw.D.B20260094105
open DkLaw

def law : Law :=
  ⟨"B20260094105", "/eli/lta/2026/941", "BEKH",
   "Bekendtgørelse om eksplosivstoffer", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 5, []⟩ .leaf)) "13" ⟨"active", 8, []⟩ (.node (.node .leaf "14" ⟨"active", 4, []⟩ .leaf) "15" ⟨"active", 3, []⟩ (.node .leaf "16" ⟨"active", 3, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 8, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "1", 1⟩, ⟨"§ 3, stk. 1", "1", 4⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 7", "5", 6⟩, ⟨"§ 6", "5", 0⟩, ⟨"§ 7, stk. 1", "5", 0⟩, ⟨"§ 7, stk. 2", "5", 6⟩, ⟨"§ 7, stk. 2", "6", 0⟩, ⟨"§ 7, stk. 3", "5", 7⟩, ⟨"§ 7, stk. 3", "6", 0⟩, ⟨"§ 8, stk. 2", "5", 0⟩, ⟨"§ 8, stk. 2", "7", 0⟩, ⟨"§ 9, stk. 2", "12", 3⟩, ⟨"§ 9, stk. 2", "5", 0⟩, ⟨"§ 9, stk. 2", "7", 0⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 10, stk. 4", "10", 1⟩, ⟨"§ 12, stk. 1", "14", 3⟩, ⟨"§ 12, stk. 1", "14", 4⟩, ⟨"§ 13, stk. 1", "1", 1⟩, ⟨"§ 13, stk. 5", "4", 1⟩, ⟨"§ 13, stk. 5", "5", 1⟩, ⟨"§ 13, stk. 5", "8", 1⟩, ⟨"§ 13, stk. 5", "9", 1⟩, ⟨"§ 13, stk. 7", "13", 1⟩, ⟨"§ 13, stk. 8", "13", 7⟩, ⟨"§ 14, stk. 1", "6", 0⟩, ⟨"§ 14, stk. 1", "7", 0⟩, ⟨"§ 14, stk. 1", "9", 2⟩, ⟨"§ 14, stk. 2", "7", 1⟩, ⟨"§ 14, stk. 4", "6", 0⟩, ⟨"§ 14, stk. 4", "7", 0⟩, ⟨"§ 14, stk. 4", "9", 2⟩, ⟨"§ 15, stk. 1", "2", 0⟩, ⟨"§ 15, stk. 1", "11", 0⟩, ⟨"§ 15, stk. 1", "12", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260094105
