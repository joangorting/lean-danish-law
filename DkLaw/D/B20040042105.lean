import DkLaw.Basic

namespace DkLaw.D.B20040042105
open DkLaw

def law : Law :=
  ⟨"B20040042105", "/eli/lta/2004/421", "BEKH",
   "Bekendtgørelse for Færøerne om EØF-typegodkendelse og - verifikation (Fælles bestemmelser om måleinstrumenter samt om måletekniske kontrolmetoder)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20040042105
