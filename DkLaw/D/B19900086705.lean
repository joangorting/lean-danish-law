import DkLaw.Basic

namespace DkLaw.D.B19900086705
open DkLaw

def law : Law :=
  ⟨"B19900086705", "/eli/lta/1990/867", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om varers tarifering i henhold til brugstariffen", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19900086705
