import DkLaw.Basic

namespace DkLaw.D.B19751400105
open DkLaw

def law : Law :=
  ⟨"B19751400105", "/eli/retsinfo/1975/14001", "BEKH",
   "Bekendtgørelse om Ulvedybet vildtreservat.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19751400105
