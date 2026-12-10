import DkLaw.Basic

namespace DkLaw.D.B20020006805
open DkLaw

def law : Law :=
  ⟨"B20020006805", "/eli/lta/2002/68", "BEKH",
   "Bekendtgørelse for Færøerne om ægteskabs indgåelse", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20020006805
