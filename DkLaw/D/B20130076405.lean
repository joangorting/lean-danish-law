import DkLaw.Basic

namespace DkLaw.D.B20130076405
open DkLaw

def law : Law :=
  ⟨"B20130076405", "/eli/lta/2013/764", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om fund af lavpatogen aviær influenza i Løvel i Viborg Kommune", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20130076405
