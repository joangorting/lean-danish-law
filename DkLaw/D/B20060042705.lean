import DkLaw.Basic

namespace DkLaw.D.B20060042705
open DkLaw

def law : Law :=
  ⟨"B20060042705", "/eli/lta/2006/427", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om indførsel af fødevarer m.v. fremstillet af kvæg fra Det Forenede Kongerige og Portugal", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060042705
