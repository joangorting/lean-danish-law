import DkLaw.Basic

namespace DkLaw.D.B19700042105
open DkLaw

def law : Law :=
  ⟨"B19700042105", "/eli/lta/1970/421", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområder (kollegielovens administration)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19700042105
