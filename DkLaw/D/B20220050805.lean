import DkLaw.Basic

namespace DkLaw.D.B20220050805
open DkLaw

def law : Law :=
  ⟨"B20220050805", "/eli/lta/2022/508", "BEKH",
   "Bekendtgørelse om suspension af godkendelse af hele uddannelser i Rusland og Belarus som berettigende til statens uddannelsesstøtte", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20220050805
