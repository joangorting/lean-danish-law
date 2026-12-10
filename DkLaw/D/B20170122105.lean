import DkLaw.Basic

namespace DkLaw.D.B20170122105
open DkLaw

def law : Law :=
  ⟨"B20170122105", "/eli/lta/2017/1221", "BEKH",
   "Bekendtgørelse om straffebestemmelser for overtrædelse af visse forordninger om animalske biprodukter og afledte produkter, som ikke er bestemt til konsum", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20170122105
