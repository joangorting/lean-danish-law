import DkLaw.Basic

namespace DkLaw.D.B20170121705
open DkLaw

def law : Law :=
  ⟨"B20170121705", "/eli/lta/2017/1217", "BEKH",
   "Bekendtgørelse om flygtninge og andres betaling for ophold i midlertidige indkvarteringer og opholdssteder i 2018", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20170121705
