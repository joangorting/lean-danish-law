import DkLaw.Basic

namespace DkLaw.D.B20170137805
open DkLaw

def law : Law :=
  ⟨"B20170137805", "/eli/lta/2017/1378", "BEKH",
   "Bekendtgørelse om erstatning til søfarende for ejendele der er gået tabt ved forlis eller andet havari", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20170137805
