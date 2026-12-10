import DkLaw.Basic

namespace DkLaw.D.B19990052005
open DkLaw

def law : Law :=
  ⟨"B19990052005", "/eli/lta/1999/520", "BEKH",
   "Bekendtgørelse om ikrafttræden af dele af fiskerilov", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19990052005
