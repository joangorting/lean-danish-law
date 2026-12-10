import DkLaw.Basic

namespace DkLaw.D.B20060146805
open DkLaw

def law : Law :=
  ⟨"B20060146805", "/eli/lta/2006/1468", "BEKH",
   "Bekendtgørelse for Grønland om grundlagsrente for livsforsikringsvirksomhed", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060146805
