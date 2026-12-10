import DkLaw.Basic

namespace DkLaw.D.B19940060205
open DkLaw

def law : Law :=
  ⟨"B19940060205", "/eli/lta/1994/602", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om forbud mod afholdelse af skuer, udstillinger og markeder m.v. for fjerkræ på grund af infektiøs laryngotracheitis", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19940060205
