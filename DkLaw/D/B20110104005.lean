import DkLaw.Basic

namespace DkLaw.D.B20110104005
open DkLaw

def law : Law :=
  ⟨"B20110104005", "/eli/lta/2011/1040", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om livstruende og uhelbredelige sygdomme omfattet af straffelovens § 252, stk. 2", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20110104005
