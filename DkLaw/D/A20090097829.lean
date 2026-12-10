import DkLaw.Basic

namespace DkLaw.D.A20090097829
open DkLaw

def law : Law :=
  ⟨"A20090097829", "/eli/lta/2009/978", "LBKH",
   "Bekendtgørelse af lov om frigørelse for visse tilskudsbestemmelser m.v.", "Frigørelsesloven",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 7, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node .leaf "4 a" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "1", 2⟩, ⟨"§ 2, stk. 3", "1", 2⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 3, stk. 2", "2", 2⟩, ⟨"§ 3, stk. 4", "3", 1⟩, ⟨"§ 3, stk. 4", "3", 2⟩, ⟨"§ 3, stk. 7", "4", 0⟩, ⟨"§ 4, stk. 1", "3", 5⟩, ⟨"§ 4, stk. 2", "4", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20090097829
