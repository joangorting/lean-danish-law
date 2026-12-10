import DkLaw.Basic

namespace DkLaw.D.A19970031730
open DkLaw

def law : Law :=
  ⟨"A19970031730", "/eli/lta/1997/317", "LOVH",
   "Lov om ophævelse af lov om anvendelse af de i den ophævede lov om ordningen af Kjøbenhavns Væbning af 28. maj 1870, § 13, omhandlede fonds m.v.", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19970031730
