import DkLaw.Basic

namespace DkLaw.D.B20260120605
open DkLaw

def law : Law :=
  ⟨"B20260120605", "/eli/lta/2026/1206", "BEKH",
   "Bekendtgørelse om underretning af Arbejdsmarkedets Erhvervssikring om visse kræftformer, der kan være erhvervsbetingede", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 1⟩, ⟨"§ 3, stk. 1", "1", 2⟩, ⟨"§ 5, stk. 1", "1", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260120605
