import DkLaw.Basic

namespace DkLaw.D.B20150179105
open DkLaw

def law : Law :=
  ⟨"B20150179105", "/eli/lta/2015/1791", "BEKH",
   "Bekendtgørelse om flygtninge og andres betaling for ophold i midlertidige indkvarteringer og opholdssteder i 2016", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20150179105
