import DkLaw.Basic

namespace DkLaw.D.B20260115305
open DkLaw

def law : Law :=
  ⟨"B20260115305", "/eli/lta/2026/1153", "BEKH",
   "Bekendtgørelse om lægemidler omfattet af pligtmæssige lagre og indberetningspligt for kritiske lægemidler", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20260115305
