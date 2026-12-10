import DkLaw.Basic

namespace DkLaw.D.A20050118330
open DkLaw

def law : Law :=
  ⟨"A20050118330", "/eli/lta/2005/1183", "LOVH",
   "Lov om indgåelse af dobbeltbeskatningsaftale med Hongkong, for så vidt angår skibsfart", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A20050118330
