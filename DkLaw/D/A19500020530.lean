import DkLaw.Basic

namespace DkLaw.D.A19500020530
open DkLaw

def law : Law :=
  ⟨"A19500020530", "/eli/lta/1950/205", "LOVH",
   "Lov om ophævelse af Dansk-islandsk Forbundslov m.m.", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "6", 1⟩, ⟨"§ 2, stk. 3", "2", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2, stk. 1", "§ 6", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19500020530
