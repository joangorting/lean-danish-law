import DkLaw.Basic

namespace DkLaw.D.B19730054605
open DkLaw

def law : Law :=
  ⟨"B19730054605", "/eli/lta/1973/546", "BEKH",
   "Bekendtgørelse om bemyndigelse for menighedsrådene til at foretage ansættelse i tjenestemandsstillinger som kirke- og kirkegårdsfunktionær", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19730054605
