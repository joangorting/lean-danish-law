import DkLaw.Basic

namespace DkLaw.D.A19950030130
open DkLaw

def law : Law :=
  ⟨"A19950030130", "/eli/lta/1995/301", "LOVH",
   "Lov om anvendelsen af Det Europæiske Fællesskabs forordninger om EF-sortsbeskyttelse", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19950030130
