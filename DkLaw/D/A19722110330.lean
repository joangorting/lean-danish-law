import DkLaw.Basic

namespace DkLaw.D.A19722110330
open DkLaw

def law : Law :=
  ⟨"A19722110330", "/eli/lta/1972/21103", "LOVH",
   "Lov om Danmarks tiltrædelse af De europæiske Fællesskaber (Tiltrædelsesloven) Bilag 1 til loven: Akt vedrørende tiltrædelsesvilkårene og tilpasningerne af traktaterne (Tiltrædelsesakten) Bilag til Til", "",
   (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19722110330
