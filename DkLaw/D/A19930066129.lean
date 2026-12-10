import DkLaw.Basic

namespace DkLaw.D.A19930066129
open DkLaw

def law : Law :=
  ⟨"A19930066129", "/eli/lta/1993/661", "LBKH",
   "Bekendtgørelse af lov om pension til statens tjenestemænd m.v. i Grønland", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19930066129
