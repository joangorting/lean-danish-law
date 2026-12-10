import DkLaw.Basic

namespace DkLaw.D.B20130108205
open DkLaw

def law : Law :=
  ⟨"B20130108205", "/eli/lta/2013/1082", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om offentliggørelse af data til brug for kønsafhængig tarif", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20130108205
