import DkLaw.Basic

namespace DkLaw.D.B20110139405
open DkLaw

def law : Law :=
  ⟨"B20110139405", "/eli/lta/2011/1394", "BEKH",
   "Bekendtgørelse om delegation til Naturerhvervsstyrelsen af tilsynet med overholdelsen af en pesticid-, dyrknings-, og gødskningsfri zone omkring visse vandindvindingsanlæg", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20110139405
