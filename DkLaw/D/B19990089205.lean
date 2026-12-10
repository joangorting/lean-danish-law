import DkLaw.Basic

namespace DkLaw.D.B19990089205
open DkLaw

def law : Law :=
  ⟨"B19990089205", "/eli/lta/1999/892", "BEKH",
   "Bekendtgørelse for Færøerne om stiftelse og ophør af medlemskab af folkekirken", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19990089205
