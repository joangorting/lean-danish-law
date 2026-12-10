import DkLaw.Basic

namespace DkLaw.D.B20140097905
open DkLaw

def law : Law :=
  ⟨"B20140097905", "/eli/lta/2014/979", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om forbud mod import og salg af varer til indendørs brug, som indeholder ftalaterne DEHP, DBP, BBP og DIBP, og varer hvor dele med disse stoffer kan komme", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20140097905
