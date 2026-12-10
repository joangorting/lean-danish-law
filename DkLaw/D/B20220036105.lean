import DkLaw.Basic

namespace DkLaw.D.B20220036105
open DkLaw

def law : Law :=
  ⟨"B20220036105", "/eli/lta/2022/361", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om forbud mod markedsføring af kinesiske fødevarer indeholdende mælkebestanddele, soja og ammoniumbicarbonat", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20220036105
