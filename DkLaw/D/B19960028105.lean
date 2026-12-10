import DkLaw.Basic

namespace DkLaw.D.B19960028105
open DkLaw

def law : Law :=
  ⟨"B19960028105", "/eli/lta/1996/281", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om fravigelse af bopælskrav m.v. i aktieselskabsloven og anpartsselskabsloven", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19960028105
