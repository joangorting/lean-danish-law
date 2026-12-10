import DkLaw.Basic

namespace DkLaw.D.B20250166305
open DkLaw

def law : Law :=
  ⟨"B20250166305", "/eli/lta/2025/1663", "BEKH",
   "Bekendtgørelse om ikke-autoriserede persongrupper inden for sundhedsvæsenet, der er omfattet af Sundhedsvæsenets Disciplinærnævns virksomhed", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 3, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "2", 0⟩, ⟨"§ 3, stk. 2", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250166305
