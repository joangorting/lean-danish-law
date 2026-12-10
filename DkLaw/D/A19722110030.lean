import DkLaw.Basic

namespace DkLaw.D.A19722110030
open DkLaw

def law : Law :=
  ⟨"A19722110030", "/eli/lta/1972/21100", "LOVH",
   "Lov om Danmarks tiltrædelse af De europæiske Fællesskaber (Tiltrædelsesloven) Bilag 1 til loven: Traktat vedrørende kongeriget Danmarks, Irlands, kongeriget Norges og Det forenede kongerige Storbritan", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19722110030
