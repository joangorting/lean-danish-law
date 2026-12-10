import DkLaw.Basic

namespace DkLaw.D.B20020097905
open DkLaw

def law : Law :=
  ⟨"B20020097905", "/eli/lta/2002/979", "BEKH",
   "Bekendtgørelse for Færøerne om revisionens gennemførelse i finansielle virksomheder og finansielle koncerner", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20020097905
