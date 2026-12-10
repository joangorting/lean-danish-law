import DkLaw.Basic

namespace DkLaw.D.B19931707205
open DkLaw

def law : Law :=
  ⟨"B19931707205", "/eli/retsinfo/1993/17072", "BEKH",
   "Bestemmelser om erhvervsmæssig ambulanceflyvning og sygetransport", "BL 5-1, 5. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19931707205
