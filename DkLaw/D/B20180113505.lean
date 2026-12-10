import DkLaw.Basic

namespace DkLaw.D.B20180113505
open DkLaw

def law : Law :=
  ⟨"B20180113505", "/eli/lta/2018/1135", "BEKH",
   "Bekendtgørelse om sprogkrav til udenlandske vielsesforrettere i anerkendte trossamfund", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20180113505
