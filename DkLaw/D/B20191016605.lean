import DkLaw.Basic

namespace DkLaw.D.B20191016605
open DkLaw

def law : Law :=
  ⟨"B20191016605", "/eli/retsinfo/2019/10166", "BEKH",
   "BL 5-24 Operationelle bestemmelser for intern flyvning i Grønland samt for transitflyvning af Nuuk flyveinformationsregion (FIR) Udgave 3, 6. december 2019", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20191016605
