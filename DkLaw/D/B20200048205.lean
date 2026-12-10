import DkLaw.Basic

namespace DkLaw.D.B20200048205
open DkLaw

def law : Law :=
  ⟨"B20200048205", "/eli/lta/2020/482", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om administration af tilskud fra puljer under Styrelsen for International Rekruttering og Integrations område", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20200048205
