import DkLaw.Basic

namespace DkLaw.D.B20020088905
open DkLaw

def law : Law :=
  ⟨"B20020088905", "/eli/lta/2002/889", "BEKH",
   "Bekendtgørelse for Grønland om pengeinstitutters indberetning af månedsbalancer", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20020088905
