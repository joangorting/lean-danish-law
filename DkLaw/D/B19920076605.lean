import DkLaw.Basic

namespace DkLaw.D.B19920076605
open DkLaw

def law : Law :=
  ⟨"B19920076605", "/eli/lta/1992/766", "BEKH",
   "Bekendtgørelse om regulering af erstatningsbeløb i henhold til færdselslov for Grønland", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19920076605
