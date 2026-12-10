import DkLaw.Basic

namespace DkLaw.D.B20160168405
open DkLaw

def law : Law :=
  ⟨"B20160168405", "/eli/lta/2016/1684", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om oprettelse af beskyttelses- og overvågningszoner i forbindelse med udbrud af højpatogen aviær influenza i Skibstrup ved Ålsgårde", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20160168405
