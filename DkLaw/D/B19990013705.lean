import DkLaw.Basic

namespace DkLaw.D.B19990013705
open DkLaw

def law : Law :=
  ⟨"B19990013705", "/eli/lta/1999/137", "BEKH",
   "Ekstrakt af Højesterets dom af 19. februar 1999", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19990013705
