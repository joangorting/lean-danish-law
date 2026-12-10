import DkLaw.Basic

namespace DkLaw.D.A20090150030
open DkLaw

def law : Law :=
  ⟨"A20090150030", "/eli/lta/2009/1500", "LOVH",
   "Lov om overførsel af en del af Arbejdsmarkedets Feriefonds formue til statskassen", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A20090150030
