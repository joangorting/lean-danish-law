import DkLaw.Basic

namespace DkLaw.D.A19940096830
open DkLaw

def law : Law :=
  ⟨"A19940096830", "/eli/lta/1994/968", "LOVH",
   "Lov om Den Europæiske Unions udvidelse med Norge, Østrig, Finland og Sverige", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19940096830
