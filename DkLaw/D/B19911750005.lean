import DkLaw.Basic

namespace DkLaw.D.B19911750005
open DkLaw

def law : Law :=
  ⟨"B19911750005", "/eli/retsinfo/1991/17500", "BEKH",
   "Bestemmelser om autoriseret kontrollantvirksomhed, praktiske flyveprøver", "BL 6-111",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19911750005
