import DkLaw.Basic

namespace DkLaw.D.B20010087205
open DkLaw

def law : Law :=
  ⟨"B20010087205", "/eli/lta/2001/872", "BEKH",
   "Bekendtgørelse om betaling for administrationen i Det Grønlandske Nævn for Arbejdsskadesikring og Den Sociale Ankestyrelse af de forhold, der er omfattet af anordning om ikrafttræden af lov om sikring", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20010087205
