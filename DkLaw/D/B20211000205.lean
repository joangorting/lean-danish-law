import DkLaw.Basic

namespace DkLaw.D.B20211000205
open DkLaw

def law : Law :=
  ⟨"B20211000205", "/eli/retsinfo/2021/10002", "BEKH",
   "BL 1-2 Bestemmelser om ophævelse af bestemmelser om vedligeholdelse af luftfartøjer, der udelukkende anvendes til privatflyvning, bortset fra firmaflyvning Udgave 3, 28. oktober 2021", "BL 1-2",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20211000205
