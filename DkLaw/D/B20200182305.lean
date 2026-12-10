import DkLaw.Basic

namespace DkLaw.D.B20200182305
open DkLaw

def law : Law :=
  ⟨"B20200182305", "/eli/lta/2020/1823", "BEKH",
   "Bekendtgørelse om fastsættelse af bidrag for 2021 fra private arbejdsgivere til finansiering af ATP-bidraget for modtagere af forskellige arbejdsmarkedsydelser", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20200182305
