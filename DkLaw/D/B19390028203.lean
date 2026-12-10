import DkLaw.Basic

namespace DkLaw.D.B19390028203
open DkLaw

def law : Law :=
  ⟨"B19390028203", "/eli/lta/1939/282", "ANDH",
   "Kongelig Anordning om Ikraftsættelse af de i Kongelig Anordning Nr. 209 af 31. Maj 1938 angaaende visse Neutralitetsbestemmelser indeholdte Forskrifter", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19390028203
