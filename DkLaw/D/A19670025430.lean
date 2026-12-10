import DkLaw.Basic

namespace DkLaw.D.A19670025430
open DkLaw

def law : Law :=
  ⟨"A19670025430", "/eli/lta/1967/254", "LOVH",
   "Lov om begrænsning af danske rederes adgang til at afgive oplysninger til udenlandske myndigheder.", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19670025430
