import DkLaw.Basic

namespace DkLaw.D.B19390024205
open DkLaw

def law : Law :=
  ⟨"B19390024205", "/eli/lta/1939/242", "BEKH",
   "Bekendtgørelse om inddragelse af Hobro Vesterfjord under de for ferske vande gældende retsregler.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19390024205
