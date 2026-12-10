import DkLaw.Basic

namespace DkLaw.D.A19970033230
open DkLaw

def law : Law :=
  ⟨"A19970033230", "/eli/lta/1997/332", "LOVH",
   "Lov om dansk retskrivning", "Retskrivningsloven",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19970033230
