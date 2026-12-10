import DkLaw.Basic

namespace DkLaw.D.A20040137430
open DkLaw

def law : Law :=
  ⟨"A20040137430", "/eli/lta/2004/1374", "LOVH",
   "Lov om indgåelse af protokol til ændring af den dansk-malaysiske dobbeltbeskatningsoverenskomst", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A20040137430
