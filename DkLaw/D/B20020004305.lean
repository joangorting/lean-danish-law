import DkLaw.Basic

namespace DkLaw.D.B20020004305
open DkLaw

def law : Law :=
  ⟨"B20020004305", "/eli/lta/2002/43", "BEKH",
   "Bekendtgørelse for Færøerne om kirkelig vielse inden for folkekirken", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20020004305
