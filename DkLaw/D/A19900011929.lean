import DkLaw.Basic

namespace DkLaw.D.A19900011929
open DkLaw

def law : Law :=
  ⟨"A19900011929", "/eli/lta/1990/119", "LBKH",
   "Bekendtgørelse af lov om kontrol med overholdelsen af EØF's forordning nr. 11/1960 om afskaffelse af forskelsbehandling med hensyn til transportpriser og transportvilkår", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 5, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 1⟩, ⟨"§ 2, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 3, stk. 1", "2", 1⟩, ⟨"§ 3, stk. 3", "1", 2⟩, ⟨"§ 3, stk. 4", "1", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19900011929
