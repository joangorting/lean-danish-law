import DkLaw.Basic

namespace DkLaw.D.B19960003505
open DkLaw

def law : Law :=
  ⟨"B19960003505", "/eli/lta/1996/35", "BEKH",
   "Bekendtgørelse om ændring i ministeriernes forretningsområder (Statens Istjeneste)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19960003505
