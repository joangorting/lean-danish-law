import DkLaw.Basic

namespace DkLaw.D.B19960107105
open DkLaw

def law : Law :=
  ⟨"B19960107105", "/eli/lta/1996/1071", "BEKH",
   "Bekendtgørelse om ophævelse af anordning om danske søfarendes hjembefordring med dansk skib fra udlandet", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19960107105
