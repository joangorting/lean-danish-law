import DkLaw.Basic

namespace DkLaw.D.B19990089505
open DkLaw

def law : Law :=
  ⟨"B19990089505", "/eli/lta/1999/895", "BEKH",
   "Bekendtgørelse for Færøerne om bispevalg", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19990089505
