import DkLaw.Basic

namespace DkLaw.D.A20080046430
open DkLaw

def law : Law :=
  ⟨"A20080046430", "/eli/lta/2008/464", "LOVH",
   "Lov om Danmarks tiltrædelse af Det Internationale Atomenergiagenturs konvention om bistand i tilfælde af nukleare ulykker eller radiologiske nødstilfælde", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node .leaf "8" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A20080046430
