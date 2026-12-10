import DkLaw.Basic

namespace DkLaw.D.B19330032105
open DkLaw

def law : Law :=
  ⟨"B19330032105", "/eli/lta/1933/321", "BEKH",
   "Bekendtgørelse om Fredning af Takstræet (taxus baccata) paa Munkebjerg ved Vejlefjord.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19330032105
