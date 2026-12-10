import DkLaw.Basic

namespace DkLaw.D.B20170083405
open DkLaw

def law : Law :=
  ⟨"B20170083405", "/eli/lta/2017/834", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om filialer af investeringsselskaber, der er meddelt tilladelse i et land uden for Den Europæiske Union, som Fællesskabet ikke har indgået aftale med på d", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20170083405
