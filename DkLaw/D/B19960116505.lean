import DkLaw.Basic

namespace DkLaw.D.B19960116505
open DkLaw

def law : Law :=
  ⟨"B19960116505", "/eli/lta/1996/1165", "BEKH",
   "Bekendtgørelse om ophævelse af diverse bekendtgørelser udstedt i medfør af lov om råstoffer og lov om kontinentalsoklen", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19960116505
