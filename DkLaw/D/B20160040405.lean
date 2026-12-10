import DkLaw.Basic

namespace DkLaw.D.B20160040405
open DkLaw

def law : Law :=
  ⟨"B20160040405", "/eli/lta/2016/404", "BEKH",
   "Bekendtgørelse om indhentelse af børneattest ved ansættelse og beskæftigelse af personer i myndigheder m.v. under Kirkeministeriets ressort", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 6, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 0⟩, ⟨"§ 2, stk. 5", "2", 1⟩, ⟨"§ 2, stk. 5", "2", 2⟩, ⟨"§ 2, stk. 5", "2", 3⟩, ⟨"§ 2, stk. 5", "2", 4⟩, ⟨"§ 2, stk. 6", "2", 1⟩, ⟨"§ 2, stk. 6", "2", 2⟩, ⟨"§ 2, stk. 6", "2", 3⟩, ⟨"§ 2, stk. 6", "2", 4⟩, ⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 1", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20160040405
