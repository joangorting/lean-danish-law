import DkLaw.Basic

namespace DkLaw.D.B20120054405
open DkLaw

def law : Law :=
  ⟨"B20120054405", "/eli/lta/2012/544", "BEKH",
   "Bekendtgørelse om autorisation af ritualer for vielse (bryllup) af to af samme køn og kirkelig velsignelse af borgerligt indgået ægteskab mellem to af samme køn", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20120054405
