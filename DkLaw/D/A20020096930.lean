import DkLaw.Basic

namespace DkLaw.D.A20020096930
open DkLaw

def law : Law :=
  ⟨"A20020096930", "/eli/lta/2002/969", "LOVH",
   "Lov om indgåelse af protokol til ændring af den dansk- pakistanske dobbeltbeskatningsoverenskomst", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A20020096930
