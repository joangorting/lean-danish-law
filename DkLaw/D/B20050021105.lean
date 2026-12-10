import DkLaw.Basic

namespace DkLaw.D.B20050021105
open DkLaw

def law : Law :=
  ⟨"B20050021105", "/eli/lta/2005/211", "BEKH",
   "Bekendtgørelse for Grønland om henlæggelse af visse beføjelser til Søfartsstyrelsen og om klageadgang mv.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20050021105
