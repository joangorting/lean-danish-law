import DkLaw.Basic

namespace DkLaw.D.B20221039605
open DkLaw

def law : Law :=
  ⟨"B20221039605", "/eli/retsinfo/2022/10396", "BEKH",
   "BL 7-21 Bestemmelser om etablering af lufttrafiktjeneste (Udgave 6, 16. december 2022)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20221039605
