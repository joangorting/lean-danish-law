import DkLaw.Basic

namespace DkLaw.D.A19400037830
open DkLaw

def law : Law :=
  ⟨"A19400037830", "/eli/lta/1940/378", "LOVH",
   "Lov om Udbetaling af Hædersgaver til efterladte efter faldne og til saarede den 9. April 1940.", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19400037830
