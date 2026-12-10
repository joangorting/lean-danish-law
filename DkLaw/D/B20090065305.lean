import DkLaw.Basic

namespace DkLaw.D.B20090065305
open DkLaw

def law : Law :=
  ⟨"B20090065305", "/eli/lta/2009/653", "BEKH",
   "Bekendtgørelse om krav på løn fra Lønmodtagernes Garantifond", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20090065305
