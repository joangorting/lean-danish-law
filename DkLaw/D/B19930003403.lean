import DkLaw.Basic

namespace DkLaw.D.B19930003403
open DkLaw

def law : Law :=
  ⟨"B19930003403", "/eli/lta/1993/34", "ANDH",
   "Anordning for Grønland om visse forholdsregler mod Serbien og Montenegro ('Forbundsrepublikken Jugoslavien')", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19930003403
