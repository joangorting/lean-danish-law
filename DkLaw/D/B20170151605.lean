import DkLaw.Basic

namespace DkLaw.D.B20170151605
open DkLaw

def law : Law :=
  ⟨"B20170151605", "/eli/lta/2017/1516", "BEKH",
   "Bekendtgørelse om straffebestemmelser for overtrædelse af forordning om nye fødevarer, om ændring af Europa-Parlamentets og Rådets forordning (EU) nr. 1169/2011 og om ophævelse af Europa-Parlamentets ", "",
   (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20170151605
