import DkLaw.Basic

namespace DkLaw.D.B20060065605
open DkLaw

def law : Law :=
  ⟨"B20060065605", "/eli/lta/2006/656", "BEKH",
   "Bekendtgørelse for Grønland om særlige bestemmelser for tilrettelæggelsen af den offentlige kontrol med animalske produkter til konsum", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060065605
