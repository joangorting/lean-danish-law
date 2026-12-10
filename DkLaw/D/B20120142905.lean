import DkLaw.Basic

namespace DkLaw.D.B20120142905
open DkLaw

def law : Law :=
  ⟨"B20120142905", "/eli/lta/2012/1429", "BEKH",
   "Bekendtgørelse for Grønland om kredsretternes tingsteder", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20120142905
