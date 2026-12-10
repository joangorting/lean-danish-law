import DkLaw.Basic

namespace DkLaw.D.A19910019330
open DkLaw

def law : Law :=
  ⟨"A19910019330", "/eli/lta/1991/193", "LOVH",
   "Lov om ophævelse af lov for Grønland om Det offentlige Aftalenævn m.v.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19910019330
