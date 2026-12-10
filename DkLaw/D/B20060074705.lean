import DkLaw.Basic

namespace DkLaw.D.B20060074705
open DkLaw

def law : Law :=
  ⟨"B20060074705", "/eli/lta/2006/747", "BEKH",
   "Bekendtgørelse om eksamen ved Grønlands gymnasiale Uddannelse (GU-eksamensbekendtgørelsen)", "GU-Bekendtgørelsen",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060074705
