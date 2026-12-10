import DkLaw.Basic

namespace DkLaw.D.B20000028705
open DkLaw

def law : Law :=
  ⟨"B20000028705", "/eli/lta/2000/287", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om forbud mod omsætning af fødevarer forurenet med dioxin", "Dioxinbekendtgørelsen",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20000028705
