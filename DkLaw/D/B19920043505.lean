import DkLaw.Basic

namespace DkLaw.D.B19920043505
open DkLaw

def law : Law :=
  ⟨"B19920043505", "/eli/lta/1992/435", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om afgift til dækning af omkostningerne ved administration af lov om krigsmateriel m.v.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19920043505
