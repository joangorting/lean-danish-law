import DkLaw.Basic

namespace DkLaw.D.B20090123505
open DkLaw

def law : Law :=
  ⟨"B20090123505", "/eli/lta/2009/1235", "BEKH",
   "Bekendtgørelse om garantibidrag og tarif i 2010 i Arbejdsmarkedets Tillægspension", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 4, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20090123505
