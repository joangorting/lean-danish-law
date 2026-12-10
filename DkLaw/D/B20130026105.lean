import DkLaw.Basic

namespace DkLaw.D.B20130026105
open DkLaw

def law : Law :=
  ⟨"B20130026105", "/eli/lta/2013/261", "BEKH",
   "Bekendtgørelse om garantibidrag og tarif ved køb af pensionsret i Arbejdsmarkedets Tillægspension den 1. januar 2013 for indeståender på særskilte konti den 31. december 2012 i den supplerende arbejds", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20130026105
