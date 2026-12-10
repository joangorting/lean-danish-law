import DkLaw.Basic

namespace DkLaw.D.A19650019430
open DkLaw

def law : Law :=
  ⟨"A19650019430", "/eli/lta/1965/194", "LOVH",
   "Lov om ændring i fundats af 18. januar 1760 for Arne Magnussens Legat (Den arnamagnæanske Stiftelse)", "",
   (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 4, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 2", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19650019430
