import DkLaw.Basic

namespace DkLaw.D.B19980085505
open DkLaw

def law : Law :=
  ⟨"B19980085505", "/eli/lta/1998/855", "BEKH",
   "Bekendtgørelse om ændring i ministeriernes forretningsområder", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19980085505
