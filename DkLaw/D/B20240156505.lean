import DkLaw.Basic

namespace DkLaw.D.B20240156505
open DkLaw

def law : Law :=
  ⟨"B20240156505", "/eli/lta/2024/1565", "BEKH",
   "Bekendtgørelse om visse typer af bygningsarbejder vedrørende fredede bygninger, der ikke kræver forudgående tilladelse", "Underretningsbekendtgørelsen",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "3", 0⟩, ⟨"§ 3", "2", 0⟩, ⟨"§ 4", "2", 0⟩, ⟨"§ 5, stk. 3", "2", 0⟩, ⟨"§ 6", "4", 0⟩, ⟨"§ 6", "5", 0⟩, ⟨"§ 7, stk. 1", "7", 2⟩, ⟨"§ 7, stk. 1", "7", 3⟩, ⟨"§ 8, stk. 1", "2", 0⟩, ⟨"§ 8, stk. 1", "7", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240156505
