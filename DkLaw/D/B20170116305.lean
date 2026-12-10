import DkLaw.Basic

namespace DkLaw.D.B20170116305
open DkLaw

def law : Law :=
  ⟨"B20170116305", "/eli/lta/2017/1163", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om gruppefritagelse for visse kategorier af aftaler, vedtagelser og samordnet praksis på forsikringsområdet", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20170116305
