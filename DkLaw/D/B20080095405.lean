import DkLaw.Basic

namespace DkLaw.D.B20080095405
open DkLaw

def law : Law :=
  ⟨"B20080095405", "/eli/lta/2008/954", "BEKH",
   "Bekendtgørelse om ophævelse af forskellige bekendtgørelser på Miljøministeriets område", "",
   (.node .leaf "1" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20080095405
