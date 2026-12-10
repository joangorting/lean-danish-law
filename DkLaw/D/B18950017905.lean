import DkLaw.Basic

namespace DkLaw.D.B18950017905
open DkLaw

def law : Law :=
  ⟨"B18950017905", "/eli/lta/1895/179", "BEKH",
   "Bekendtgørelse vedrørende Undervisningen i Modersmaalets Sproglære", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B18950017905
