import DkLaw.Basic

namespace DkLaw.D.B19190051405
open DkLaw

def law : Law :=
  ⟨"B19190051405", "/eli/lta/1919/514", "BEKH",
   "Bekendtgørelse i Henhold til Retsplejelovens § 22 m.m.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19190051405
