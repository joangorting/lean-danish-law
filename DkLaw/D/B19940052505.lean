import DkLaw.Basic

namespace DkLaw.D.B19940052505
open DkLaw

def law : Law :=
  ⟨"B19940052505", "/eli/lta/1994/525", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om skadesforsikringsselskabers anbringelse af midler svarende til de forsikringsmæssige hensættelser", "",
   (.node .leaf "1" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19940052505
