import DkLaw.Basic

namespace DkLaw.D.B20120081805
open DkLaw

def law : Law :=
  ⟨"B20120081805", "/eli/lta/2012/818", "BEKH",
   "Bekendtgørelse om kommunernes mellemværender med de kommunale forsyningsvirksomheder", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20120081805
