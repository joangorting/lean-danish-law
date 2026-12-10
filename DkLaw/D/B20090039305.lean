import DkLaw.Basic

namespace DkLaw.D.B20090039305
open DkLaw

def law : Law :=
  ⟨"B20090039305", "/eli/lta/2009/393", "BEKH",
   "Bekendtgørelse om krav til tolke, der anvendes af myndigheder på Ministeriet for Flygtninge, Indvandrere og Integrations område", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 3", "3", 0⟩, ⟨"§ 2, stk. 4", "3", 0⟩, ⟨"§ 3", "2", 3⟩, ⟨"§ 3", "2", 4⟩, ⟨"§ 4, stk. 1", "2", 3⟩, ⟨"§ 4, stk. 1", "2", 4⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 1", "2", 3⟩, ⟨"§ 5, stk. 1", "2", 4⟩, ⟨"§ 6, stk. 1", "2", 3⟩, ⟨"§ 6, stk. 1", "2", 4⟩, ⟨"§ 6, stk. 2", "5", 0⟩, ⟨"§ 7, stk. 1", "2", 3⟩, ⟨"§ 7, stk. 1", "2", 4⟩, ⟨"§ 8", "2", 3⟩, ⟨"§ 8", "2", 4⟩, ⟨"§ 8", "5", 0⟩, ⟨"§ 8", "7", 0⟩, ⟨"§ 9, stk. 1", "2", 3⟩, ⟨"§ 10", "2", 3⟩, ⟨"§ 10", "2", 4⟩, ⟨"§ 10", "5", 0⟩, ⟨"§ 10", "7", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20090039305
