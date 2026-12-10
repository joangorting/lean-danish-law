import DkLaw.Basic

namespace DkLaw.D.B20080116605
open DkLaw

def law : Law :=
  ⟨"B20080116605", "/eli/lta/2008/1166", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om ikrafttræden af EF-direktiv om tilnærmelse af medlemsstaternes lovgivning om elektriske apparater, der anvendes i læge- og dyrlægepraksis, som ændret v", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20080116605
