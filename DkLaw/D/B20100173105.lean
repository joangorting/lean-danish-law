import DkLaw.Basic

namespace DkLaw.D.B20100173105
open DkLaw

def law : Law :=
  ⟨"B20100173105", "/eli/lta/2010/1731", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om handlepligt i forhold til internationale naturbeskyttelsesområder på havet", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20100173105
