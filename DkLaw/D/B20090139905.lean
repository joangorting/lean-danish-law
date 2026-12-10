import DkLaw.Basic

namespace DkLaw.D.B20090139905
open DkLaw

def law : Law :=
  ⟨"B20090139905", "/eli/lta/2009/1399", "BEKH",
   "Bekendtgørelse om revision af tilskud til Center for Aktiv Beskæftigelsesindsats (CABI)", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 7, []⟩ (.node .leaf "8" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "3", 0⟩, ⟨"§ 2, stk. 1", "7", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20090139905
