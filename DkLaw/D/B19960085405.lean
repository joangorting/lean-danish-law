import DkLaw.Basic

namespace DkLaw.D.B19960085405
open DkLaw

def law : Law :=
  ⟨"B19960085405", "/eli/lta/1996/854", "BEKH",
   "Bekendtgørelse om fiskeri i Lønnerup Fjord", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 5", "1", 0⟩, ⟨"§ 5", "2", 1⟩, ⟨"§ 5", "4", 1⟩, ⟨"§ 7", "2", 0⟩, ⟨"§ 7", "4", 0⟩, ⟨"§ 8", "1", 1⟩, ⟨"§ 8", "2", 1⟩, ⟨"§ 8", "3", 0⟩, ⟨"§ 8", "4", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19960085405
