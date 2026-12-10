import DkLaw.Basic

namespace DkLaw.D.B19870075105
open DkLaw

def law : Law :=
  ⟨"B19870075105", "/eli/lta/1987/751", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområder (Apotekervæsenets pensionsordning)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19870075105
