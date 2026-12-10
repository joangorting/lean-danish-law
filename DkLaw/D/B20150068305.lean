import DkLaw.Basic

namespace DkLaw.D.B20150068305
open DkLaw

def law : Law :=
  ⟨"B20150068305", "/eli/lta/2015/683", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om optagelse til skoleundervisningen i hovedforløbet i erhvervsuddannelser og om eux-forløb i visse erhvervsuddannelser", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20150068305
