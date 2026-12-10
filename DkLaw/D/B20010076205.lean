import DkLaw.Basic

namespace DkLaw.D.B20010076205
open DkLaw

def law : Law :=
  ⟨"B20010076205", "/eli/lta/2001/762", "BEKH",
   "Bekendtgørelse om gruppeforsikringen i Grønland", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20010076205
