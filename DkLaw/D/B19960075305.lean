import DkLaw.Basic

namespace DkLaw.D.B19960075305
open DkLaw

def law : Law :=
  ⟨"B19960075305", "/eli/lta/1996/753", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområde (Sagen om det internationale nukleare samarbejde)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19960075305
