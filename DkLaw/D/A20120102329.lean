import DkLaw.Basic

namespace DkLaw.D.A20120102329
open DkLaw

def law : Law :=
  ⟨"A20120102329", "/eli/lta/2012/1023", "LBKH",
   "Bekendtgørelse af helligdagsloven", "Helligdagsloven",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"repealed", 0, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A20120102329
