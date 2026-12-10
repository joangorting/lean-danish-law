import DkLaw.Basic

namespace DkLaw.D.B20050097305
open DkLaw

def law : Law :=
  ⟨"B20050097305", "/eli/lta/2005/973", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om fremgangsmåden ved indeholdelse i løn mv. for ubetalt standsnings- og parkeringsafgift", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20050097305
