import DkLaw.Basic

namespace DkLaw.D.B19980063205
open DkLaw

def law : Law :=
  ⟨"B19980063205", "/eli/lta/1998/632", "BEKH",
   "Bekendtgørelse om ophævelse af regulativet for Kongeaaen", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19980063205
