import DkLaw.Basic

namespace DkLaw.D.B20060018505
open DkLaw

def law : Law :=
  ⟨"B20060018505", "/eli/lta/2006/185", "BEKH",
   "Bekendtgørelse for Færøerne om hvilke instrumenter og kontrakter udover dem, der er nævnt i bilag 5 til anordning om ikrafttræden for Færøerne af lov om finansiel virksomhed, pengeinstitutter og fonds", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060018505
