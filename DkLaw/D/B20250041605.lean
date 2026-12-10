import DkLaw.Basic

namespace DkLaw.D.B20250041605
open DkLaw

def law : Law :=
  ⟨"B20250041605", "/eli/lta/2025/416", "BEKH",
   "Bekendtgørelse om ældretilsyn", "Ældretilsynsbekendtgørelsen",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 6, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 4, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node .leaf "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node .leaf "8" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 2", "4", 0⟩, ⟨"§ 5, stk. 2", "1", 3⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 6, stk. 1", "1", 0⟩, ⟨"§ 6, stk. 1", "5", 0⟩, ⟨"§ 6, stk. 2", "1", 3⟩, ⟨"§ 6, stk. 2", "6", 3⟩, ⟨"§ 6, stk. 3", "5", 0⟩, ⟨"§ 6, stk. 3", "5", 2⟩, ⟨"§ 7, stk. 1", "6", 0⟩, ⟨"§ 7, stk. 2", "5", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250041605
