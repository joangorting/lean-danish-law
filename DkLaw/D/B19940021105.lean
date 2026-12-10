import DkLaw.Basic

namespace DkLaw.D.B19940021105
open DkLaw

def law : Law :=
  ⟨"B19940021105", "/eli/lta/1994/211", "BEKH",
   "Bekendtgørelse om regulering af erstatningsbeløb i henhold til færdselslov for Grønland", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19940021105
