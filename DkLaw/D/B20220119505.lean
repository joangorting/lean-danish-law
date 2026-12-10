import DkLaw.Basic

namespace DkLaw.D.B20220119505
open DkLaw

def law : Law :=
  ⟨"B20220119505", "/eli/lta/2022/1195", "BEKH",
   "Bekendtgørelse om erstatning og godtgørelse til børn og unge for skader, der pådrages ved udførelsen af straksreaktioner", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20220119505
