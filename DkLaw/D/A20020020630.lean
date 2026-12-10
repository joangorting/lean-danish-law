import DkLaw.Basic

namespace DkLaw.D.A20020020630
open DkLaw

def law : Law :=
  ⟨"A20020020630", "/eli/lta/2002/206", "LOVH",
   "Lov om ophævelse af lov om Kulturministeriets Udviklingsfond", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20020020630
