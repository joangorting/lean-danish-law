import DkLaw.Basic

namespace DkLaw.D.B20110073705
open DkLaw

def law : Law :=
  ⟨"B20110073705", "/eli/lta/2011/737", "BEKH",
   "Bekendtgørelse om ophævelse af måleteknisk direktiv om udmåling af skibstanke. EØF-udmåling (MDIR 32.06-01)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20110073705
