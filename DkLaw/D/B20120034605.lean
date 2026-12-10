import DkLaw.Basic

namespace DkLaw.D.B20120034605
open DkLaw

def law : Law :=
  ⟨"B20120034605", "/eli/lta/2012/346", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om forbud mod import af foderprodukter med indhold af visse frø og bønner fra Egypten", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20120034605
