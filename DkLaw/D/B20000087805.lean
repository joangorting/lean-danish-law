import DkLaw.Basic

namespace DkLaw.D.B20000087805
open DkLaw

def law : Law :=
  ⟨"B20000087805", "/eli/lta/2000/878", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om stadslægeembedet i København", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20000087805
