import DkLaw.Basic

namespace DkLaw.D.A19921594014
open DkLaw

def law : Law :=
  ⟨"A19921594014", "/eli/retsinfo/1992/15940", "DSKH",
   "Datasammenskrivning af lov om brugen af røntgenstråler m.v.", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node .leaf "8" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5", "1", 0⟩, ⟨"§ 5", "2", 0⟩, ⟨"§ 6", "3", 0⟩, ⟨"§ 7", "5", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19921594014
