import DkLaw.Basic

namespace DkLaw.D.B20160142905
open DkLaw

def law : Law :=
  ⟨"B20160142905", "/eli/lta/2016/1429", "BEKH",
   "Bekendtgørelse om fastsættelse af bidrag for 2017 fra private arbejdsgivere til finansiering af ATP-bidraget for modtagere af forskellige arbejdsmarkedsydelser", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20160142905
