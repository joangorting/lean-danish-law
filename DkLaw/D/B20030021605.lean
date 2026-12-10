import DkLaw.Basic

namespace DkLaw.D.B20030021605
open DkLaw

def law : Law :=
  ⟨"B20030021605", "/eli/lta/2003/216", "BEKH",
   "Bekendtgørelse for Færøerne om investeringsforeningers placering af formuen i realkreditobligationer, statsobligationer m.m.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20030021605
