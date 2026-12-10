import DkLaw.Basic

namespace DkLaw.D.A19590031730
open DkLaw

def law : Law :=
  ⟨"A19590031730", "/eli/lta/1959/317", "LOVH",
   "Lov om statsgarantier og statsforskrivninger vedr. betalingsaftaler med udlandet", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19590031730
