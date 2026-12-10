import DkLaw.Basic

namespace DkLaw.D.B19920054405
open DkLaw

def law : Law :=
  ⟨"B19920054405", "/eli/lta/1992/544", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om foranstaltninger til imødegåelse af ulovlig benyttelse af radioanlæg", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19920054405
