import DkLaw.Basic

namespace DkLaw.D.B19780046705
open DkLaw

def law : Law :=
  ⟨"B19780046705", "/eli/lta/1978/467", "BEKH",
   "Bekendtgørelse om vejledning af sigtede om adgangen til at begære en forsvarer beskikket", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19780046705
