import DkLaw.Basic

namespace DkLaw.D.B20060017805
open DkLaw

def law : Law :=
  ⟨"B20060017805", "/eli/lta/2006/178", "BEKH",
   "Bekendtgørelse for Færøerne om god værdipapirhandelsskik", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060017805
