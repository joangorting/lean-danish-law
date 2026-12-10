import DkLaw.Basic

namespace DkLaw.D.B20030024505
open DkLaw

def law : Law :=
  ⟨"B20030024505", "/eli/lta/2003/245", "BEKH",
   "Bekendtgørelse for Færøerne om opgørelse og indberetning af store engagementer for fondsmæglerselskaber", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20030024505
