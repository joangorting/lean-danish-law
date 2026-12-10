import DkLaw.Basic

namespace DkLaw.D.B20170947205
open DkLaw

def law : Law :=
  ⟨"B20170947205", "/eli/retsinfo/2017/9472", "BEKH",
   "BL 6-10 Bestemmelser om ophævelse af bestemmelser om pilotcertifikater/beviser, flyvemaskine og helikopter Udgave 2, 1. juni 2017", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20170947205
