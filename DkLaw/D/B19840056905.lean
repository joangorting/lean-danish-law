import DkLaw.Basic

namespace DkLaw.D.B19840056905
open DkLaw

def law : Law :=
  ⟨"B19840056905", "/eli/lta/1984/569", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområder (Sager vedrørende visse flyvepladser på Grønland)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19840056905
