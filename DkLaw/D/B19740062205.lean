import DkLaw.Basic

namespace DkLaw.D.B19740062205
open DkLaw

def law : Law :=
  ⟨"B19740062205", "/eli/lta/1974/622", "BEKH",
   "Bekendtgørelse om overførsel af Den kgl. Mønt og dens opgaver til Danmarks Nationalbank", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19740062205
