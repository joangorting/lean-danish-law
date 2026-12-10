import DkLaw.Basic

namespace DkLaw.D.B20060060405
open DkLaw

def law : Law :=
  ⟨"B20060060405", "/eli/lta/2006/604", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om arbejde og indtægter mv. i efterlønsperioden (for medlemmer, som er fyldt 60 år før 1. juli 1999)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060060405
