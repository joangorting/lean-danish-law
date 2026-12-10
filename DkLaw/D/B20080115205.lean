import DkLaw.Basic

namespace DkLaw.D.B20080115205
open DkLaw

def law : Law :=
  ⟨"B20080115205", "/eli/lta/2008/1152", "BEKH",
   "Bekendtgørelse om værdiansættelse af fri kost og logi gældende for 2009", "",
   (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20080115205
