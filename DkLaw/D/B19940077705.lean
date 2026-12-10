import DkLaw.Basic

namespace DkLaw.D.B19940077705
open DkLaw

def law : Law :=
  ⟨"B19940077705", "/eli/lta/1994/777", "BEKH",
   "Bekendtgørelse om fredning af Vorsø, Vorsø Kalv og Langøerne samt den omliggende del af fiskeriterritoriet (* 1)", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19940077705
