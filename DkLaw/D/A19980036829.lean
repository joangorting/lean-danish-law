import DkLaw.Basic

namespace DkLaw.D.A19980036829
open DkLaw

def law : Law :=
  ⟨"A19980036829", "/eli/lta/1998/368", "LBKH",
   "Bekendtgørelse af Lov om mineralske råstoffer i Grønland (råstofloven)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19980036829
