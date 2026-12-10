import DkLaw.Basic

namespace DkLaw.D.B20220084905
open DkLaw

def law : Law :=
  ⟨"B20220084905", "/eli/lta/2022/849", "BEKH",
   "Bekendtgørelse om varetagelse af sekretariatsfunktionen for Naturskaderådet, samarbejdet mellem Naturskaderådets sekretariat, forsikringsselskaberne og Miljøministeriet samt om betaling for sekretaria", "",
   (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20220084905
