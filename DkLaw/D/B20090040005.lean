import DkLaw.Basic

namespace DkLaw.D.B20090040005
open DkLaw

def law : Law :=
  ⟨"B20090040005", "/eli/lta/2009/400", "BEKH",
   "Bekendtgørelse om administration af tilskud til grøn ordning", "",
   (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "2" ⟨"active", 5, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 3, []⟩ (.node .leaf "7" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 4", "1", 0⟩, ⟨"§ 3", "1", 0⟩, ⟨"§ 4", "2", 3⟩, ⟨"§ 6, stk. 2", "1", 0⟩, ⟨"§ 6, stk. 2", "2", 0⟩, ⟨"§ 6, stk. 3", "6", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20090040005
