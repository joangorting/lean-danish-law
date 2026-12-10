import DkLaw.Basic

namespace DkLaw.D.B19850003705
open DkLaw

def law : Law :=
  ⟨"B19850003705", "/eli/lta/1985/37", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområder (Statens bibliotek og trykkeri for blinde)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19850003705
