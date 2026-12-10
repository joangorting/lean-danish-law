import DkLaw.Basic

namespace DkLaw.D.B20010022505
open DkLaw

def law : Law :=
  ⟨"B20010022505", "/eli/lta/2001/225", "BEKH",
   "Bekendtgørelse om anvendelse af aftale af 14. juli 2000 mellem Kongeriget Danmark og Den Bolivarianske Republik Venezuela om overførelse af domfældte", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20010022505
