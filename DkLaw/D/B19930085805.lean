import DkLaw.Basic

namespace DkLaw.D.B19930085805
open DkLaw

def law : Law :=
  ⟨"B19930085805", "/eli/lta/1993/858", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om forbud mod indførsel af svin og svinekød fra Forbundsrepublikken Tyskland", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19930085805
