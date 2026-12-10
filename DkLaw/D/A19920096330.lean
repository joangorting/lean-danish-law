import DkLaw.Basic

namespace DkLaw.D.A19920096330
open DkLaw

def law : Law :=
  ⟨"A19920096330", "/eli/lta/1992/963", "LOVH",
   "Lov om Danmarks tiltrædelse af aftale om Det Europæiske Økonomiske Samarbejdsområde (* 1)", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19920096330
