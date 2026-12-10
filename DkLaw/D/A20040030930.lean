import DkLaw.Basic

namespace DkLaw.D.A20040030930
open DkLaw

def law : Law :=
  ⟨"A20040030930", "/eli/lta/2004/309", "LOVH",
   "Lov om brug af køberet eller tegningsret til aktier m.v. i ansættelsesforhold", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 2", "5", 1⟩, ⟨"§ 4, stk. 3", "5", 1⟩, ⟨"§ 6", "1", 0⟩, ⟨"§ 7, stk. 1", "3", 0⟩, ⟨"§ 9, stk. 3", "3", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20040030930
