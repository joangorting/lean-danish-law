import DkLaw.Basic

namespace DkLaw.D.B19970088105
open DkLaw

def law : Law :=
  ⟨"B19970088105", "/eli/lta/1997/881", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområde (Spørgsmål vedr. telekommunikation i Grønland)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19970088105
