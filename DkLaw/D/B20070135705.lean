import DkLaw.Basic

namespace DkLaw.D.B20070135705
open DkLaw

def law : Law :=
  ⟨"B20070135705", "/eli/lta/2007/1357", "BEKH",
   "Bekendtgørelse om værdiansættelse af fri kost og logi gældende for 2008", "",
   (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20070135705
