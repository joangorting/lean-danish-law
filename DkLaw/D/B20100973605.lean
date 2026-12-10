import DkLaw.Basic

namespace DkLaw.D.B20100973605
open DkLaw

def law : Law :=
  ⟨"B20100973605", "/eli/retsinfo/2010/9736", "BEKH",
   "Bestemmelser om tankning af luftfartøjer, tankningspersonale/tankningstjeneste og tankningsanlæg (BL 3-6 Udgave 3)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20100973605
