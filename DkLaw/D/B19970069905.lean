import DkLaw.Basic

namespace DkLaw.D.B19970069905
open DkLaw

def law : Law :=
  ⟨"B19970069905", "/eli/lta/1997/699", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområde (Spørgsmål vedrørende regulering af retskrivning i Statstjenesten)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19970069905
