import DkLaw.Basic

namespace DkLaw.D.B20250172305
open DkLaw

def law : Law :=
  ⟨"B20250172305", "/eli/lta/2025/1723", "BEKH",
   "Bekendtgørelse om tilskud til grønlandske studerendes flyrejser", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 7, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 2, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 6, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 2", "3", 2⟩, ⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 3, stk. 1", "4", 0⟩, ⟨"§ 3, stk. 5", "2", 0⟩, ⟨"§ 3, stk. 5", "3", 2⟩, ⟨"§ 3, stk. 6", "2", 0⟩, ⟨"§ 3, stk. 7", "3", 2⟩, ⟨"§ 3, stk. 7", "3", 4⟩, ⟨"§ 3, stk. 7", "3", 5⟩, ⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 4, stk. 2", "6", 0⟩, ⟨"§ 5, stk. 2", "3", 1⟩, ⟨"§ 5, stk. 2", "4", 1⟩, ⟨"§ 9, stk. 2", "9", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250172305
