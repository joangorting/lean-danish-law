import DkLaw.Basic

namespace DkLaw.D.B20060127605
open DkLaw

def law : Law :=
  ⟨"B20060127605", "/eli/lta/2006/1276", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om indretning af klinikker for fysioterapi, på hvilke der ydes behandling med tilskud fra den offentlige sygesikring", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060127605
