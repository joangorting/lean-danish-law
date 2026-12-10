import DkLaw.Basic

namespace DkLaw.D.B20190005405
open DkLaw

def law : Law :=
  ⟨"B20190005405", "/eli/lta/2019/54", "BEKH",
   "Bekendtgørelse om henlæggelse af visse beføjelser efter lov om en rejsegarantifond til Konkurrence- og Forbrugerstyrelsen", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20190005405
