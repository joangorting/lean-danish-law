import DkLaw.Basic

namespace DkLaw.D.B19980058605
open DkLaw

def law : Law :=
  ⟨"B19980058605", "/eli/lta/1998/586", "BEKH",
   "Bekendtgørelse om ophævelse af lov om danske skibes forsikring mod krigsfare", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19980058605
