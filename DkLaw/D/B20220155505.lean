import DkLaw.Basic

namespace DkLaw.D.B20220155505
open DkLaw

def law : Law :=
  ⟨"B20220155505", "/eli/lta/2022/1555", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om form og indhold af dokumenter indeholdende væsentlig investorinformation for alternative investeringsfonde", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20220155505
