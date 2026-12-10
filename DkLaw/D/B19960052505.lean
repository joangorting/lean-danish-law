import DkLaw.Basic

namespace DkLaw.D.B19960052505
open DkLaw

def law : Law :=
  ⟨"B19960052505", "/eli/lta/1996/525", "BEKH",
   "Bekendtgørelse om betaling for vand efter målt forbrug m.v. på ejendomsniveau", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 1, []⟩ (.node .leaf "7" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 5, stk. 1", "1", 0⟩, ⟨"§ 5, stk. 1", "6", 0⟩, ⟨"§ 5, stk. 1", "1", 2⟩, ⟨"§ 5, stk. 2", "5", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19960052505
