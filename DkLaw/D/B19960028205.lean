import DkLaw.Basic

namespace DkLaw.D.B19960028205
open DkLaw

def law : Law :=
  ⟨"B19960028205", "/eli/lta/1996/282", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om ret for EF-statsborgere m.v. til næring efter næringsloven og restaurationsloven", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19960028205
