import DkLaw.Basic

namespace DkLaw.D.B19710013305
open DkLaw

def law : Law :=
  ⟨"B19710013305", "/eli/lta/1971/133", "BEKH",
   "Bekendtgørelse om ændringer i landets kommunale inddeling.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19710013305
