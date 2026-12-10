import DkLaw.Basic

namespace DkLaw.D.B19950082905
open DkLaw

def law : Law :=
  ⟨"B19950082905", "/eli/lta/1995/829", "BEKH",
   "Bekendtgørelse om ændring i ministeriernes forretningsområder (Sager om den maritime afgrænsningslovgivning)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19950082905
