import DkLaw.Basic

namespace DkLaw.D.A20140148530
open DkLaw

def law : Law :=
  ⟨"A20140148530", "/eli/lta/2014/1485", "LOVH",
   "Lov om indgåelse af aftale om ændring af dansk-færøsk protokol til den nordiske dobbeltbeskatningsoverenskomst", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A20140148530
