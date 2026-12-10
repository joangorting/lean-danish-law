import DkLaw.Basic

namespace DkLaw.D.B19880079105
open DkLaw

def law : Law :=
  ⟨"B19880079105", "/eli/lta/1988/791", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om kørselsrestriktioner i tøbrudsperioder", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19880079105
