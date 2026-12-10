import DkLaw.Basic

namespace DkLaw.D.B20070002305
open DkLaw

def law : Law :=
  ⟨"B20070002305", "/eli/lta/2007/23", "BEKH",
   "Bekendtgørelse om begrænsning i adgang til ydelser efter sundhedsloven for visse persongrupper (Hvilende ret til ydelser efter lovens afsnit V og X)", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20070002305
