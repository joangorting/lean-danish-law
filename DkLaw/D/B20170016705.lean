import DkLaw.Basic

namespace DkLaw.D.B20170016705
open DkLaw

def law : Law :=
  ⟨"B20170016705", "/eli/lta/2017/167", "BEKH",
   "Bekendtgørelse om praktiserende kiropraktorers mulighed for henvisning til billeddiagnostiske undersøgelser", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20170016705
