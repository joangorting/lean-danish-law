import DkLaw.Basic

namespace DkLaw.D.B19961792705
open DkLaw

def law : Law :=
  ⟨"B19961792705", "/eli/retsinfo/1996/17927", "BEKH",
   "Bestemmelser om nationalt VHF-telefonistbevis", "BL 6-60",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19961792705
