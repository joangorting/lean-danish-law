import DkLaw.Basic

namespace DkLaw.D.B19940090903
open DkLaw

def law : Law :=
  ⟨"B19940090903", "/eli/lta/1994/909", "ANDH",
   "Anordning for Færøerne om visse forholdsregler mod Irak (* 1)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19940090903
