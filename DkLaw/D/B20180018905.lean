import DkLaw.Basic

namespace DkLaw.D.B20180018905
open DkLaw

def law : Law :=
  ⟨"B20180018905", "/eli/lta/2018/189", "BEKH",
   "Bekendtgørelse om vederlag for opbevaring af kommunale og regionale arkivalier i Rigsarkivet", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 3, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20180018905
