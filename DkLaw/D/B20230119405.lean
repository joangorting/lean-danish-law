import DkLaw.Basic

namespace DkLaw.D.B20230119405
open DkLaw

def law : Law :=
  ⟨"B20230119405", "/eli/lta/2023/1194", "BEKH",
   "Bekendtgørelse om befordring og skabeloner til forløbsplan, ressourcepapir og uddannelsesbevis ved særligt tilrettelagt ungdomsuddannelse (stu)", "",
   (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 4, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 4, []⟩ (.node .leaf "7" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 6, stk. 3", "1", 2⟩, ⟨"§ 6, stk. 4", "1", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230119405
