import DkLaw.Basic

namespace DkLaw.D.B20050007305
open DkLaw

def law : Law :=
  ⟨"B20050007305", "/eli/lta/2005/73", "BEKH",
   "Bekendtgørelse for Grønland om anvendelse af radiofrekvenser uden tilladelse samt om radioprøver og kaldesignaler m.v.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20050007305
