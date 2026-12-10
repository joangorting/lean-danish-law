import DkLaw.Basic

namespace DkLaw.D.B19930099305
open DkLaw

def law : Law :=
  ⟨"B19930099305", "/eli/lta/1993/993", "BEKH",
   "Bekendtgørelse for Færøerne om nedsættelse af grundkapitalen i erhvervsdrivende fonde", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19930099305
