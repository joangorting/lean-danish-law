import DkLaw.Basic

namespace DkLaw.D.B19901401005
open DkLaw

def law : Law :=
  ⟨"B19901401005", "/eli/retsinfo/1990/14010", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om Fjordholmene Vildtreservat", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19901401005
