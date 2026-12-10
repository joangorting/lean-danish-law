import DkLaw.Basic

namespace DkLaw.D.B19990089605
open DkLaw

def law : Law :=
  ⟨"B19990089605", "/eli/lta/1999/896", "BEKH",
   "Bekendtgørelse om valg af medlemmer til provstiudvalg på Færøerne i 2000", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19990089605
