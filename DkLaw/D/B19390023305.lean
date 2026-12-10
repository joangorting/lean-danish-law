import DkLaw.Basic

namespace DkLaw.D.B19390023305
open DkLaw

def law : Law :=
  ⟨"B19390023305", "/eli/lta/1939/233", "BEKH",
   "Bekendtgørelse angaaende Meddelelser til Pressen om de i Retsplejelovens § 1017 a omhandlede Kendelser.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19390023305
