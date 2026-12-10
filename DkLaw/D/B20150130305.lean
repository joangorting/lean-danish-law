import DkLaw.Basic

namespace DkLaw.D.B20150130305
open DkLaw

def law : Law :=
  ⟨"B20150130305", "/eli/lta/2015/1303", "BEKH",
   "Bekendtgørelse om kirkelig mægling i sager om separation og skilsmisse", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20150130305
