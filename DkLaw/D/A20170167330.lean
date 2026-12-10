import DkLaw.Basic

namespace DkLaw.D.A20170167330
open DkLaw

def law : Law :=
  ⟨"A20170167330", "/eli/lta/2017/1673", "LOVH",
   "Lov om indgåelse af dobbeltbeskatningsoverenskomst mellem Danmark og Aserbajdsjan", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A20170167330
