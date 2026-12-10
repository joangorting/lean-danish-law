import DkLaw.Basic

namespace DkLaw.D.B20260106405
open DkLaw

def law : Law :=
  ⟨"B20260106405", "/eli/lta/2026/1064", "BEKH",
   "Bekendtgørelse om betaling for myndighedsbehandling i Forsyningstilsynet efter lov om elforsyning", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "2", 1⟩, ⟨"§ 3", "84", 10⟩, ⟨"§ 3", "84 a", 5⟩, ⟨"§ 3", "31", 3⟩, ⟨"§ 4", "84", 10⟩, ⟨"§ 4", "84 a", 5⟩, ⟨"§ 5", "72 a", 5⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 3", "§ 84", "missing_para"⟩, ⟨"§ 3", "§ 84 a", "missing_para"⟩, ⟨"§ 3", "§ 31", "missing_para"⟩, ⟨"§ 4", "§ 84", "missing_para"⟩, ⟨"§ 4", "§ 84 a", "missing_para"⟩, ⟨"§ 5", "§ 72 a", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260106405
