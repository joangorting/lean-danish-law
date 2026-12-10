import DkLaw.Basic

namespace DkLaw.D.B19240005305
open DkLaw

def law : Law :=
  ⟨"B19240005305", "/eli/lta/1924/53", "BEKH",
   "Bekendtgørelse om Fredning af Planten Opret Kobjælde ( pulsatilla vulgaris) paa Galløkken ved Rønne paa Bornholm.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19240005305
