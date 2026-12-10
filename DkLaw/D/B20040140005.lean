import DkLaw.Basic

namespace DkLaw.D.B20040140005
open DkLaw

def law : Law :=
  ⟨"B20040140005", "/eli/lta/2004/1400", "BEKH",
   "Bekendtgørelse for Grønland om udjævningsreserver inden for kredit- og kautionsforsikring", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20040140005
