import DkLaw.Basic

namespace DkLaw.D.B20110103905
open DkLaw

def law : Law :=
  ⟨"B20110103905", "/eli/lta/2011/1039", "BEKH",
   "Bekendtgørelsen om ophævelse af bekendtgørelse om ændring af bekendtgørelse om mærkning, registrering og flytning af kvæg, svin, får eller geder", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20110103905
