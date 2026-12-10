import DkLaw.Basic

namespace DkLaw.D.B20060074805
open DkLaw

def law : Law :=
  ⟨"B20060074805", "/eli/lta/2006/748", "BEKH",
   "Bekendtgørelse om Grønlands gymnasiale Uddannelse og om studieforberedende enkeltfagsundervisning (GU-bekendtgørelsen)", "GU-Bekendtgørelsen",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060074805
