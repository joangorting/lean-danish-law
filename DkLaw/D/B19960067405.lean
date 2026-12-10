import DkLaw.Basic

namespace DkLaw.D.B19960067405
open DkLaw

def law : Law :=
  ⟨"B19960067405", "/eli/lta/1996/674", "BEKH",
   "Bekendtgørelse om stoprist eller spærrenet i fiskeredskaber i visse salte vande", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 5, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "2", 2⟩, ⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 3, stk. 3", "2", 0⟩, ⟨"§ 3, stk. 4", "2", 0⟩, ⟨"§ 3, stk. 4", "3", 3⟩, ⟨"§ 4", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19960067405
