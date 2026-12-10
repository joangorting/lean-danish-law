import DkLaw.Basic

namespace DkLaw.D.B20050015905
open DkLaw

def law : Law :=
  ⟨"B20050015905", "/eli/lta/2005/159", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om grænseværdier for udledning af visse farlige stoffer i vandmiljøet", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20050015905
