import DkLaw.Basic

namespace DkLaw.D.A20030038830
open DkLaw

def law : Law :=
  ⟨"A20030038830", "/eli/lta/2003/388", "LOVH",
   "Lov om Den Internationale Havretsdomstols kompetence og om fuldbyrdelse af domstolens afgørelser i visse sager", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A20030038830
