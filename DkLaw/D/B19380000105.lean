import DkLaw.Basic

namespace DkLaw.D.B19380000105
open DkLaw

def law : Law :=
  ⟨"B19380000105", "/eli/lta/1938/361", "BEKH",
   "Bekendtgørelse angaaende Autorisation af Ritual for kirkelig Velsignelse af et borgerlig stiftet Ægteskab.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19380000105
