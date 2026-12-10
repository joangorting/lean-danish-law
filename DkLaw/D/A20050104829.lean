import DkLaw.Basic

namespace DkLaw.D.A20050104829
open DkLaw

def law : Law :=
  ⟨"A20050104829", "/eli/lta/2005/1048", "LBKH",
   "Bekendtgørelse af lov om arbejdsmiljø i Grønland", "Arbejdsmiljøloven i Grønland",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A20050104829
