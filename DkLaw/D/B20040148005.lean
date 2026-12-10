import DkLaw.Basic

namespace DkLaw.D.B20040148005
open DkLaw

def law : Law :=
  ⟨"B20040148005", "/eli/lta/2004/1480", "BEKH",
   "Bekendtgørelse om kongelig udnævnelse af visse tjenestemænd i Grønland", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20040148005
