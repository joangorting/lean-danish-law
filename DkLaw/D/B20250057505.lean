import DkLaw.Basic

namespace DkLaw.D.B20250057505
open DkLaw

def law : Law :=
  ⟨"B20250057505", "/eli/lta/2025/575", "BEKH",
   "Bekendtgørelse om vaccination mod Newcastle disease, herunder paramyxovirus-1 hos duer", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node (.node .leaf "3" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 5", "3", 2⟩, ⟨"§ 5", "3", 3⟩, ⟨"§ 6, stk. 1", "3", 0⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 6, stk. 4", "3", 0⟩, ⟨"§ 7, stk. 1", "6", 1⟩, ⟨"§ 7, stk. 1", "6", 2⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 9, stk. 1", "3", 0⟩, ⟨"§ 9, stk. 1", "4", 0⟩, ⟨"§ 9, stk. 1", "6", 0⟩, ⟨"§ 9, stk. 1", "7", 1⟩, ⟨"§ 9, stk. 1", "7", 2⟩, ⟨"§ 9, stk. 1", "7", 3⟩, ⟨"§ 9, stk. 1", "7", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250057505
