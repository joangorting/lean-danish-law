import DkLaw.Basic

namespace DkLaw.D.B19180060303
open DkLaw

def law : Law :=
  ⟨"B19180060303", "/eli/lta/1918/603", "ANDH",
   "Anordning angående forkortede Betegnelser for metrisk Mål og Vægt. (* 1)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19180060303
