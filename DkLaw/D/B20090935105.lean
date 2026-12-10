import DkLaw.Basic

namespace DkLaw.D.B20090935105
open DkLaw

def law : Law :=
  ⟨"B20090935105", "/eli/retsinfo/2009/9351", "BEKH",
   "Bestemmelser om radioudstyr i dansk registrerede luftfartøjer (BL 1-17, udgave 2)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20090935105
