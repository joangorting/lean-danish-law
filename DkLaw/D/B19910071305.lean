import DkLaw.Basic

namespace DkLaw.D.B19910071305
open DkLaw

def law : Law :=
  ⟨"B19910071305", "/eli/lta/1991/713", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om forretningsorden for Arbejdsmarkedets Ankenævn", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19910071305
