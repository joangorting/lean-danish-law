import DkLaw.Basic

namespace DkLaw.D.A19520009230
open DkLaw

def law : Law :=
  ⟨"A19520009230", "/eli/lta/1952/92", "LOVH",
   "Lov om statens overtagelse af Ordrupgårdsamlingen.", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19520009230
