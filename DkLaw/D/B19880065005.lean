import DkLaw.Basic

namespace DkLaw.D.B19880065005
open DkLaw

def law : Law :=
  ⟨"B19880065005", "/eli/lta/1988/650", "BEKH",
   "Bekendtgørelse om ophævelse af visse bekendtgørelser udstedt i medfør af toldloven og forbrugsafgiftslovgivningen", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19880065005
