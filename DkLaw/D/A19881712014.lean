import DkLaw.Basic

namespace DkLaw.D.A19881712014
open DkLaw

def law : Law :=
  ⟨"A19881712014", "/eli/retsinfo/1988/17120", "DSKH",
   "Datasammenskrivning af lov om det lollandske digelag", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "2", 0⟩, ⟨"§ 2", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19881712014
