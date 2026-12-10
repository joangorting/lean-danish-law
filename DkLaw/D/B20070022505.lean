import DkLaw.Basic

namespace DkLaw.D.B20070022505
open DkLaw

def law : Law :=
  ⟨"B20070022505", "/eli/lta/2007/225", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om forbud mod markedsføring af skørost fremstillet af et mejeri i Det Forenede Kongerige", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20070022505
