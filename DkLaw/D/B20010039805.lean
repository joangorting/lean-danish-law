import DkLaw.Basic

namespace DkLaw.D.B20010039805
open DkLaw

def law : Law :=
  ⟨"B20010039805", "/eli/lta/2001/398", "BEKH",
   "Bekendtgørelse om ophævelse af forskellige bekendtgørelser og cirkulærer i forbindelse med gennemførelsen af straffuldbyrdelsesloven", "Ophævelsesbekendtgørelsen",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20010039805
