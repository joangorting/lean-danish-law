import DkLaw.Basic

namespace DkLaw.D.B19960082005
open DkLaw

def law : Law :=
  ⟨"B19960082005", "/eli/lta/1996/820", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om et ændret fredningsbælte ved Skjern Å's udløb i Ringkøbing Fjord (* 1)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19960082005
