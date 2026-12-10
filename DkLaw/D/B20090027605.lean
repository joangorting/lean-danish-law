import DkLaw.Basic

namespace DkLaw.D.B20090027605
open DkLaw

def law : Law :=
  ⟨"B20090027605", "/eli/lta/2009/276", "BEKH",
   "Bekendtgørelse om vederlag og pension m.v. for de danske medlemmer af Europa-Parlamentet", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20090027605
