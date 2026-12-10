import DkLaw.Basic

namespace DkLaw.D.B19860064605
open DkLaw

def law : Law :=
  ⟨"B19860064605", "/eli/lta/1986/646", "BEKH",
   "Bekendtgørelse om betaling for afskrifter og fotokopier, der udleveres i henhold til forvaltningsloven", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19860064605
