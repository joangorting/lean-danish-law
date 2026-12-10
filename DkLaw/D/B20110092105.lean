import DkLaw.Basic

namespace DkLaw.D.B20110092105
open DkLaw

def law : Law :=
  ⟨"B20110092105", "/eli/lta/2011/921", "BEKH",
   "Bekendtgørelse om ophævelse af forskellige bekendtgørelser m.v. på Ministeriet for Videnskab, Teknologi og Udviklings område", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20110092105
