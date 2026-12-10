import DkLaw.Basic

namespace DkLaw.D.A19920024030
open DkLaw

def law : Law :=
  ⟨"A19920024030", "/eli/lta/1992/240", "LOVH",
   "Lov om ophævelse af lov om erstatning for skader ved LSD-behandling og om ændring af ligningsloven", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 3, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 3", "3", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19920024030
