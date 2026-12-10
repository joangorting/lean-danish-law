import DkLaw.Basic

namespace DkLaw.D.B19320031903
open DkLaw

def law : Law :=
  ⟨"B19320031903", "/eli/lta/1932/319", "ANDH",
   "Anordning vedrørende Forholdsregler til Betryggelse af Sejladsen for Skibe i Nærheden af Is", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19320031903
