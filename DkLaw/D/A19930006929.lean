import DkLaw.Basic

namespace DkLaw.D.A19930006929
open DkLaw

def law : Law :=
  ⟨"A19930006929", "/eli/lta/1993/69", "LBKH",
   "Bekendtgørelse af lov for Grønland om fremgangsmåden ved ekspropriation vedrørende ejendom", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19930006929
