import DkLaw.Basic

namespace DkLaw.D.B19900071005
open DkLaw

def law : Law :=
  ⟨"B19900071005", "/eli/lta/1990/710", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om fordeling af produktionsrettighederne inden for basiskvoten mellem andelshavere og kontraktavlere under Sukkerfabriken Nykøbing Limiteret", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19900071005
