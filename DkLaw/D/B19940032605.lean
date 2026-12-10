import DkLaw.Basic

namespace DkLaw.D.B19940032605
open DkLaw

def law : Law :=
  ⟨"B19940032605", "/eli/lta/1994/326", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om statstilskud til hjemmeservice", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19940032605
