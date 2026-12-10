import DkLaw.Basic

namespace DkLaw.D.B20100114505
open DkLaw

def law : Law :=
  ⟨"B20100114505", "/eli/lta/2010/1145", "BEKH",
   "Bekendtgørelse om anmeldelse af dødsfald", "",
   (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20100114505
