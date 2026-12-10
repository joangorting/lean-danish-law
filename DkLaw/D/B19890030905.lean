import DkLaw.Basic

namespace DkLaw.D.B19890030905
open DkLaw

def law : Law :=
  ⟨"B19890030905", "/eli/lta/1989/309", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområder (Bebyggelsesregulering i kommuneplanloven kap. 6)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19890030905
