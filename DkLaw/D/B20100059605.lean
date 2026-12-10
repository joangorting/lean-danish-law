import DkLaw.Basic

namespace DkLaw.D.B20100059605
open DkLaw

def law : Law :=
  ⟨"B20100059605", "/eli/lta/2010/596", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om fakturering af reparationsarbejde for audio/videoprodukter (radio og tv m.m.)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20100059605
