import DkLaw.Basic

namespace DkLaw.D.B19990077605
open DkLaw

def law : Law :=
  ⟨"B19990077605", "/eli/lta/1999/776", "BEKH",
   "Bekendtgørelse om Grønlands inddeling i retskredse", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19990077605
