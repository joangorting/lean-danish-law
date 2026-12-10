import DkLaw.Basic

namespace DkLaw.D.B20250046405
open DkLaw

def law : Law :=
  ⟨"B20250046405", "/eli/lta/2025/464", "BEKH",
   "Bekendtgørelse om forbud mod import og salg til forbrugere af beklædning, fodtøj og visse imprægneringsmidler, der indeholder PFAS", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 4, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 4", "1", 0⟩, ⟨"§ 4, stk. 2", "3", 0⟩, ⟨"§ 5, stk. 1", "3", 1⟩, ⟨"§ 5, stk. 1", "4", 2⟩, ⟨"§ 6, stk. 2", "3", 1⟩, ⟨"§ 6, stk. 2", "3", 2⟩, ⟨"§ 6, stk. 3", "3", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250046405
