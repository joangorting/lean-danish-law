import DkLaw.Basic

namespace DkLaw.D.B20200192705
open DkLaw

def law : Law :=
  ⟨"B20200192705", "/eli/lta/2020/1927", "BEKH",
   "Bekendtgørelse om krav til indholdet af mål- og indholdsbeskrivelser for folkeskolens skolefritidsordninger", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 6, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20200192705
