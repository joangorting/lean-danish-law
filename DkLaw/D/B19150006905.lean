import DkLaw.Basic

namespace DkLaw.D.B19150006905
open DkLaw

def law : Law :=
  ⟨"B19150006905", "/eli/lta/1915/69", "BEKH",
   "Bekendtgørelse angaaende Anerkendelse af den ortodokse russiske Menighed i Kjøbenhavn", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19150006905
