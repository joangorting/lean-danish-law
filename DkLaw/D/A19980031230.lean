import DkLaw.Basic

namespace DkLaw.D.A19980031230
open DkLaw

def law : Law :=
  ⟨"A19980031230", "/eli/lta/1998/312", "LOVH",
   "Lov om Rådets forordning (EF) om beskyttelse mod eksterritorial lovgivning vedtaget af et tredjeland", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19980031230
