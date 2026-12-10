import DkLaw.Basic

namespace DkLaw.D.B20070100405
open DkLaw

def law : Law :=
  ⟨"B20070100405", "/eli/lta/2007/1004", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse angaaende Forbud mod indførsel af Benmel m.m.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20070100405
