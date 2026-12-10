import DkLaw.Basic

namespace DkLaw.D.B20060081805
open DkLaw

def law : Law :=
  ⟨"B20060081805", "/eli/lta/2006/818", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om dækning af brancheforeningen Forsikring & Pensions udgifter ved forsikringsselskabet Plus Forsikring A/S's konkurs", "",
   (.node .leaf "1" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060081805
