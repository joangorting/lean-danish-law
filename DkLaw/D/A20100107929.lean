import DkLaw.Basic

namespace DkLaw.D.A20100107929
open DkLaw

def law : Law :=
  ⟨"A20100107929", "/eli/lta/2010/1079", "LBKH",
   "Bekendtgørelse af lov om visse forholdsregler i henhold til De Forenede Nationers pagt", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A20100107929
