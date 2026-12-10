import DkLaw.Basic

namespace DkLaw.D.A19722110130
open DkLaw

def law : Law :=
  ⟨"A19722110130", "/eli/lta/1972/21101", "LOVH",
   "Lov om Danmarks tiltrædelse af De europæiske Fællesskaber (Tiltrædelsesloven) Bilag 1 til loven: Afgørelse truffet af Rådet for De europæiske Fællesskaber vedrørende kongeriget Danmarks, Irlands, kong", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19722110130
