import DkLaw.Basic

namespace DkLaw.D.B19950024905
open DkLaw

def law : Law :=
  ⟨"B19950024905", "/eli/lta/1995/249", "BEKH",
   "Bekendtgørelse for Grønland om udgifter og erstatning ved bekæmpelse og forebyggelse af husdyrsygdomme", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19950024905
