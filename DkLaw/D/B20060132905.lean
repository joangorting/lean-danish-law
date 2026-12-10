import DkLaw.Basic

namespace DkLaw.D.B20060132905
open DkLaw

def law : Law :=
  ⟨"B20060132905", "/eli/lta/2006/1329", "BEKH",
   "Bekendtgørelse om betaling for helbredsoplysninger til brug for Nævnet for Helbredsbedømmelser i Tjenestemandssager (Helbredsnævnet).", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ (.node .leaf "7" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "2", 2⟩, ⟨"§ 3, stk. 2", "2", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20060132905
