import DkLaw.Basic

namespace DkLaw.D.B19380022305
open DkLaw

def law : Law :=
  ⟨"B19380022305", "/eli/lta/1938/223", "BEKH",
   "Bekendtgørelse angaaende Notering af Massegældsbreve.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19380022305
