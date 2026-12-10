import DkLaw.Basic

namespace DkLaw.D.A20160109729
open DkLaw

def law : Law :=
  ⟨"A20160109729", "/eli/lta/2016/1097", "LBKH",
   "Bekendtgørelse af lov om kundgørelse af love, anordninger og bekendtgørelser på Færøerne", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A20160109729
