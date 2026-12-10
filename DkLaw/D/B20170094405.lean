import DkLaw.Basic

namespace DkLaw.D.B20170094405
open DkLaw

def law : Law :=
  ⟨"B20170094405", "/eli/lta/2017/944", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om udstedelse af certifikater for dyr og animalske produkter", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20170094405
