import DkLaw.Basic

namespace DkLaw.D.B20110110705
open DkLaw

def law : Law :=
  ⟨"B20110110705", "/eli/lta/2011/1107", "BEKH",
   "Bekendtgørelse om visse vedtægtsændringer for erhvervsdrivende fonde", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20110110705
