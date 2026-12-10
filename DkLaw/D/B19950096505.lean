import DkLaw.Basic

namespace DkLaw.D.B19950096505
open DkLaw

def law : Law :=
  ⟨"B19950096505", "/eli/lta/1995/965", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om opbevaring og benyttelse af optagelser af radio- og fjernsynsudsendelser, som er foretaget inden for undervisningsvirksomhed", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19950096505
