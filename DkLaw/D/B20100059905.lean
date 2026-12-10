import DkLaw.Basic

namespace DkLaw.D.B20100059905
open DkLaw

def law : Law :=
  ⟨"B20100059905", "/eli/lta/2010/599", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om faktureringsregler for bogførings-, regnskabs- og revisionsvirksomhed og dermed ligestillet virksomhed", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20100059905
