import DkLaw.Basic

namespace DkLaw.D.A19640002830
open DkLaw

def law : Law :=
  ⟨"A19640002830", "/eli/lta/1964/28", "LOVH",
   "Lov om en investeringsfond for Færøerne m.v.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19640002830
