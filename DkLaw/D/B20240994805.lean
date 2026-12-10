import DkLaw.Basic

namespace DkLaw.D.B20240994805
open DkLaw

def law : Law :=
  ⟨"B20240994805", "/eli/retsinfo/2024/9948", "BEKH",
   "BL 7-17 Bestemmelser om meteorologisk tjeneste og meteorologisk udstyr (Udgave 4, 7. november 2024)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20240994805
