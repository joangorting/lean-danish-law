import DkLaw.Basic

namespace DkLaw.D.B19960069105
open DkLaw

def law : Law :=
  ⟨"B19960069105", "/eli/lta/1996/691", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om regler for anmeldelse af aftaler og vedtagelser til Konkurrencerådet", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19960069105
