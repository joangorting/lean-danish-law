import DkLaw.Basic

namespace DkLaw.D.B20230180805
open DkLaw

def law : Law :=
  ⟨"B20230180805", "/eli/lta/2023/1808", "BEKH",
   "Bekendtgørelse om udbetaling af bonus til private arbejdsgivere, der ansætter elever i uddannelsessporet erhvervsgrunduddannelse efter lov om forberedende grunduddannelse (egu-fgu-bonusordningen)", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node (.node .leaf "4" ⟨"active", 7, []⟩ .leaf) "5" ⟨"active", 3, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 3", "3", 0⟩, ⟨"§ 4, stk. 4", "4", 3⟩, ⟨"§ 4, stk. 5", "1", 0⟩, ⟨"§ 4, stk. 5", "2", 2⟩, ⟨"§ 4, stk. 5", "4", 4⟩, ⟨"§ 5, stk. 2", "2", 2⟩, ⟨"§ 5, stk. 2", "4", 5⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230180805
