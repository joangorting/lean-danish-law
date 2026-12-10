import DkLaw.Basic

namespace DkLaw.D.B20020004405
open DkLaw

def law : Law :=
  ⟨"B20020004405", "/eli/lta/2002/44", "BEKH",
   "Bekendtgørelse for Færøerne om kirkelig vielse uden for folkekirken", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20020004405
