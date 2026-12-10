import DkLaw.Basic

namespace DkLaw.D.B20110135705
open DkLaw

def law : Law :=
  ⟨"B20110135705", "/eli/lta/2011/1357", "BEKH",
   "Bekendtgørelse om garantibidrag og tarif i 2012 i Arbejdsmarkedets Tillægspension", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 4, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20110135705
