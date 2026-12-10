import DkLaw.Basic

namespace DkLaw.D.B19880023405
open DkLaw

def law : Law :=
  ⟨"B19880023405", "/eli/lta/1988/234", "BEKH",
   "Bekendtgørelse om kommunalbestyrelsernes adgang til at opkræve gebyr for meddelelse af ejendomsoplysninger til private", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19880023405
