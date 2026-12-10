import DkLaw.Basic

namespace DkLaw.D.B19570024905
open DkLaw

def law : Law :=
  ⟨"B19570024905", "/eli/lta/1957/249", "BEKH",
   "Bekendtgørelse om benyttelse af yachtflag", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19570024905
