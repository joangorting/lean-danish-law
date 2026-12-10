import DkLaw.Basic

namespace DkLaw.D.B19910019805
open DkLaw

def law : Law :=
  ⟨"B19910019805", "/eli/lta/1991/198", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om kvalitetsbedømmelse af mejeriprodukter og bekendtgørelse om emballagebedømmelse af lurmærket smør", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19910019805
