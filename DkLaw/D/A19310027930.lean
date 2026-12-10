import DkLaw.Basic

namespace DkLaw.D.A19310027930
open DkLaw

def law : Law :=
  ⟨"A19310027930", "/eli/lta/1931/279", "LOVH",
   "Lov vedrørende internationalprivatretlige Bestemmelser mellem Danmark, Finland, Island, Norge og Sverige om Ægteskab, Adoption og Værgemaal.(* 1)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19310027930
