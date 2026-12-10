import DkLaw.Basic

namespace DkLaw.D.B20030982205
open DkLaw

def law : Law :=
  ⟨"B20030982205", "/eli/retsinfo/2003/9822", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om Troldhede, Nr. Vium og Søby Vildtreservat", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20030982205
