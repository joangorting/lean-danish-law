import DkLaw.Basic

namespace DkLaw.D.B20250018805
open DkLaw

def law : Law :=
  ⟨"B20250018805", "/eli/lta/2025/188", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om den statslige garantiordning i Danmarks Eksport- og Investeringsfond til aktører på el- og gasmarkedet", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20250018805
