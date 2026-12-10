import DkLaw.Basic

namespace DkLaw.D.B20250088505
open DkLaw

def law : Law :=
  ⟨"B20250088505", "/eli/lta/2025/885", "BEKH",
   "Bekendtgørelse om fastsættelse af klageinstans for afgørelser i sager om aktindsigt, sammenstilling af oplysninger og indsigt i databeskrivelser på Udlændinge- og Integrationsministeriets område", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250088505
