import DkLaw.Basic

namespace DkLaw.D.B20100001505
open DkLaw

def law : Law :=
  ⟨"B20100001505", "/eli/lta/2010/15", "BEKH",
   "Bekendtgørelse om ophævelse af direktiv af 11. juni 1987 om nationale bestemmelser for lodder af midterste toleranceklasse »Handelsvægtlodder«", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20100001505
