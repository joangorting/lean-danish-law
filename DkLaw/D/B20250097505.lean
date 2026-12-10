import DkLaw.Basic

namespace DkLaw.D.B20250097505
open DkLaw

def law : Law :=
  ⟨"B20250097505", "/eli/lta/2025/975", "BEKH",
   "Bekendtgørelse om den nationale model for fordeling og styring af lægekapaciteter i det almenmedicinske tilbud", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 12, []⟩ (.node (.node .leaf "2" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 8, []⟩ .leaf) "6" ⟨"active", 6, []⟩ .leaf) "7" ⟨"active", 5, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "5", 0⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 5, stk. 4", "5", 3⟩, ⟨"§ 5, stk. 5", "5", 4⟩, ⟨"§ 5, stk. 6", "5", 2⟩, ⟨"§ 6, stk. 1", "5", 0⟩, ⟨"§ 7, stk. 2", "5", 0⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 7, stk. 4", "5", 7⟩, ⟨"§ 7, stk. 4", "5", 0⟩, ⟨"§ 7, stk. 4", "7", 1⟩, ⟨"§ 7, stk. 5", "7", 0⟩, ⟨"§ 7, stk. 5", "9", 0⟩, ⟨"§ 8", "6", 0⟩, ⟨"§ 8", "5", 0⟩, ⟨"§ 9", "7", 2⟩, ⟨"§ 9", "5", 0⟩, ⟨"§ 10, stk. 1", "2", 0⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 11, stk. 6", "6", 0⟩, ⟨"§ 11, stk. 6", "5", 0⟩, ⟨"§ 11, stk. 7", "10", 0⟩, ⟨"§ 11, stk. 9", "7", 0⟩, ⟨"§ 11, stk. 11", "8", 0⟩, ⟨"§ 11, stk. 12", "7", 2⟩, ⟨"§ 11, stk. 12", "9", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250097505
