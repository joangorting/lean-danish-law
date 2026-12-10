import DkLaw.Basic

namespace DkLaw.D.B20221039705
open DkLaw

def law : Law :=
  ⟨"B20221039705", "/eli/retsinfo/2022/10397", "BEKH",
   "BL 7-20 Bestemmelser om forbud mod eller indskrænkning af luftfart inden for visse områder (Udgave 6, 16. december 2022)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20221039705
