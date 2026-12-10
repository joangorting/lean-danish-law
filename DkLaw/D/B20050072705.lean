import DkLaw.Basic

namespace DkLaw.D.B20050072705
open DkLaw

def law : Law :=
  ⟨"B20050072705", "/eli/lta/2005/727", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om akustiske alarmer på garnredskaber i Nordsøen", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20050072705
