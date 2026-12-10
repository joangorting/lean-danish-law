import DkLaw.Basic

namespace DkLaw.D.B19520032405
open DkLaw

def law : Law :=
  ⟨"B19520032405", "/eli/lta/1952/324", "BEKH",
   "Bekendtgørelse om inddragelse af Rands fjord under de for ferske vande gældende regler.", "",
   (.node .leaf "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19520032405
