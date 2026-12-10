import DkLaw.Basic

namespace DkLaw.D.B20260071505
open DkLaw

def law : Law :=
  ⟨"B20260071505", "/eli/lta/2026/715", "BEKH",
   "Bekendtgørelse om landsplandirektiv for to arealer til højspændingsstationer i hhv. Køge Kommune og Stevns Kommune", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 7, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 7, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 5, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "2", 0⟩, ⟨"§ 1, stk. 2", "11", 0⟩, ⟨"§ 6, stk. 6", "3", 0⟩, ⟨"§ 6, stk. 6", "6", 0⟩, ⟨"§ 10, stk. 6", "8", 0⟩, ⟨"§ 10, stk. 6", "10", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260071505
