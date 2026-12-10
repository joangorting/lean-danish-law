import DkLaw.Basic

namespace DkLaw.D.B19920011605
open DkLaw

def law : Law :=
  ⟨"B19920011605", "/eli/lta/1992/116", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om forretningsorden for forsikringsnævnet", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19920011605
