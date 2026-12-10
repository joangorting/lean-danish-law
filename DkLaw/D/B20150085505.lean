import DkLaw.Basic

namespace DkLaw.D.B20150085505
open DkLaw

def law : Law :=
  ⟨"B20150085505", "/eli/lta/2015/855", "BEKH",
   "Bekendtgørelse om straffebestemmelser for overtrædelse af gennemførelsesforordning om angivelse af oprindelsesland eller herkomststed for fersk, kølet eller frosset svine-, fåre-, og gedekød samt fjer", "",
   (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20150085505
