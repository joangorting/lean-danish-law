import DkLaw.Basic

namespace DkLaw.D.B20230936405
open DkLaw

def law : Law :=
  ⟨"B20230936405", "/eli/retsinfo/2023/9364", "BEKH",
   "Bestemmelse om ophævelse af bestemmelser for jernbane", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20230936405
