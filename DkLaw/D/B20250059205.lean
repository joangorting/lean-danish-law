import DkLaw.Basic

namespace DkLaw.D.B20250059205
open DkLaw

def law : Law :=
  ⟨"B20250059205", "/eli/lta/2025/592", "BEKH",
   "Bekendtgørelse om visse eftermonterede partikelfiltre", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 5, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "47", 0⟩, ⟨"§ 2, stk. 1", "48", 0⟩, ⟨"§ 3", "2", 0⟩, ⟨"§ 4", "2", 0⟩, ⟨"§ 5", "3", 0⟩, ⟨"§ 5", "4", 0⟩, ⟨"§ 7", "3", 0⟩, ⟨"§ 7", "4", 0⟩, ⟨"§ 8", "2", 0⟩, ⟨"§ 8", "3", 0⟩, ⟨"§ 8", "4", 0⟩, ⟨"§ 9", "8", 0⟩, ⟨"§ 9", "2", 1⟩, ⟨"§ 9", "2", 2⟩, ⟨"§ 9", "2", 3⟩, ⟨"§ 9", "3", 0⟩, ⟨"§ 9", "4", 0⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 10, stk. 3", "10", 2⟩, ⟨"§ 10, stk. 4", "10", 2⟩, ⟨"§ 10, stk. 5", "10", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2, stk. 1", "§ 47", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 48", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250059205
