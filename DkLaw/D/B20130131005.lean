import DkLaw.Basic

namespace DkLaw.D.B20130131005
open DkLaw

def law : Law :=
  ⟨"B20130131005", "/eli/lta/2013/1310", "BEKH",
   "Bekendtgørelse for Grønland om ophævelse af bekendtgørelse af 14. december 1943 vedrørende forbud mod indførsel af katte i Grønland", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20130131005
