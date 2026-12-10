import DkLaw.Basic

namespace DkLaw.D.B20150079805
open DkLaw

def law : Law :=
  ⟨"B20150079805", "/eli/lta/2015/798", "BEKH",
   "Bekendtgørelse om ophævelse af forskellige bekendtgørelser i forbindelse med sammenlægning af totalharmoniseringsbekendtgørelser i medfør af offshoresikkerhedsloven med tilsvarende bekendtgørelser uds", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20150079805
