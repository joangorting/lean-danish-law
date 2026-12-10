import DkLaw.Basic

namespace DkLaw.D.B20110111405
open DkLaw

def law : Law :=
  ⟨"B20110111405", "/eli/lta/2011/1114", "BEKH",
   "Bekendtgørelse om ikrafttræden af målsætning og indsatsprogram i Natura 2000-planerne for planperiode 2010-2015", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20110111405
