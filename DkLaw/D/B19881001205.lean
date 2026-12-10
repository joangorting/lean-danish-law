import DkLaw.Basic

namespace DkLaw.D.B19881001205
open DkLaw

def law : Law :=
  ⟨"B19881001205", "/eli/retsinfo/1988/10012", "BEKH",
   "Besætningsfastsættelse af maskinbesætning på lastskibe under 20 tons i indenrigs fart med en maskinydelse mellem 100-749 kW (* 1)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19881001205
