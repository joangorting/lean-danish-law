import DkLaw.Basic

namespace DkLaw.D.B20070124205
open DkLaw

def law : Law :=
  ⟨"B20070124205", "/eli/lta/2007/1242", "BEKH",
   "Bekendtgørelse om oplysninger på årsopgørelsen om forskudsopgørelsen for det kommende indkomstår", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "1", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20070124205
