import DkLaw.Basic

namespace DkLaw.D.B20260071905
open DkLaw

def law : Law :=
  ⟨"B20260071905", "/eli/lta/2026/719", "BEKH",
   "Bekendtgørelse om leverandøraftaler ved tidsbegrænset bostøtte efter § 85 a, stk. 3, i lov om social service", "",
   (.node (.node (.node .leaf "1" ⟨"active", 6, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 3", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260071905
