import DkLaw.Basic

namespace DkLaw.D.B19940083905
open DkLaw

def law : Law :=
  ⟨"B19940083905", "/eli/lta/1994/839", "BEKH",
   "Bekendtgørelse om adgang til udøvelse af erhverv i danske skibe for statsborgere fra lande omfattet af EØS-aftalen", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19940083905
