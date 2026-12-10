import DkLaw.Basic

namespace DkLaw.D.B19540012105
open DkLaw

def law : Law :=
  ⟨"B19540012105", "/eli/lta/1954/121", "BEKH",
   "Bekendtgørelse om den mellem Danmark, Finland, Island, Norge og Sverige indgåede konvention indeholdende internationalprivatretlige bestemmelser om ægteskab, adoption og værgemål.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19540012105
