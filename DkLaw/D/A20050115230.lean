import DkLaw.Basic

namespace DkLaw.D.A20050115230
open DkLaw

def law : Law :=
  ⟨"A20050115230", "/eli/lta/2005/1152", "LOVH",
   "Lov om indfødsrets meddelelse", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A20050115230
