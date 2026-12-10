import DkLaw.Basic

namespace DkLaw.D.B20260058505
open DkLaw

def law : Law :=
  ⟨"B20260058505", "/eli/lta/2026/585", "BEKH",
   "Bekendtgørelse om forsøgsordning med røde opmærksomhedslygter", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20260058505
