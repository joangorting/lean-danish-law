import DkLaw.Basic

namespace DkLaw.D.B19650019805
open DkLaw

def law : Law :=
  ⟨"B19650019805", "/eli/lta/1965/198", "BEKH",
   "Bekendtgørelse vedrørende loven om Arbejdsmarkedets Tillægspension. (Om optagelse af tjenestemænd m.fl. i ordningen).", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19650019805
