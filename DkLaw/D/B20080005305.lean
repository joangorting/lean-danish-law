import DkLaw.Basic

namespace DkLaw.D.B20080005305
open DkLaw

def law : Law :=
  ⟨"B20080005305", "/eli/lta/2008/53", "BEKH",
   "Bekendtgørelse om afsked af visse præster", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20080005305
