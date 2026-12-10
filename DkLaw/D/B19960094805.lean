import DkLaw.Basic

namespace DkLaw.D.B19960094805
open DkLaw

def law : Law :=
  ⟨"B19960094805", "/eli/lta/1996/948", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om afgift ved produktion og omsætning af damørred", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19960094805
