import DkLaw.Basic

namespace DkLaw.D.B19881003005
open DkLaw

def law : Law :=
  ⟨"B19881003005", "/eli/retsinfo/1988/10030", "BEKH",
   "Teknisk forskrift for hjælpesejl i maskindrevne skibe (* 1)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19881003005
