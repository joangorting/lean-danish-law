import DkLaw.Basic

namespace DkLaw.D.B20260095005
open DkLaw

def law : Law :=
  ⟨"B20260095005", "/eli/lta/2026/950", "BEKH",
   "Bekendtgørelse om kommunale forskrifter om udskiftning eller nedlæggelse af ældre brændeovne og pejseindsatse i områder med kollektiv varmeforsyning", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 1", "5", 0⟩, ⟨"§ 4, stk. 1", "11", 0⟩, ⟨"§ 4, stk. 1", "2", 0⟩, ⟨"§ 5, stk. 3", "4", 0⟩, ⟨"§ 6", "2", 0⟩, ⟨"§ 6", "7", 3⟩, ⟨"§ 7, stk. 1", "4", 0⟩, ⟨"§ 8", "4", 0⟩, ⟨"§ 9, stk. 1", "4", 0⟩, ⟨"§ 11", "4", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260095005
