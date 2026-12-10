import DkLaw.Basic

namespace DkLaw.D.B19910057905
open DkLaw

def law : Law :=
  ⟨"B19910057905", "/eli/lta/1991/579", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelser om fredning af områder og træer på Jægerspris Gods", "",
   (.node .leaf "1" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19910057905
