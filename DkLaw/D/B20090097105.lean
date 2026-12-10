import DkLaw.Basic

namespace DkLaw.D.B20090097105
open DkLaw

def law : Law :=
  ⟨"B20090097105", "/eli/lta/2009/971", "BEKH",
   "Bekendtgørelse om ophævelse af teknisk forskrift af 8. november 2005 om transport af farligt gods i henhold til ”Memorandum om transport af emballeret farligt gods med ro/ro skibe i Østersøområdet”", "",
   (.node .leaf "1" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20090097105
