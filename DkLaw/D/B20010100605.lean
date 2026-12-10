import DkLaw.Basic

namespace DkLaw.D.B20010100605
open DkLaw

def law : Law :=
  ⟨"B20010100605", "/eli/lta/2001/1006", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om produktionsafgift ved slagtning og ved eksport af kaniner og ved salg af angorakaninuld", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20010100605
