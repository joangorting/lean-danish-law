import DkLaw.Basic

namespace DkLaw.D.B19950033105
open DkLaw

def law : Law :=
  ⟨"B19950033105", "/eli/lta/1995/331", "BEKH",
   "Bekendtgørelse for Grønland om udøvelse af dyrlægegerning af personer, der ikke er uddannet som dyrlæge", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19950033105
