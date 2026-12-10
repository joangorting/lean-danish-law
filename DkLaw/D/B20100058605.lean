import DkLaw.Basic

namespace DkLaw.D.B20100058605
open DkLaw

def law : Law :=
  ⟨"B20100058605", "/eli/lta/2010/586", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om foderstoffer til anvendelse i økologisk akvakulturbrug", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20100058605
