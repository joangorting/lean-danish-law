import DkLaw.Basic

namespace DkLaw.D.B19950067505
open DkLaw

def law : Law :=
  ⟨"B19950067505", "/eli/lta/1995/675", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om obligatorisk arbejdsløshedsforsikring af udlændinge, der er fritaget for pligten til at have arbejdstilladelse og bekendtgørelse om obligatorisk arbejd", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19950067505
