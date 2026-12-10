import DkLaw.Basic

namespace DkLaw.D.A20160109829
open DkLaw

def law : Law :=
  ⟨"A20160109829", "/eli/lta/2016/1098", "LBKH",
   "Bekendtgørelse af lov om udgivelsen af en Lovtidende", "Lovtidendeloven",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "1 a" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"repealed", 0, []⟩ .leaf) "6" ⟨"repealed", 0, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node .leaf "8" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A20160109829
