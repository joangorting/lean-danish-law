import DkLaw.Basic

namespace DkLaw.D.B19980076805
open DkLaw

def law : Law :=
  ⟨"B19980076805", "/eli/lta/1998/768", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om gebyrer for tilvejebringelse af dokumentation i forbindelse med ansøgning om produktionsstøtte til markfrø", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19980076805
