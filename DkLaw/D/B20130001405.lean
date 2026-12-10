import DkLaw.Basic

namespace DkLaw.D.B20130001405
open DkLaw

def law : Law :=
  ⟨"B20130001405", "/eli/lta/2013/14", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om konti i EU’s CO2-kvoteregister og Det Danske Kyoto-register og bekendtgørelse om betaling af gebyr for konti i EU’s CO2-kvoteregister og Det Danske Kyo", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20130001405
