import DkLaw.Basic

namespace DkLaw.D.A16652000130
open DkLaw

def law : Law :=
  ⟨"A16652000130", "/eli/retsinfo/1665/20001", "LOVH",
   "Lex Regia (Konge-Lov)", "Kongeloven",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A16652000130
