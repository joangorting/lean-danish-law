import DkLaw.Basic

namespace DkLaw.D.A20100024630
open DkLaw

def law : Law :=
  ⟨"A20100024630", "/eli/lta/2010/246", "LOVH",
   "Lov om udstykning og salg af visse sommerhusgrunde tilhørende staten", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A20100024630
