import DkLaw.Basic

namespace DkLaw.D.B19930033005
open DkLaw

def law : Law :=
  ⟨"B19930033005", "/eli/lta/1993/330", "BEKH",
   "Bekendtgørelse om ophævelse af Handelsministeriets bekendtgørelse nr. 568 af 29. november 1974 om vederlag til de af handelsministeren udnævnte medlemmer af bestyrelserne i banker og sparekasser", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19930033005
