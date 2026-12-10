import DkLaw.Basic

namespace DkLaw.D.B20110082305
open DkLaw

def law : Law :=
  ⟨"B20110082305", "/eli/lta/2011/823", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om valg til de styrende organer ved Det Kgl. Danske Kunstakademis Konservatorskole", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20110082305
