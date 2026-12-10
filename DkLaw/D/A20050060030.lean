import DkLaw.Basic

namespace DkLaw.D.A20050060030
open DkLaw

def law : Law :=
  ⟨"A20050060030", "/eli/lta/2005/600", "LOVH",
   "Lov om straf for overtrædelse af Det Europæiske Fællesskabs forordning om medaljer og møntefterligninger, der ligner euromønter", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A20050060030
