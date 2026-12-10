import DkLaw.Basic

namespace DkLaw.D.B19930074805
open DkLaw

def law : Law :=
  ⟨"B19930074805", "/eli/lta/1993/748", "BEKH",
   "Bekendtgørelse for Færøerne om forholdsregler mod smitsomme sygdomme i skoler og daginstitutioner for børn og unge", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19930074805
