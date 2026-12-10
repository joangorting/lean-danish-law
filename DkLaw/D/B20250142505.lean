import DkLaw.Basic

namespace DkLaw.D.B20250142505
open DkLaw

def law : Law :=
  ⟨"B20250142505", "/eli/lta/2025/1425", "BEKH",
   "Bekendtgørelse om kompetencekrav til boligkreditgivere og boligkreditformidlere", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node .leaf "5" ⟨"active", 4, []⟩ .leaf) "6" ⟨"active", 1, []⟩ (.node .leaf "7" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 2", "4", 0⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 5, stk. 4", "3", 0⟩, ⟨"§ 5, stk. 4", "5", 1⟩, ⟨"§ 6", "3", 0⟩, ⟨"§ 6", "5", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250142505
