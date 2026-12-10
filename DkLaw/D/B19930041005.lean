import DkLaw.Basic

namespace DkLaw.D.B19930041005
open DkLaw

def law : Law :=
  ⟨"B19930041005", "/eli/lta/1993/410", "BEKH",
   "Bekendtgørelse for Grønland om kirkelig vielse inden for folkekirken", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19930041005
