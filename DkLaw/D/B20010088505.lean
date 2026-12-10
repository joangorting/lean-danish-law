import DkLaw.Basic

namespace DkLaw.D.B20010088505
open DkLaw

def law : Law :=
  ⟨"B20010088505", "/eli/lta/2001/885", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om Fredning af Fugle- og Dyrelivet paa en Del af Sdr. Vosborg Hede i Ulfborg Sogn i Ringkøbing Amt", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20010088505
