import DkLaw.Basic

namespace DkLaw.D.B20060133005
open DkLaw

def law : Law :=
  ⟨"B20060133005", "/eli/lta/2006/1330", "BEKH",
   "Bekendtgørelse om værdiansættelse af fri kost og logi gældende for 2007", "",
   (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060133005
