import DkLaw.Basic

namespace DkLaw.D.B19770039505
open DkLaw

def law : Law :=
  ⟨"B19770039505", "/eli/lta/1977/395", "BEKH",
   "Bekendtgørelse om inddragelse af Tryggelev nor og Salme nor under de for ferske vande gældende retsregler.", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19770039505
