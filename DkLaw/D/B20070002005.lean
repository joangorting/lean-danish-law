import DkLaw.Basic

namespace DkLaw.D.B20070002005
open DkLaw

def law : Law :=
  ⟨"B20070002005", "/eli/lta/2007/20", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om Dansk Flygtningehjælps rådgivning af asylansøgere", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20070002005
