import DkLaw.Basic

namespace DkLaw.D.B19820021005
open DkLaw

def law : Law :=
  ⟨"B19820021005", "/eli/lta/1982/210", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområder (Lov om statens bygge- og boligfond fra miljøministeriet til boligministeriet)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19820021005
