import DkLaw.Basic

namespace DkLaw.D.B20240054905
open DkLaw

def law : Law :=
  ⟨"B20240054905", "/eli/lta/2024/549", "BEKH",
   "Bekendtgørelse om forsøgsordning med lavere hastighedsgrænse i Rødekro bymidte", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 3, []⟩ (.node .leaf "7" ⟨"active", 4, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 2", "3", 1⟩, ⟨"§ 5", "3", 1⟩, ⟨"§ 7, stk. 4", "7", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240054905
