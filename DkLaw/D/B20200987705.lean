import DkLaw.Basic

namespace DkLaw.D.B20200987705
open DkLaw

def law : Law :=
  ⟨"B20200987705", "/eli/retsinfo/2020/9877", "BEKH",
   "BL 1-10 Bestemmelser om nødradiopejlesendere (ELT og PLB) Udgave 4, 30. november 2020", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20200987705
