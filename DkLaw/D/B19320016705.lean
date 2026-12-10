import DkLaw.Basic

namespace DkLaw.D.B19320016705
open DkLaw

def law : Law :=
  ⟨"B19320016705", "/eli/lta/1932/167", "BEKH",
   "Bekendtgørelse om Fremgangsmaaden ved Fremsættelse af Anmodninger i Henhold til den i Haag den 17. Juli 1905 afsluttede Civilproceskonvention.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19320016705
