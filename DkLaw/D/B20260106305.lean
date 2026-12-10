import DkLaw.Basic

namespace DkLaw.D.B20260106305
open DkLaw

def law : Law :=
  ⟨"B20260106305", "/eli/lta/2026/1063", "BEKH",
   "Bekendtgørelse om betaling for myndighedsbehandling i Forsyningstilsynet efter lov om CO2-fangstaktiviteter i forsyningssektoren", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 2⟩, ⟨"§ 3", "1", 2⟩, ⟨"§ 4, stk. 1", "3", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260106305
