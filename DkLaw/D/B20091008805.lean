import DkLaw.Basic

namespace DkLaw.D.B20091008805
open DkLaw

def law : Law :=
  ⟨"B20091008805", "/eli/retsinfo/2009/10088", "BEKH",
   "Bestemmelser vedrørende definitioner for flyveoperationer (BL 5-serien)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20091008805
