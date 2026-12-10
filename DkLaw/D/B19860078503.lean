import DkLaw.Basic

namespace DkLaw.D.B19860078503
open DkLaw

def law : Law :=
  ⟨"B19860078503", "/eli/lta/1986/785", "ANDH",
   "Anordning om ophævelse af anordning om indkøb af dansk kunst til Den kgl. Maleri- og Skulptursamling ved Statens Museum for Kunst", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19860078503
