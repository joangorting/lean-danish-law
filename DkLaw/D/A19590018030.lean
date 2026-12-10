import DkLaw.Basic

namespace DkLaw.D.A19590018030
open DkLaw

def law : Law :=
  ⟨"A19590018030", "/eli/lta/1959/180", "LOVH",
   "Lov om anvendelse af overskuddet i visse krigsforsikringsforbund.", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "1", 0⟩, ⟨"§ 2", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19590018030
