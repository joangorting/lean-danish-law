import DkLaw.Basic

namespace DkLaw.D.A20140024629
open DkLaw

def law : Law :=
  ⟨"A20140024629", "/eli/lta/2014/246", "LBKH",
   "Bekendtgørelse af lov om provision af visse lån optaget med statsgaranti", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A20140024629
