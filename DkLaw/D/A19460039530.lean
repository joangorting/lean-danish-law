import DkLaw.Basic

namespace DkLaw.D.A19460039530
open DkLaw

def law : Law :=
  ⟨"A19460039530", "/eli/lta/1946/395", "LOVH",
   "Lov om Straf for Krigsforbrydelser.(* 1)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19460039530
