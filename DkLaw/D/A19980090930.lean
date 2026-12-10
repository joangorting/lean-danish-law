import DkLaw.Basic

namespace DkLaw.D.A19980090930
open DkLaw

def law : Law :=
  ⟨"A19980090930", "/eli/lta/1998/909", "LOVH",
   "Lov om ophævelse af lov om afgift ved overdragelse af aktier m.v. (aktieafgiftsloven)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19980090930
