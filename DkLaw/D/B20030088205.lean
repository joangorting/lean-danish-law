import DkLaw.Basic

namespace DkLaw.D.B20030088205
open DkLaw

def law : Law :=
  ⟨"B20030088205", "/eli/lta/2003/882", "BEKH",
   "Bekendtgørelse om ophævelse af lov om uddannelses- og erhvervsvejledning", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20030088205
