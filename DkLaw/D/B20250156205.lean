import DkLaw.Basic

namespace DkLaw.D.B20250156205
open DkLaw

def law : Law :=
  ⟨"B20250156205", "/eli/lta/2025/1562", "BEKH",
   "Bekendtgørelse om kommuners og regioners ydelse af betaling til operatører af offentligt tilgængelige ladepunkter", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 3", "1", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250156205
