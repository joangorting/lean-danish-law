import DkLaw.Basic

namespace DkLaw.D.B19930105305
open DkLaw

def law : Law :=
  ⟨"B19930105305", "/eli/lta/1993/1053", "BEKH",
   "Bekendtgørelse for Færøerne om opstilling af årsregnskab og koncernregnskab og om udarbejdelse af koncernregnskab", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19930105305
