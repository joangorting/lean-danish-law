import DkLaw.Basic

namespace DkLaw.D.B20100107605
open DkLaw

def law : Law :=
  ⟨"B20100107605", "/eli/lta/2010/1076", "BEKH",
   "Bekendtgørelse om adgangen til frit valg af boligindretning efter lov om social service", "",
   (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20100107605
