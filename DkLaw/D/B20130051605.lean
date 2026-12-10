import DkLaw.Basic

namespace DkLaw.D.B20130051605
open DkLaw

def law : Law :=
  ⟨"B20130051605", "/eli/lta/2013/516", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om eftersyn af kedel- og varmeanlæg i bygninger", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20130051605
