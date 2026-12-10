import DkLaw.Basic

namespace DkLaw.D.B19650033505
open DkLaw

def law : Law :=
  ⟨"B19650033505", "/eli/lta/1965/335", "BEKH",
   "Bekendtgørelse vedrørende loven om Arbejdsmarkedets Tillægspension. (Om indbetalingslister).", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19650033505
