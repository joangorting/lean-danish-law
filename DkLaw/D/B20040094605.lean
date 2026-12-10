import DkLaw.Basic

namespace DkLaw.D.B20040094605
open DkLaw

def law : Law :=
  ⟨"B20040094605", "/eli/lta/2004/946", "BEKH",
   "Bekendtgørelse om ophævelse af forskellige bekendtgørelser udstedt i henhold til lov om naturbeskyttelse mv.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20040094605
