import DkLaw.Basic

namespace DkLaw.D.B20020006405
open DkLaw

def law : Law :=
  ⟨"B20020006405", "/eli/lta/2002/64", "BEKH",
   "Bekendtgørelse om forbud mod ophold på og færdsel gennem forsvarets skydeområder og andre militære områder", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node .leaf "5" ⟨"active", 4, []⟩ .leaf) "6" ⟨"active", 1, []⟩ (.node .leaf "7" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 2⟩, ⟨"§ 1, stk. 1", "3", 2⟩, ⟨"§ 1, stk. 2", "2", 1⟩, ⟨"§ 1, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 4", "2", 0⟩, ⟨"§ 5, stk. 4", "4", 0⟩, ⟨"§ 6", "1", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20020006405
