import DkLaw.Basic

namespace DkLaw.D.B20020072605
open DkLaw

def law : Law :=
  ⟨"B20020072605", "/eli/lta/2002/726", "BEKH",
   "Bekendtgørelse for Færøerne om Klagenævnet for Værdipapircentraler", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20020072605
