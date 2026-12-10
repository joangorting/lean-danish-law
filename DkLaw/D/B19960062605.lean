import DkLaw.Basic

namespace DkLaw.D.B19960062605
open DkLaw

def law : Law :=
  ⟨"B19960062605", "/eli/lta/1996/626", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om skiltning med pris for visse restaurationsvarer og bekendtgørelse om prisskiltning i frisørsaloner.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19960062605
