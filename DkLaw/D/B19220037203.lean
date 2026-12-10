import DkLaw.Basic

namespace DkLaw.D.B19220037203
open DkLaw

def law : Law :=
  ⟨"B19220037203", "/eli/lta/1922/372", "ANDH",
   "Anordning angaaende ikrafttræden af Lov af 30. Juni 1922 om Oprettelse af to nye Bispeembeder", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19220037203
