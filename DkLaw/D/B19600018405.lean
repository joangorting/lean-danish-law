import DkLaw.Basic

namespace DkLaw.D.B19600018405
open DkLaw

def law : Law :=
  ⟨"B19600018405", "/eli/lta/1960/184", "BEKH",
   "Bekendtgørelse om oprettelse af et videnskabeligt reservat på vejlerne i Vust m.fl. sogne.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19600018405
