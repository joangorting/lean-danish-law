import DkLaw.Basic

namespace DkLaw.D.B19900053605
open DkLaw

def law : Law :=
  ⟨"B19900053605", "/eli/lta/1990/536", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om maksimaltakster for undersøgelser af prøver af mælk og mejeriprodukter og af foder- og gødningsstoffer samt grundforbedringmidler", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19900053605
