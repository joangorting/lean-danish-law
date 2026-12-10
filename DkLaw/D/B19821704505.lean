import DkLaw.Basic

namespace DkLaw.D.B19821704505
open DkLaw

def law : Law :=
  ⟨"B19821704505", "/eli/retsinfo/1982/17045", "BEKH",
   "Bestemmelser om skyflyvning med svæveplaner", "BL 7-7, 1. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19821704505
