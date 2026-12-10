import DkLaw.Basic

namespace DkLaw.D.B20140124805
open DkLaw

def law : Law :=
  ⟨"B20140124805", "/eli/lta/2014/1248", "BEKH",
   "Bekendtgørelse om værdiansættelse af fri kost og logi gældende for 2015", "",
   (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20140124805
