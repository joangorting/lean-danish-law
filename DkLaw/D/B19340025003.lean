import DkLaw.Basic

namespace DkLaw.D.B19340025003
open DkLaw

def law : Law :=
  ⟨"B19340025003", "/eli/lta/1934/250", "ANDH",
   "Anordning om Konkurs, som er erklæret i Danmark, og som omfatter Formue i Finland, Island, Norge eller Sverige.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19340025003
