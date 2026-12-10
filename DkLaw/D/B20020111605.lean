import DkLaw.Basic

namespace DkLaw.D.B20020111605
open DkLaw

def law : Law :=
  ⟨"B20020111605", "/eli/lta/2002/1116", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om restriktioner i forbindelse med udførsel af fjerkræ og rugeæg", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20020111605
