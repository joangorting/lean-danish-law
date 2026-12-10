import DkLaw.Basic

namespace DkLaw.D.B19781400605
open DkLaw

def law : Law :=
  ⟨"B19781400605", "/eli/retsinfo/1978/14006", "BEKH",
   "Bekendtgørelse om Mejlø vildtreservat", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19781400605
