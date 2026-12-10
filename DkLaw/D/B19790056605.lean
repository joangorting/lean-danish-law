import DkLaw.Basic

namespace DkLaw.D.B19790056605
open DkLaw

def law : Law :=
  ⟨"B19790056605", "/eli/lta/1979/566", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområder (Sager vedrørende lovgivningen om boligydelse til pensionister fra socialministeriet til boligministeriet)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19790056605
