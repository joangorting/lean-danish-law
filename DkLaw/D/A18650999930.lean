import DkLaw.Basic

namespace DkLaw.D.A18650999930
open DkLaw

def law : Law :=
  ⟨"A18650999930", "/eli/lta/1865/9999", "LOVH",
   "Lov 14. April 1865 ang. fremmede Skibes Adgang til indenrigsk Fragtfart.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A18650999930
