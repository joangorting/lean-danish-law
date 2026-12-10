import DkLaw.Basic

namespace DkLaw.D.B20040104205
open DkLaw

def law : Law :=
  ⟨"B20040104205", "/eli/lta/2004/1042", "BEKH",
   "Bekendtgørelse om ophævelse af visse bestemmelser i søloven (Ophævelse af reglerne om Globalbegrænsningskonventionen af 1976)", "",
   (.node .leaf "1" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20040104205
