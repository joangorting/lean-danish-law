import DkLaw.Basic

namespace DkLaw.D.B20070143405
open DkLaw

def law : Law :=
  ⟨"B20070143405", "/eli/lta/2007/1434", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om overførsel af opgaver vedrørende dyrehold, husdyrgødning, ferskvandsdambrug, genteknologi, vandløb, okker og mikrobiologiske bekæmpelsesmidler fra Milj", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20070143405
