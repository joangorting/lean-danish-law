import DkLaw.Basic

namespace DkLaw.D.B20260106105
open DkLaw

def law : Law :=
  ⟨"B20260106105", "/eli/lta/2026/1061", "BEKH",
   "Bekendtgørelse om betaling for myndighedsbehandling i Forsyningstilsynet efter lov om miljøbeskyttelse", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "2", 0⟩, ⟨"§ 4", "2", 1⟩, ⟨"§ 5", "2", 1⟩, ⟨"§ 6", "2", 1⟩, ⟨"§ 7", "2", 0⟩, ⟨"§ 9", "49 c", 1⟩, ⟨"§ 10, stk. 2", "3", 0⟩, ⟨"§ 10, stk. 2", "6", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 9", "§ 49 c", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260106105
