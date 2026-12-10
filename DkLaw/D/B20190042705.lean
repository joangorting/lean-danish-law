import DkLaw.Basic

namespace DkLaw.D.B20190042705
open DkLaw

def law : Law :=
  ⟨"B20190042705", "/eli/lta/2019/427", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om adgang til udøvelse af virksomhed som ambulancebehandler og ambulancebehandler med særlig kompetence (paramediciner) ved ambulanceberedskaber i Danmark", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20190042705
