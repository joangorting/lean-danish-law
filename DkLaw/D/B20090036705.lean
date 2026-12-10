import DkLaw.Basic

namespace DkLaw.D.B20090036705
open DkLaw

def law : Law :=
  ⟨"B20090036705", "/eli/lta/2009/367", "BEKH",
   "Bekendtgørelse om dokumenter uden underskrift eller med maskinelt gengivet underskrift", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20090036705
