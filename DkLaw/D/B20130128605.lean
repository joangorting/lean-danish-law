import DkLaw.Basic

namespace DkLaw.D.B20130128605
open DkLaw

def law : Law :=
  ⟨"B20130128605", "/eli/lta/2013/1286", "BEKH",
   "Bekendtgørelse om værdiansættelse af fri kost og logi", "",
   (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20130128605
