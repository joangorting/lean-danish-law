import DkLaw.Basic

namespace DkLaw.D.B20070037505
open DkLaw

def law : Law :=
  ⟨"B20070037505", "/eli/lta/2007/375", "BEKH",
   "Bekendtgørelse for Grønland om livsforsikringsselskabers syge- og ulykkesforsikringsvirksomhed", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20070037505
