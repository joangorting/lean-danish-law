import DkLaw.Basic

namespace DkLaw.D.A20000045730
open DkLaw

def law : Law :=
  ⟨"A20000045730", "/eli/lta/2000/457", "LOVH",
   "Lov om opsigelse af dobbeltbeskatningsoverenskomsten mellem Danmark og Singapore", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A20000045730
