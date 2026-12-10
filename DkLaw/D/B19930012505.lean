import DkLaw.Basic

namespace DkLaw.D.B19930012505
open DkLaw

def law : Law :=
  ⟨"B19930012505", "/eli/lta/1993/125", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområder (Opgørelsen af statstilskud til kommuner og amtskommuner)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19930012505
