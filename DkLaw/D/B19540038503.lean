import DkLaw.Basic

namespace DkLaw.D.B19540038503
open DkLaw

def law : Law :=
  ⟨"B19540038503", "/eli/lta/1954/385", "ANDH",
   "Anordning om måling af skibe i udlandet", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19540038503
