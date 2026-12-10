import DkLaw.Basic

namespace DkLaw.D.B19720056505
open DkLaw

def law : Law :=
  ⟨"B19720056505", "/eli/lta/1972/565", "BEKH",
   "Meddelelse vedrørende offentliggørelse af retsforskrifter fra De europæiske Fællesskaber (EF)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19720056505
