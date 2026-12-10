import DkLaw.Basic

namespace DkLaw.D.A20170050929
open DkLaw

def law : Law :=
  ⟨"A20170050929", "/eli/lta/2017/509", "LBKH",
   "Bekendtgørelse af lov om pensionering af flyveledere", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "2 a" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A20170050929
