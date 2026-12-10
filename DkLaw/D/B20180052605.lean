import DkLaw.Basic

namespace DkLaw.D.B20180052605
open DkLaw

def law : Law :=
  ⟨"B20180052605", "/eli/lta/2018/526", "BEKH",
   "Bekendtgørelse om betaling for meddelelse af aktindsigt efter kapitel 8 i sundhedsloven", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20180052605
