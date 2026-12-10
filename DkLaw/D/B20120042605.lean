import DkLaw.Basic

namespace DkLaw.D.B20120042605
open DkLaw

def law : Law :=
  ⟨"B20120042605", "/eli/lta/2012/426", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om udlagt undervisning og Erasmus Mundus-kandidatuddannelser ved universiteterne", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20120042605
