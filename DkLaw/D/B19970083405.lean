import DkLaw.Basic

namespace DkLaw.D.B19970083405
open DkLaw

def law : Law :=
  ⟨"B19970083405", "/eli/lta/1997/834", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om anmeldelse af dambrug", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19970083405
