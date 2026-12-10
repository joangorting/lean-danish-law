import DkLaw.Basic

namespace DkLaw.D.B19880069205
open DkLaw

def law : Law :=
  ⟨"B19880069205", "/eli/lta/1988/692", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om sejlads gennem arbejdsområdet ved tunnelen under Guldborg Sund", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19880069205
