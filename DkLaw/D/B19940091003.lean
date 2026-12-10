import DkLaw.Basic

namespace DkLaw.D.B19940091003
open DkLaw

def law : Law :=
  ⟨"B19940091003", "/eli/lta/1994/910", "ANDH",
   "Anordning for Grønland om visse forholdsregler mod Irak", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19940091003
