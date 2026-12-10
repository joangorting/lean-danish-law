import DkLaw.Basic

namespace DkLaw.D.A20100108329
open DkLaw

def law : Law :=
  ⟨"A20100108329", "/eli/lta/2010/1083", "LBKH",
   "Bekendtgørelse af lov om støtte til danske investeringer i Østlandene", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 5, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A20100108329
