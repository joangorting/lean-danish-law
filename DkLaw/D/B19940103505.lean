import DkLaw.Basic

namespace DkLaw.D.B19940103505
open DkLaw

def law : Law :=
  ⟨"B19940103505", "/eli/lta/1994/1035", "BEKH",
   "Bekendtgørelse om sejlads i sejlrenderne Fanø Lo og Slunden", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19940103505
