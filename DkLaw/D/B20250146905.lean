import DkLaw.Basic

namespace DkLaw.D.B20250146905
open DkLaw

def law : Law :=
  ⟨"B20250146905", "/eli/lta/2025/1469", "BEKH",
   "Bekendtgørelse om straffebestemmelser for overtrædelse af Europa-Parlamentets og Rådets forordning om gennemsigtighed og målretning i forbindelse med politisk reklame", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20250146905
