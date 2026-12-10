import DkLaw.Basic

namespace DkLaw.D.B19960102605
open DkLaw

def law : Law :=
  ⟨"B19960102605", "/eli/lta/1996/1026", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om særlig supplerende regulering af fiskeriet efter torsk og kuller i Nordsøen for visse fartøjer", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19960102605
