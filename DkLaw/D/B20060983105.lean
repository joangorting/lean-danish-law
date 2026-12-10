import DkLaw.Basic

namespace DkLaw.D.B20060983105
open DkLaw

def law : Law :=
  ⟨"B20060983105", "/eli/retsinfo/2006/9831", "BEKH",
   "Bestemmelser om etablering af flyvepladsledelse på godkendte flyvepladser mv. (BL 3-18, 3. udgave)", "BL 3-18, 3. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060983105
