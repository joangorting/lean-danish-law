import DkLaw.Basic

namespace DkLaw.D.B20140086705
open DkLaw

def law : Law :=
  ⟨"B20140086705", "/eli/lta/2014/867", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om oplysningspligt ved salg og markedsføring af elektrisk materiel til forbrugere", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20140086705
