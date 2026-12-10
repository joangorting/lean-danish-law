import DkLaw.Basic

namespace DkLaw.D.B20250151805
open DkLaw

def law : Law :=
  ⟨"B20250151805", "/eli/lta/2025/1518", "BEKH",
   "Bekendtgørelse om prismodeller for visse typer af betalingsinstrumenter", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 5, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf))) "3" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 4, []⟩ (.node .leaf "6" ⟨"active", 3, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 4, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 5", "8", 2⟩, ⟨"§ 3, stk. 2", "5", 0⟩, ⟨"§ 3, stk. 2", "6", 0⟩, ⟨"§ 3, stk. 3", "5", 0⟩, ⟨"§ 3, stk. 3", "6", 0⟩, ⟨"§ 4", "5", 0⟩, ⟨"§ 4", "6", 0⟩, ⟨"§ 5, stk. 1", "3", 2⟩, ⟨"§ 5, stk. 1", "3", 3⟩, ⟨"§ 5, stk. 4", "10", 2⟩, ⟨"§ 5, stk. 4", "5", 2⟩, ⟨"§ 5, stk. 4", "5", 3⟩, ⟨"§ 6, stk. 1", "3", 2⟩, ⟨"§ 6, stk. 1", "3", 3⟩, ⟨"§ 6, stk. 3", "10", 2⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 8, stk. 4", "8", 2⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 9, stk. 2", "8", 4⟩, ⟨"§ 9, stk. 3", "8", 4⟩, ⟨"§ 9, stk. 3", "10", 0⟩, ⟨"§ 10, stk. 1", "5", 2⟩, ⟨"§ 10, stk. 1", "5", 3⟩, ⟨"§ 10, stk. 1", "6", 2⟩, ⟨"§ 10, stk. 1", "9", 0⟩, ⟨"§ 10, stk. 2", "5", 4⟩, ⟨"§ 10, stk. 2", "6", 3⟩, ⟨"§ 10, stk. 2", "9", 0⟩, ⟨"§ 10, stk. 3", "10", 2⟩, ⟨"§ 10, stk. 4", "10", 2⟩, ⟨"§ 11, stk. 1", "5", 0⟩, ⟨"§ 11, stk. 2", "6", 0⟩, ⟨"§ 12", "5", 0⟩, ⟨"§ 12", "6", 0⟩, ⟨"§ 13, stk. 1", "3", 0⟩, ⟨"§ 13, stk. 1", "13", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250151805
