import DkLaw.Basic

namespace DkLaw.D.B19340025103
open DkLaw

def law : Law :=
  ⟨"B19340025103", "/eli/lta/1934/251", "ANDH",
   "Anordning om Virkningen af Konkurs, som er erklæret i Finland, Island, Norge eller Sverige.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19340025103
