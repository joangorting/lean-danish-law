import DkLaw.Basic

namespace DkLaw.D.A19920101130
open DkLaw

def law : Law :=
  ⟨"A19920101130", "/eli/lta/1992/1011", "LOVH",
   "Lov om ophævelse af lov om udfærdigelse af nye telefonkoncessioner m.m. og lov om udfærdigelse af koncession på anlæg og drift af telefoner i Jylland m.m.", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19920101130
