import DkLaw.Basic

namespace DkLaw.D.B20040122105
open DkLaw

def law : Law :=
  ⟨"B20040122105", "/eli/lta/2004/1221", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om produktionsafgift på ørred, solgt fra danske dambrug", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20040122105
