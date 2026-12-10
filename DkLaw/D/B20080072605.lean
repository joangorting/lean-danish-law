import DkLaw.Basic

namespace DkLaw.D.B20080072605
open DkLaw

def law : Law :=
  ⟨"B20080072605", "/eli/lta/2008/726", "BEKH",
   "Bekendtgørelse om minimumssikkerhedskrav for tunneler i det transeuropæiske vejnet", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 6, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20080072605
