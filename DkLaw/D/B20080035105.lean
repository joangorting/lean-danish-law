import DkLaw.Basic

namespace DkLaw.D.B20080035105
open DkLaw

def law : Law :=
  ⟨"B20080035105", "/eli/lta/2008/351", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om realkreditinstitutters indberetning af lånetilbud", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20080035105
