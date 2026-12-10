import DkLaw.Basic

namespace DkLaw.D.A19860033030
open DkLaw

def law : Law :=
  ⟨"A19860033030", "/eli/lta/1986/330", "LOVH",
   "Lov om til- og ombygning m.v. af Nationalmuseet", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19860033030
