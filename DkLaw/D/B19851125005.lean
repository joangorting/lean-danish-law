import DkLaw.Basic

namespace DkLaw.D.B19851125005
open DkLaw

def law : Law :=
  ⟨"B19851125005", "/eli/retsinfo/1985/11250", "BEKH",
   "Tekniske forskrifter for vejtransport af komprimerede, fordråbede eller under tryk opløste luftarter (Klasse 2, lukket klasse) (* 1)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19851125005
