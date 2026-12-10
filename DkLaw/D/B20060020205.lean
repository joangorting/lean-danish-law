import DkLaw.Basic

namespace DkLaw.D.B20060020205
open DkLaw

def law : Law :=
  ⟨"B20060020205", "/eli/lta/2006/202", "BEKH",
   "Bekendtgørelse for Færøerne om systemrevisionens gennemførelse i fælles datacentraler", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060020205
