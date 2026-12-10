import DkLaw.Basic

namespace DkLaw.D.B19910075405
open DkLaw

def law : Law :=
  ⟨"B19910075405", "/eli/lta/1991/754", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om kvantitativ begrænsning af indførslen af visse jern- og stålplader med oprindelse i Den Tyske Demokratiske Republik (DDR)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19910075405
