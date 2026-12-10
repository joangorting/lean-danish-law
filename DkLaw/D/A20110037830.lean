import DkLaw.Basic

namespace DkLaw.D.A20110037830
open DkLaw

def law : Law :=
  ⟨"A20110037830", "/eli/lta/2011/378", "LOVH",
   "Lov om dobbeltbeskatningsoverenskomst mellem Danmark og Kuwait", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A20110037830
