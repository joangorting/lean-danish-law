import DkLaw.Basic

namespace DkLaw.D.B20210271205
open DkLaw

def law : Law :=
  ⟨"B20210271205", "/eli/lta/2021/2712", "BEKH",
   "Bekendtgørelse for Færøerne om landfogedens (politidirektørens) og statsadvokatens adgang til at frafalde tiltale", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20210271205
