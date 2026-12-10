import DkLaw.Basic

namespace DkLaw.D.B19870054405
open DkLaw

def law : Law :=
  ⟨"B19870054405", "/eli/lta/1987/544", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om midlertidige regler om adgang til speciallægehjælp m.v. ved praktiserende speciallæge efter sygesikringsloven", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19870054405
