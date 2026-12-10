import DkLaw.Basic

namespace DkLaw.D.B19930009605
open DkLaw

def law : Law :=
  ⟨"B19930009605", "/eli/lta/1993/96", "BEKH",
   "Bekendtgørelse om regulering af erstatningsbeløb i henhold til færdselslov for Grønland", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19930009605
