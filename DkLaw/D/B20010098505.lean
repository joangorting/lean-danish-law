import DkLaw.Basic

namespace DkLaw.D.B20010098505
open DkLaw

def law : Law :=
  ⟨"B20010098505", "/eli/lta/2001/985", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om vin og spiritus", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20010098505
