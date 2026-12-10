import DkLaw.Basic

namespace DkLaw.D.B20180023705
open DkLaw

def law : Law :=
  ⟨"B20180023705", "/eli/lta/2018/237", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om postlister i Ministeriet for Sundhed og Forebyggelse og Søfartsstyrelsen", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20180023705
