import DkLaw.Basic

namespace DkLaw.D.B19320022705
open DkLaw

def law : Law :=
  ⟨"B19320022705", "/eli/lta/1932/227", "BEKH",
   "Bekendtgørelse om trykfejl i checkloven af 23. marts 1932", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19320022705
