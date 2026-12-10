import DkLaw.Basic

namespace DkLaw.D.B20060070905
open DkLaw

def law : Law :=
  ⟨"B20060070905", "/eli/lta/2006/709", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om forbud mod afholdelse af samlinger mv. af fjerkræ eller andre fugle", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060070905
