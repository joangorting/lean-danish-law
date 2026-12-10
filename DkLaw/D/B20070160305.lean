import DkLaw.Basic

namespace DkLaw.D.B20070160305
open DkLaw

def law : Law :=
  ⟨"B20070160305", "/eli/lta/2007/1603", "BEKH",
   "Bekendtgørelse om ændringer af landets inddeling i kommuner og regioner samt om ændringer af kommunenavne", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20070160305
