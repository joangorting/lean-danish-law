import DkLaw.Basic

namespace DkLaw.D.B20200203805
open DkLaw

def law : Law :=
  ⟨"B20200203805", "/eli/lta/2020/2038", "BEKH",
   "Bekendtgørelse for Færøerne om godtgørelse til personer, der efter indkaldelse har afgivet forklaring til politiet", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20200203805
