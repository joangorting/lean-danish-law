import DkLaw.Basic

namespace DkLaw.D.B19610028405
open DkLaw

def law : Law :=
  ⟨"B19610028405", "/eli/lta/1961/284", "BEKH",
   "Bekendtgørelse om henlæggelse under økonomiministeriet af lovgivningen om Danmarks Nationalbank.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19610028405
