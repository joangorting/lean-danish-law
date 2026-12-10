import DkLaw.Basic

namespace DkLaw.D.B19890074505
open DkLaw

def law : Law :=
  ⟨"B19890074505", "/eli/lta/1989/745", "BEKH",
   "Bekendtgørelse om ophævelse af Regulativ for Prøvekamrene for Skibslys og nautiske Instrumenter", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19890074505
