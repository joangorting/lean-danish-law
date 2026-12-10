import DkLaw.Basic

namespace DkLaw.D.B20250111005
open DkLaw

def law : Law :=
  ⟨"B20250111005", "/eli/lta/2025/1110", "BEKH",
   "Bekendtgørelse om undtagelse af visse udbydere af elektroniske kommunikationsnet eller -tjenester fra pligten til at registrere deres virksomhed hos politiets centrale datasektion", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20250111005
