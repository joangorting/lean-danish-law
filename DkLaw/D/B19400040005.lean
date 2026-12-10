import DkLaw.Basic

namespace DkLaw.D.B19400040005
open DkLaw

def law : Law :=
  ⟨"B19400040005", "/eli/lta/1940/400", "BEKH",
   "Bekendtgørelse om Fredning af Fuglelivet på Gamborg Inddæmning, Gamborg Sogn, Odense Amt og omliggende Arealer", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19400040005
