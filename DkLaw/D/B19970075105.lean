import DkLaw.Basic

namespace DkLaw.D.B19970075105
open DkLaw

def law : Law :=
  ⟨"B19970075105", "/eli/lta/1997/751", "BEKH",
   "Bekendtgørelse for Grønland om forbud mod kemiske våben", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19970075105
