import DkLaw.Basic

namespace DkLaw.D.B19730042605
open DkLaw

def law : Law :=
  ⟨"B19730042605", "/eli/lta/1973/426", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområder (Sager vedrørende kriminalloven for Grønland)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19730042605
