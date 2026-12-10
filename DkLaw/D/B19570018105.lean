import DkLaw.Basic

namespace DkLaw.D.B19570018105
open DkLaw

def law : Law :=
  ⟨"B19570018105", "/eli/lta/1957/181", "BEKH",
   "Bekendtgørelse om ændring i vejledning for pantefogeder.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19570018105
