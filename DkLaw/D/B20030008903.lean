import DkLaw.Basic

namespace DkLaw.D.B20030008903
open DkLaw

def law : Law :=
  ⟨"B20030008903", "/eli/lta/2003/89", "ANDH",
   "Anordning for Grønland om visse forholdsregler mod Sierra Leone", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20030008903
