import DkLaw.Basic

namespace DkLaw.D.A20120055230
open DkLaw

def law : Law :=
  ⟨"A20120055230", "/eli/lta/2012/552", "LOVH",
   "Lov om overførsel af forsknings- og rådgivningscenter for genetik, synshandicap og mental retardering Kennedy Centret til Region Hovedstaden", "",
   (.node (.node .leaf "1" ⟨"active", 7, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 4", "1", 2⟩, ⟨"§ 1, stk. 6", "1", 4⟩, ⟨"§ 1, stk. 6", "1", 5⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20120055230
