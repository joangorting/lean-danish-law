import DkLaw.Basic

namespace DkLaw.D.B20060060205
open DkLaw

def law : Law :=
  ⟨"B20060060205", "/eli/lta/2006/602", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om overgang til, udtræden af og genindtræden i efterlønsordningen samt optjening af præmie", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060060205
