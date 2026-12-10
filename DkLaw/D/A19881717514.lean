import DkLaw.Basic

namespace DkLaw.D.A19881717514
open DkLaw

def law : Law :=
  ⟨"A19881717514", "/eli/retsinfo/1988/17175", "DSKH",
   "Datasammenskrivning af lov om visse hovedlandevejsstrækninger", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "1", 0⟩, ⟨"§ 3", "2", 0⟩, ⟨"§ 4", "1", 3⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 4", "§ 1, stk. 3", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19881717514
