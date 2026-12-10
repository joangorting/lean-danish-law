import DkLaw.Basic

namespace DkLaw.D.B20250068905
open DkLaw

def law : Law :=
  ⟨"B20250068905", "/eli/lta/2025/689", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelser om anerkendt arbejdsmiljøcertifikat på Arbejdstilsynets område", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20250068905
