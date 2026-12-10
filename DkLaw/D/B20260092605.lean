import DkLaw.Basic

namespace DkLaw.D.B20260092605
open DkLaw

def law : Law :=
  ⟨"B20260092605", "/eli/lta/2026/926", "BEKH",
   "Bekendtgørelse for Grønland om ikrafttræden af konvention mellem Danmark, Finland, Island, Norge og Sverige om arv og dødsboskifte", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20260092605
