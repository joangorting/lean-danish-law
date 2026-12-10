import DkLaw.Basic

namespace DkLaw.D.B20040971005
open DkLaw

def law : Law :=
  ⟨"B20040971005", "/eli/retsinfo/2004/9710", "BEKH",
   "Bekendtgørelse for Grønland om finansielle rapporter for forsikringsselskaber og tværgående pensionskasser", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20040971005
