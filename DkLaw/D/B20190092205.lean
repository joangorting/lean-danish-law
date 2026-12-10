import DkLaw.Basic

namespace DkLaw.D.B20190092205
open DkLaw

def law : Law :=
  ⟨"B20190092205", "/eli/lta/2019/922", "BEKH",
   "Bekendtgørelse om væsentlighedsgrænse for gældsforpligtelser i restance", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 4, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20190092205
