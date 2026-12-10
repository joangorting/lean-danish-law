import DkLaw.Basic

namespace DkLaw.D.B20150095405
open DkLaw

def law : Law :=
  ⟨"B20150095405", "/eli/lta/2015/954", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om udjævningsreserver inden for kredit- og kautionsforsikring", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20150095405
