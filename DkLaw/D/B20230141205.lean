import DkLaw.Basic

namespace DkLaw.D.B20230141205
open DkLaw

def law : Law :=
  ⟨"B20230141205", "/eli/lta/2023/1412", "BEKH",
   "Bekendtgørelse om gebyr for videnskabsetisk behandling af kliniske afprøvninger af medicinsk udstyr og undersøgelser af ydeevne af medicinsk udstyr til in vitro-diagnostik", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 4, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 4, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20230141205
