import DkLaw.Basic

namespace DkLaw.D.B19520006303
open DkLaw

def law : Law :=
  ⟨"B19520006303", "/eli/lta/1952/63", "ANDH",
   "Anordning om forholdsordre for det militære forsvar ved angreb på landet og under krig (Forholdsordren)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19520006303
