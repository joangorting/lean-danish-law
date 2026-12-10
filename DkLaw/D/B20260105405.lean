import DkLaw.Basic

namespace DkLaw.D.B20260105405
open DkLaw

def law : Law :=
  ⟨"B20260105405", "/eli/lta/2026/1054", "BEKH",
   "Bekendtgørelse om neutralisering af virkning på indkomstoverførsler for integrationsgrunduddannelsen (igu) som følge af afskaffelse af en helligdag", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20260105405
