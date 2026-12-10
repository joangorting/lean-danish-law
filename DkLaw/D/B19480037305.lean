import DkLaw.Basic

namespace DkLaw.D.B19480037305
open DkLaw

def law : Law :=
  ⟨"B19480037305", "/eli/lta/1948/373", "BEKH",
   "Bekendtgørelse angaaende Godkendelse af et særligt færøsk Flag.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19480037305
