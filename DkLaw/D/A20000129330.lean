import DkLaw.Basic

namespace DkLaw.D.A20000129330
open DkLaw

def law : Law :=
  ⟨"A20000129330", "/eli/lta/2000/1293", "LOVH",
   "Lov om indgåelse af tillægsaftale til den dansk-grønlandske dobbeltbeskatningsaftale", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A20000129330
