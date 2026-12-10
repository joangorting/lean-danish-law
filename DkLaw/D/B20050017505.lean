import DkLaw.Basic

namespace DkLaw.D.B20050017505
open DkLaw

def law : Law :=
  ⟨"B20050017505", "/eli/lta/2005/175", "BEKH",
   "Bekendtgørelse for Grønland om tilladelse til skadesforsikringsselskaber", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20050017505
