import DkLaw.Basic

namespace DkLaw.D.B20220101405
open DkLaw

def law : Law :=
  ⟨"B20220101405", "/eli/lta/2022/1014", "BEKH",
   "Bekendtgørelse om betaling for ophold i kriminalforsorgens institutioner", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 5, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20220101405
