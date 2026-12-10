import DkLaw.Basic

namespace DkLaw.D.B19850015905
open DkLaw

def law : Law :=
  ⟨"B19850015905", "/eli/lta/1985/159", "BEKH",
   "Bekendtgørelse om lukning for optagelse af visse farmaceutiske kandidater og eksaminanter i apotekervæsenets pensionsordning", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19850015905
