import DkLaw.Basic

namespace DkLaw.D.B20260002805
open DkLaw

def law : Law :=
  ⟨"B20260002805", "/eli/lta/2026/28", "BEKH",
   "Bekendtgørelse om landsplandirektiv for areal til højspændingsstation i Høje-Taastrup Kommune og kabelovergangsmaster i Ishøj Kommune", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 5, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 8, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 12, []⟩ .leaf) "6" ⟨"active", 9, []⟩ .leaf) "7" ⟨"active", 5, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "2", 0⟩, ⟨"§ 1, stk. 2", "11", 0⟩, ⟨"§ 8", "7", 0⟩, ⟨"§ 9, stk. 1", "4", 0⟩, ⟨"§ 9, stk. 1", "7", 0⟩, ⟨"§ 9, stk. 1", "10", 0⟩, ⟨"§ 10, stk. 4", "4", 0⟩, ⟨"§ 10, stk. 4", "9", 0⟩, ⟨"§ 10, stk. 5", "4", 0⟩, ⟨"§ 10, stk. 5", "9", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260002805
