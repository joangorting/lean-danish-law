import DkLaw.Basic

namespace DkLaw.D.A20010024730
open DkLaw

def law : Law :=
  ⟨"A20010024730", "/eli/lta/2001/247", "LOVH",
   "Lov om afholdelse af danske prøver og eksaminer i udlandet", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A20010024730
