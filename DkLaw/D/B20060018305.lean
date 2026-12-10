import DkLaw.Basic

namespace DkLaw.D.B20060018305
open DkLaw

def law : Law :=
  ⟨"B20060018305", "/eli/lta/2006/183", "BEKH",
   "Bekendtgørelse for Færøerne om henlæggelse af beføjelser til Finanstilsynet samt om klageadgang (Delegationsbekendtgørelsen)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060018305
