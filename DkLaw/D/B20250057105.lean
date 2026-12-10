import DkLaw.Basic

namespace DkLaw.D.B20250057105
open DkLaw

def law : Law :=
  ⟨"B20250057105", "/eli/lta/2025/571", "BEKH",
   "Bekendtgørelse om investorinformation for dækkede obligationer", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 5, []⟩ (.node .leaf "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "3", 2⟩, ⟨"§ 1, stk. 2", "4", 0⟩, ⟨"§ 2, stk. 5", "20", 3⟩, ⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 3, stk. 2", "1", 2⟩, ⟨"§ 4, stk. 1", "1", 2⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 1", "2", 1⟩, ⟨"§ 5, stk. 1", "2", 2⟩, ⟨"§ 5, stk. 1", "2", 3⟩, ⟨"§ 5, stk. 1", "3", 0⟩, ⟨"§ 6, stk. 2", "3", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2, stk. 5", "§ 20", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250057105
