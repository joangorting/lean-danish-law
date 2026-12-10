import DkLaw.Basic

namespace DkLaw.D.A20120122630
open DkLaw

def law : Law :=
  ⟨"A20120122630", "/eli/lta/2012/1226", "LOVH",
   "Lov om ophævelse af lov om fremme af frit valg for borgerne ved levering af serviceydelser i kommuner", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A20120122630
