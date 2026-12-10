import DkLaw.Basic

namespace DkLaw.D.B20230058805
open DkLaw

def law : Law :=
  ⟨"B20230058805", "/eli/lta/2023/588", "BEKH",
   "Bekendtgørelse om implementering af protokol af 29. juni 2016 om privilegier og immuniteter for den fælles patentdomstol", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20230058805
