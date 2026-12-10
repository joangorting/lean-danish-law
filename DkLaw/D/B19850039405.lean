import DkLaw.Basic

namespace DkLaw.D.B19850039405
open DkLaw

def law : Law :=
  ⟨"B19850039405", "/eli/lta/1985/394", "BEKH",
   "Bekendtgørelse om omprioritering af visse almennyttige boligafdelinger", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 1", "2", 4⟩, ⟨"§ 2, stk. 3", "2", 4⟩, ⟨"§ 3, stk. 1", "2", 4⟩, ⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 4, stk. 1", "2", 4⟩, ⟨"§ 4, stk. 2", "4", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19850039405
