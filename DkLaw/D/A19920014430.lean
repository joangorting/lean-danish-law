import DkLaw.Basic

namespace DkLaw.D.A19920014430
open DkLaw

def law : Law :=
  ⟨"A19920014430", "/eli/lta/1992/144", "LOVH",
   "Lov om opholdstilladelse for statsløse palæstinensere fra Libanon", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19920014430
