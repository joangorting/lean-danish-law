import DkLaw.Basic

namespace DkLaw.D.B20050134605
open DkLaw

def law : Law :=
  ⟨"B20050134605", "/eli/lta/2005/1346", "BEKH",
   "Bekendtgørelse om sikkerheds- og sundhedsarbejde på virksomheder i Grønland", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20050134605
