import DkLaw.Basic

namespace DkLaw.D.B20130016705
open DkLaw

def law : Law :=
  ⟨"B20130016705", "/eli/lta/2013/167", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om informations- og indholdstjenester med integreret taksering (tidligere service 900-tjenester)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20130016705
